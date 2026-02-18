import '../../domain/models/message.dart';

/// メッセージデータへのアクセスを抽象化したRepository
abstract class MessageRepository {
  /// メッセージを取得
  Future<Message> getMessage();
}
