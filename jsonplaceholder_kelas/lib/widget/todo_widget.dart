import 'package:flutter/material.dart';
import '../model/todos.dart';

const _cream = Color(0xFFFFF0D8);
const _badge = Color(0xFFD8C9B1);
const _forest = Color(0xFF294329);
const _ink = Color(0xFF483B38);
const _body = Color(0xFF806A58);

class TodoWidget extends StatelessWidget {
  final Todos todos;
  const TodoWidget({super.key, required this.todos});

  @override
  Widget build(BuildContext context) {
    final done = todos.completed;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      decoration: BoxDecoration(
        color: _cream,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle : Icons.radio_button_unchecked,
            color: done ? _forest : _body,
            size: 23,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  todos.title,
                  style: TextStyle(
                    color: _ink,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    decoration: done ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'TASK ${todos.id.toString().padLeft(3, '0')}  ·  USER ${todos.userId}',
                  style: const TextStyle(
                    color: _body,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: done ? _badge : const Color(0xFFF2DFC1),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              done ? 'DONE' : 'OPEN',
              style: TextStyle(
                color: done ? _forest : _body,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
