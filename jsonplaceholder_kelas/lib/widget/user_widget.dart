import 'package:flutter/material.dart';
import '../model/users.dart';

const _cream = Color(0xFFFFF0D8);
const _badge = Color(0xFFD8C9B1);
const _forest = Color(0xFF294329);
const _ink = Color(0xFF483B38);
const _body = Color(0xFF806A58);

class UserWidget extends StatelessWidget {
  final Users users;
  const UserWidget({super.key, required this.users});

  String get initials {
    final parts = users.name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cream,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: _badge,
                foregroundColor: _ink,
                child: Text(
                  initials,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        users.name,
                        style: const TextStyle(
                          color: _ink,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '@${users.username}',
                        style: const TextStyle(
                          color: _forest,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              _idBadge('#${users.id}'),
            ],
          ),
          const SizedBox(height: 14),
          _detail(Icons.mail_outline, users.email),
          _detail(Icons.call_outlined, users.phone),
          _detail(Icons.language, users.website),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 5),
            child: Divider(height: 1, color: _badge),
          ),
          _detail(
            Icons.location_on_outlined,
            '${users.suite}, ${users.street}, ${users.city} ${users.zipcode}',
          ),
          _detail(Icons.business_outlined, users.company),
          if (users.companyCatchPhrase.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 28, top: 0, bottom: 1),
              child: Text(
                '${users.companyCatchPhrase} ${users.companyBusiness}',
                style: const TextStyle(
                  color: _body,
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _detail(IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: _body),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: _body, fontSize: 13, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }

  Widget _idBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        border: Border.all(color: _badge),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: _ink,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
