import 'package:flutter/material.dart';
import 'package:github_fetch_test/user.dart';

class UserPage extends StatelessWidget {
  final User user;
  const UserPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(user.avatarUrl ?? ''),
            ),
            Text("Username : ${user.name}"),
            Text("user bio : ${user.bio}"),
            Text("Number of Repositories: ${user.publicRepos}"),
          ],
        ),
      ),
    );
  }
}
