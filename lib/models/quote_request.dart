class QuoteRequest {
  final String id;
  final String fullName;
  final String phone;
  final String email;
  final String company;
  final String projectType;
  final String quantityScale;
  final String preferredContact;
  final String message;
  final DateTime createdAt;
  final String status;

  QuoteRequest({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.company,
    required this.projectType,
    required this.quantityScale,
    required this.preferredContact,
    required this.message,
    required this.createdAt,
    this.status = 'Pending Review',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'fullName': fullName,
        'phone': phone,
        'email': email,
        'company': company,
        'projectType': projectType,
        'quantityScale': quantityScale,
        'preferredContact': preferredContact,
        'message': message,
        'createdAt': createdAt.toIso8601String(),
        'status': status,
      };

  factory QuoteRequest.fromJson(Map<String, dynamic> json) => QuoteRequest(
        id: json['id'] ?? '',
        fullName: json['fullName'] ?? '',
        phone: json['phone'] ?? '',
        email: json['email'] ?? '',
        company: json['company'] ?? '',
        projectType: json['projectType'] ?? '',
        quantityScale: json['quantityScale'] ?? '',
        preferredContact: json['preferredContact'] ?? '',
        message: json['message'] ?? '',
        createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
        status: json['status'] ?? 'Pending Review',
      );
}
