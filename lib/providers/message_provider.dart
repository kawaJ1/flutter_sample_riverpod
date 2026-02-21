import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/message_repository.dart';
import '../data/repositories_impl/message_repository_impl.dart';
import '../domain/models/message.dart';
import '../domain/usecases/get_message_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'message_provider.g.dart';

// メッセージ取得の状態を管理するProvider
//
// 【状態を持たないProviderの例】
// Providerはデータの取得と提供に特化している。
// 依存関係：messageProvider → getMessageUseCaseProvider → messageRepositoryProvider

// 【Provider】MessageRepositoryの提供
//
// 依存性注入（DI）の例。
// MessageRepositoryImplのインスタンスを提供する。
//
// final messageRepositoryProvider = Provider<MessageRepository>((ref) {
//   return MessageRepositoryImpl();
// });
//
// ↓
//
// コード生成版
@riverpod
MessageRepository messageRepository(Ref ref) {
  return MessageRepositoryImpl();
}

// 【Provider】GetMessageUseCaseの提供
//
// 1. ref.read()で messageRepositoryProvider から Repository を取得
// 2. 取得した Repository を GetMessageUseCase のコンストラクタに渡す
// 3. 生成された UseCase を提供
//
// final getMessageUseCaseProvider = Provider<GetMessageUseCase>((ref) {
//   final repository = ref.read(messageRepositoryProvider);
//   return GetMessageUseCase(repository);
// });
//
// ↓
//
// コード生成版
@riverpod
GetMessageUseCase getMessageUseCase(Ref ref) {
  final repository = ref.read(messageRepositoryProvider);
  return GetMessageUseCase(repository);
}

// 【FutureProvider】メッセージの非同期取得
//
// FutureProviderは非同期処理の結果を提供する。
// FutureProviderは下記の状態を持つ：
// - loading: データがまだ取得されていない状態
// - data: データが正常に取得された状態
// - error: データの取得に失敗した状態
// ref.watch()を使うことで、これらの状態を簡単にハンドリングできる。
//
// final messageProvider = FutureProvider<Message>((ref) async {
//   final useCase = ref.read(getMessageUseCaseProvider);
//   return await useCase.execute();
// });
//
// ↓
//
// コード生成版
@riverpod
Future<Message> message(Ref ref) async {
  final useCase = ref.read(getMessageUseCaseProvider);
  return await useCase.execute();
}
