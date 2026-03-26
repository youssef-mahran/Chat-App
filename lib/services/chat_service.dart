import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/constants.dart';

class ChatService {
  final CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessagesCollection,
  );

  Stream<QuerySnapshot> getMessages() {
    return messages.orderBy(KcreatedAt, descending: true).snapshots();
  }

  Future<void> sendMessage(String message, String email) async {
    await messages.add({
      'message': message,
      'id': email,
      KcreatedAt: DateTime.now(),
    });
  }
}
