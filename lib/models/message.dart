import 'package:flutter/material.dart';

class Message {
  final String message;
  final String id;
  Message({required this.message, required this.id});

  factory Message.fromJson(Map<String, dynamic> jsonData) {
    final value = jsonData['message'];
    final id = jsonData['id'];

    if (value == null) {
      debugPrint('Warning: Message text is null!');
    }
    return Message(message: value ?? '', id: '$id');
  }

  Map<String, dynamic> get toJson => {'message': message, 'id': id};
}
