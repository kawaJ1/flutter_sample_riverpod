import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/counter_provider.dart';

/// カウンター画面
///
/// NotifierProvider（状態を持つProvider）の使用例
class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 【NotifierProviderの使用】
    // counterNotifierProvider からカウンターの現在値を取得
    // ref.watch() を使うことで、値が変更されたら自動的に再描画される
    final counterValue = ref.watch(counterNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('カウンター'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 説明
              Text(
                'NotifierProvider の例',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 8),
              Text(
                '状態を持つProvider',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
              ),
              const SizedBox(height: 48),

              // カウンター表示
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.orange.shade200, width: 2),
                ),
                child: Column(
                  children: [
                    Text('カウント', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    Text(
                      '$counterValue',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 48),

              // ボタン群
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // マイナスボタン
                  FloatingActionButton(
                    heroTag: 'decrement',
                    onPressed: () {
                      // ref.read() で Notifier のメソッドを呼び出す
                      ref.read(counterNotifierProvider.notifier).decrement();
                    },
                    backgroundColor: Colors.orange,
                    child: const Icon(Icons.remove),
                  ),
                  const SizedBox(width: 24),

                  // リセットボタン
                  FloatingActionButton.extended(
                    heroTag: 'reset',
                    onPressed: () {
                      ref.read(counterNotifierProvider.notifier).reset();
                    },
                    backgroundColor: Colors.orange,
                    label: const Text('リセット'),
                    icon: const Icon(Icons.refresh),
                  ),
                  const SizedBox(width: 24),

                  // プラスボタン
                  FloatingActionButton(
                    heroTag: 'increment',
                    onPressed: () {
                      ref.read(counterNotifierProvider.notifier).increment();
                    },
                    backgroundColor: Colors.orange,
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 48),

              // ホームに戻るボタン
              OutlinedButton.icon(
                onPressed: () => context.go('/'),
                icon: const Icon(Icons.home),
                label: const Text('ホームに戻る'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
