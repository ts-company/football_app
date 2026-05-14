class User {
  final int id;
  final String name;
  final String email;
  final String password;
  final double walletBalance;
  final int? teamId;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    this.walletBalance = 0.0,
    this.teamId,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      walletBalance: (json['walletBalance'] as num?)?.toDouble() ?? 0.0,
      teamId: json['teamId'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'walletBalance': walletBalance,
      'teamId': teamId,
    };
  }
}