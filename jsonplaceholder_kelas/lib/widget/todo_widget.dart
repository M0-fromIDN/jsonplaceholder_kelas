import 'package:flutter/material.dart';
import '../model/todos.dart';

class TodoWidget extends StatelessWidget {
  final Todos todos;
  const TodoWidget({super.key, required this.todos});

  @override
  Widget build(BuildContext context) {
    final done = todos.completed;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: Icon(
          done ? Icons.check_circle : Icons.radio_button_unchecked,
          color: done ? Colors.green : Colors.grey,
        ),
        title: Text(
          todos.title,
          style: TextStyle(
            decoration: done ? TextDecoration.lineThrough : null,
            color: done ? Colors.grey : null,
          ),
        ),
        subtitle: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('Todo #${todos.id}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 10),
            Text('User ID: ${todos.userId}'),
          ],
        ),
        trailing: Text(
          done ? 'Selesai' : 'Belum',
          style: TextStyle(
              color: done ? Colors.green : Colors.orange,
              fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
