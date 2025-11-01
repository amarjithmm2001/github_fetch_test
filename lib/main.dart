import 'package:flutter/material.dart';
import 'package:github_fetch_test/user_search_screen.dart';

void main() {
  runApp(const GitHubFetchTest());
}

class GitHubFetchTest extends StatelessWidget {
  const GitHubFetchTest({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UserSearchScreen(),
    );
  }
}
