import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// ランディング画面（ホーム画面）
///
/// カウンター機能とユーザーリスト機能への入口
class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod サンプルアプリ'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // タイトル
              Text(
                'Riverpod 学習アプリ',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '学びたい機能を選んでください',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 48),

              // メッセージ取得画面へのボタン
              _buildNavigationButton(
                context: context,
                icon: Icons.message_outlined,
                title: 'メッセージ取得',
                description: 'FutureProvider & Provider\n状態を持たないProvider',
                color: Colors.blue,
                onTap: () => context.go('/message'),
              ),
              const SizedBox(height: 24),

              // カウンター画面へのボタン
              _buildNavigationButton(
                context: context,
                icon: Icons.add_circle_outline,
                title: 'カウンター',
                description: 'NotifierProvider\n状態を持つProvider',
                color: Colors.orange,
                onTap: () => context.go('/counter'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ナビゲーションボタンのウィジェット
  Widget _buildNavigationButton({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Icon(icon, size: 64, color: color),
              const SizedBox(height: 16),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 8),
              Icon(Icons.arrow_forward, color: color),
            ],
          ),
        ),
      ),
    );
  }
}
