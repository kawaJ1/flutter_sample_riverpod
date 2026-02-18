import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'router/app_router.dart';

/// アプリケーションのエントリーポイント
void main() {
  runApp(
    // Riverpodを使用するには、アプリ全体をProviderScopeで囲む必要があります。
    // ProviderScopeは、Providerの状態を管理するコンテナの役割があり、
    // これにより、すべてのWidgetでProviderにアクセスできるようになります。
    const ProviderScope(child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // アプリ名
      title: 'Riverpod Sample App',

      // テーマ設定
      // アプリ全体で使用されるデザインの共通設定。
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,

        // カード設定
        cardTheme: CardTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        // ボタン設定
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),

      // デバッグバナーを非表示
      debugShowCheckedModeBanner: false,

      // go_routerの設定を適用
      routerConfig: goRouter,
    );
  }
}
