import 'package:flutter/material.dart';
import '../../model/users.dart';
import '../../service/api_service.dart';
import '../../widget/async_data_view.dart';
import '../../widget/user_widget.dart';

class UsersTab extends StatelessWidget {
  const UsersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return AsyncDataView<Users>(
      label: 'Users',
      description: 'Profil, kontak, dan informasi setiap pengguna.',
      icon: Icons.people_outline,
      fetcher: ApiService.fetchUsers,
      matches: (user, query) =>
          '${user.id} ${user.name} ${user.username} ${user.email} '
                  '${user.phone} ${user.website} ${user.city} ${user.company}'
              .toLowerCase()
              .contains(query),
      itemBuilder: (context, item) => UserWidget(users: item),
    );
  }
}
