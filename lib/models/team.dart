class Team {
  final int id;
  final String name;
  final String city;
  final int wins;
  final int losses;
  final double points;
  final double rating;
  final String? logo;
  final int ownerId;

  Team({
    required this.id,
    required this.name,
    required this.city,
    this.wins = 0,
    this.losses = 0,
    this.points = 0.0,
    this.rating = 0.0,
    this.logo,
    required this.ownerId,
  });

  // Copy with method for updates
  Team copyWith({
    int? id,
    String? name,
    String? city,
    int? wins,
    int? losses,
    double? points,
    double? rating,
    String? logo,
    int? ownerId,
  }) {
    return Team(
      id: id ?? this.id,
      name: name ?? this.name,
      city: city ?? this.city,
      wins: wins ?? this.wins,
      losses: losses ?? this.losses,
      points: points ?? this.points,
      rating: rating ?? this.rating,
      logo: logo ?? this.logo,
      ownerId: ownerId ?? this.ownerId,
    );
  }

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'] as int,
      name: json['name'] as String,
      city: json['city'] as String,
      wins: json['wins'] as int? ?? 0,
      losses: json['losses'] as int? ?? 0,
      points: (json['points'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      logo: json['logo'] as String?,
      ownerId: json['ownerId'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'wins': wins,
      'losses': losses,
      'points': points,
      'rating': rating,
      'logo': logo,
      'ownerId': ownerId,
    };
  }
}