class Lead {
  final String id;
  final String name;
  final String email;
  final String status;

  Lead({
    required this.id,
    required this.name,
    required this.email,
    required this.status,
  });

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      status: 'Cold', // Default status for mock data
    );
  }
}
