class ContactMessage {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String message;
  final DateTime timestamp;

  ContactMessage({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.message,
    required this.timestamp,
  });
}

class ContactService {
  ContactService._();

  static final List<ContactMessage> _messages = [];

  static Future<bool> sendMessage({
    required String name,
    required String email,
    required String phone,
    required String message,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final msg = ContactMessage(
      id: 'MSG-${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      phone: phone,
      message: message,
      timestamp: DateTime.now(),
    );
    _messages.add(msg);
    return true;
  }
}
