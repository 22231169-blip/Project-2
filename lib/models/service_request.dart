class ServiceRequest {
  int requestId;
  int userId;
  int categoryId;
  String title;
  String description;
  String location;
  String priority;
  String status;
  String urgent;
  String adminNote;
  String assignedOffice;
  String createdAt;
  String categoryName;
  String fullName;

  ServiceRequest({
    required this.requestId,
    required this.userId,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.location,
    required this.priority,
    required this.status,
    required this.urgent,
    required this.adminNote,
    required this.assignedOffice,
    required this.createdAt,
    required this.categoryName,
    required this.fullName,
  });

  factory ServiceRequest.fromJson(Map<String, dynamic> json) {
    return ServiceRequest(
      requestId: int.parse(json['request_id'].toString()),
      userId: int.parse(json['user_id'].toString()),
      categoryId: int.parse(json['category_id'].toString()),
      title: json['title'].toString(),
      description: json['description'].toString(),
      location: json['location'].toString(),
      priority: json['priority'].toString(),
      status: json['status'].toString(),
      urgent: json['urgent'].toString(),
      adminNote: json['admin_note']?.toString() ?? '',
      assignedOffice: json['assigned_office']?.toString() ?? 'Not assigned',
      createdAt: json['created_at'].toString(),
      categoryName: json['category_name'].toString(),
      fullName: json['full_name'].toString(),
    );
  }
}
