/// メッセージを表すドメインモデル
class Message {
  final String content;
  final DateTime timestamp;

  const Message({required this.content, required this.timestamp});

  @override
  String toString() {
    return 'Message(content: $content, timestamp: $timestamp)';
  }
}
