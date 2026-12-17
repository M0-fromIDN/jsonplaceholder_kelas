import 'package:flutter/material.dart';
import '../../model/todos.dart';
import '../../service/api_service.dart';
import '../../widget/async_data_view.dart';
import '../../widget/todo_widget.dart';

class TodosTab extends StatelessWidget {
  const TodosTab({super.key});

  @override
  Widget build(BuildContext context) {
    return AsyncDataView<Todos>(
      label: 'Todos',
      description: 'Daftar tugas beserta status penyelesaiannya.',
      icon: Icons.task_alt,
      fetcher: ApiService.fetchTodos,
      matches: (todo, query) => '${todo.id} ${todo.userId} ${todo.title} '
              '${todo.completed ? 'done completed' : 'open pending'}'
          .toLowerCase()
          .contains(query),
      itemBuilder: (context, item) => TodoWidget(todos: item),
    );
  }
}
