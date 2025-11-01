import 'package:flutter/material.dart';
import 'package:github_fetch_test/fetch_user.dart';
import 'package:github_fetch_test/user_page.dart';

class UserSearchScreen extends StatefulWidget {
  const UserSearchScreen({super.key});

  @override
  State<UserSearchScreen> createState() => _UserSearchScreenState();
}

class _UserSearchScreenState extends State<UserSearchScreen> {
  final TextEditingController _controller = TextEditingController();
  fetchUser(String username) async {
    final user = await FetchUser.fetchUser(username);
    if (user != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => UserPage(user: user)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Column(
            children: [
              Text("User not found"),
              ElevatedButton(
                onPressed: () {
                  fetchUser(username);
                },
                child: Text("Retry"),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 30,
            children: [
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Enter GitHub Username',
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  fetchUser(_controller.text.trim());
                },
                child: Text("Search"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
