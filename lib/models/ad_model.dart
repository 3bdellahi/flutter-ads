class Ad {
  final String id;
  final String title;
  final String category;
  final double price;
  final String description;
  final String phone;
  final String status;
  final String image;

  Ad({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.description,
    required this.phone,
    required this.status,
    required this.image,
  });

  factory Ad.fromJson(Map<String, dynamic> json) {
    return Ad(
      id: json["_id"],
      title: json["title"],
      category: json["category"],
      price: (json["price"] as num).toDouble(),
      description: json["description"] ?? "",
      phone: json["phone"],
      status: json["status"],
      image: json["image"] ?? "",

    );
  }


}
