import '../../domain/models/message.dart';
import '../repositories/message_repository.dart';

/// MessageRepositoryの具体的な実装
class MessageRepositoryImpl implements MessageRepository {
  @override
  Future<Message> getMessage() async {
    // API通信をシミュレート（1秒の遅延）
    await Future.delayed(const Duration(seconds: 1));

    // ダミーデータを返す
    return Message(content: 'Hello, Riverpod!', timestamp: DateTime.now());
  }
}
