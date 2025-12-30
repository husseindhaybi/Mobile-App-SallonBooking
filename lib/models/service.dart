class Service {
  final int id;
  final String name;
  final String description;
  final double price;
  final int duration;
  final String imageUrl;

  Service({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.imageUrl,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      name: json['name'],
      description: json['description'] ?? '',
      price: json['price'] is double
          ? json['price']
          : double.parse(json['price'].toString()),
      duration: json['duration'] is int
          ? json['duration']
          : int.parse(json['duration'].toString()),
      imageUrl: json['image_url'] ?? '',
    );
  }
}
