class User {
  String? avatarUrl;
  String? name;
  String? bio;
  int? publicRepos;

  User({this.avatarUrl, this.name, this.bio, this.publicRepos});

  User.fromJson(Map<String, dynamic> json) {
    avatarUrl = json['avatar_url'];
    name = json['name'];
    bio = json['bio'];
    publicRepos = json['public_repos'];
  }
}
