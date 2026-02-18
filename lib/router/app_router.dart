import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../presentation/landing_page.dart';
import '../presentation/counter_page.dart';
import '../presentation/message_page.dart';

/// アプリ全体のルーティング設定
///
/// go_routerを使用して、アプリ内のページ遷移を管理する。
/// パスとページの対応関係を定義する。
final goRouter = GoRouter(
  // 初期表示するルート
  // MaterialApp.routerの初期化時に、フレームワークが自動的に読み込む
  initialLocation: '/',

  // ルート定義
  routes: [
    // ランディング画面（ホーム）
    GoRoute(
      path: '/',
      name: 'landing',
      builder: (context, state) => const LandingPage(),
    ),

    // メッセージ取得画面（状態を持たないProviderの例）
    GoRoute(
      path: '/message',
      name: 'message',
      builder: (context, state) => const MessagePage(),
    ),

    // カウンター画面（状態を持つProviderの例）
    GoRoute(
      path: '/counter',
      name: 'counter',
      builder: (context, state) => const CounterPage(),
    ),
  ],

  // エラーハンドリング
  errorBuilder:
      (context, state) => Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'ページが見つかりません',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(state.uri.toString()),
              const SizedBox(height: 16),
              ElevatedButton(
                // context.go('パス')で指定したパスに遷移
                onPressed: () => context.go('/'),
                child: const Text('ホームに戻る'),
              ),
            ],
          ),
        ),
      ),
);
