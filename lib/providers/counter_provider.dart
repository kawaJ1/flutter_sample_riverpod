import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'counter_provider.g.dart';

/// カウンターの状態を管理するNotifier
///
/// 【状態を持つProviderの例】
/// NotifierProviderは状態の保持と更新を行う。
/// int型の状態を管理するCounterNotifierを定義し、カウンターの値を増減させるメソッドを提供する。
// コード生成版
@riverpod
class CounterNotifier extends _$CounterNotifier {
  /// 初期状態を返す
  ///
  /// buildメソッドで初期値を設定
  @override
  int build() {
    return 0;
  }

  /// カウントを増やす
  ///
  /// Notifierクラスのstateプロパティを更新することで、UIが自動的に再描画される。
  void increment() {
    state = state + 1;
  }

  /// カウントを減らす
  void decrement() {
    state = state - 1;
  }

  /// カウントをリセット
  void reset() {
    state = 0;
  }
}

/// Counterプロバイダーの定義
///
/// インスタンスではなく、CounterNotifier.newはコンストラクタ参照を渡すことで、
/// 必要な時にRiverpodがインスタンスを生成して使用、再利用される。
// final counterProvider = NotifierProvider<CounterNotifier, int>(
//   CounterNotifier.new,
// );
