class Trip {
  final String id; // ID artık dışarıdan atanacak
  final String title;
  final String country;
  final String region;
  final String startDate;
  final String endDate;
  final String category;
  final String description;
  final bool isFavorite;

  Trip({
    required this.id,
    required this.title,
    required this.country,
    required this.region,
    required this.startDate,
    required this.endDate,
    required this.category,
    required this.description,
    this.isFavorite = false,
  });

  factory Trip.fromJson(String id, Map<String, dynamic> json) {
    return Trip(
      id: id,
      title: json['title'],
      country: json['country'],
      region: json['region'],
      startDate: json['startDate'],
      endDate: json['endDate'],
      category: json['category'],
      description: json['description'],
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'country': country,
      'region': region,
      'startDate': startDate,
      'endDate': endDate,
      'category': category,
      'description': description,
      'isFavorite': isFavorite,
    };
  }

  Trip copyWith({
    String? id,
    String? title,
    String? country,
    String? region,
    String? startDate,
    String? endDate,
    String? category,
    String? description,
    bool? isFavorite,
  }) {
    return Trip(
      id: id ?? this.id,
      title: title ?? this.title,
      country: country ?? this.country,
      region: region ?? this.region,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      category: category ?? this.category,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
