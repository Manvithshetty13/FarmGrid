import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  final String id;
  final String userId;
  final String title;
  final String message;
  final String orderId;
  final String type;
  final bool read;
  final DateTime timestamp;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.message,
    required this.orderId,
    required this.type,
    required this.read,
    required this.timestamp,
  });

  factory NotificationModel.fromMap(Map<String, dynamic> data, String documentId) {
    return NotificationModel(
      id: documentId,
      userId: data['userId'] ?? '',
      title: data['title'] ?? '',
      message: data['message'] ?? '',
      orderId: data['orderId'] ?? '',
      type: data['type'] ?? 'general',
      read: data['read'] ?? false,
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  factory NotificationModel.fromFirestore(Map<String, dynamic> data, String documentId) {
    return NotificationModel(
      id: documentId,
      userId: data['userId'] ?? '',
      title: data['title'] ?? '',
      message: data['message'] ?? '',
      orderId: data['orderId'] ?? '',
      type: data['type'] ?? 'general',
      read: data['read'] ?? false,
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'title': title,
      'message': message,
      'orderId': orderId,
      'type': type,
      'read': read,
      'timestamp': timestamp,
    };
  }

  NotificationModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? message,
    String? orderId,
    String? type,
    bool? read,
    DateTime? timestamp,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      message: message ?? this.message,
      orderId: orderId ?? this.orderId,
      type: type ?? this.type,
      read: read ?? this.read,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  NotificationModel markAsRead() => copyWith(read: true);

  NotificationModel markAsUnread() => copyWith(read: false);

  @override
  String toString() => 'NotificationModel(id: $id, title: $title, read: $read)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationModel && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
