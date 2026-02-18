import '../../data/repositories/message_repository.dart';
import '../models/message.dart';

/// メッセージを取得するユースケース
///
/// ビジネスロジックを表現する。
/// コンストラクタでRepositoryを受け取ることで、
/// UseCaseはRepositoryの具体的な実装を知る必要がなくなる。
class GetMessageUseCase {
  final MessageRepository _repository;

  GetMessageUseCase(this._repository);

  Future<Message> execute() async {
    return await _repository.getMessage();
  }
}
