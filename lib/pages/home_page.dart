import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/todo_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final todosRef = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('todos');

    // Adding todos is handled in AddTodoPage

    return Scaffold(
      appBar: AppBar(title: const Text('My Todos')),
      body: StreamBuilder<QuerySnapshot>(
        stream: todosRef.orderBy('createdAt', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('No data'));
          }

          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const Center(child: Text('No tasks yet. Add one!'));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              final String title =
                  (data['title'] ?? data['task'] ?? '') as String;
              final String? note = data['note'] as String?;
              return TodoTile(
                title: title,
                note: note,
                done: (data['done'] as bool?) ?? false,
                onChanged: (val) =>
                    docs[index].reference.update({'done': val ?? false}),
                onDelete: () => docs[index].reference.delete(),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('/add-todo');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
