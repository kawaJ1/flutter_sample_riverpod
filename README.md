# Flutter Sample Codes
Riverpodの基礎を学ぶためのサンプルプロジェクトです。

## Qiitaの関連記事
- [Flutter Riverpodを使用した状態管理](https://qiita.com/drafts/80c1123e274d7c3b6239/edit)

## プロジェクト構成

```
lib/
├── data/                                # データアクセス層
│   ├── repositories/
│   │   └── message_repository.dart      # Repositoryインターフェース
│   └── repositories_impl/
│       └── message_repository_impl.dart # Repositoryの実装
│
├── domain/                              # ビジネスロジック層
│   ├── models/
│   │   └── message.dart                 # モデル
│   └── usecases/
│       └── get_message_usecase.dart     # ユースケース
│
├── presentation/                        # UI層
│   ├── landing_page.dart                # ランディング画面
│   ├── counter_page.dart                # カウンター画面
│   └── message_page.dart                # メッセージ取得画面
│
├── providers/                           # Provider層（DI）
│   ├── counter_provider.dart            # NotifierProvider (カウンター状態管理)
│   └── message_provider.dart            # FutureProvider + Provider (メッセージ取得)
│
├── router/
│   └── app_router.dart                  # go_router設定
│
└── main.dart                            # アプリケーションのエントリーポイント
```

## 画面構成と機能

| 画面 | パス | 用途 | Provider型 |
|------|------|------|-----------|
| **ランディング** | `/` | ナビゲーション | - |
| **メッセージ取得** | `/message` | 状態を持たないProviderの学習 | `FutureProvider` + `Provider` |
| **カウンター** | `/counter` | 状態を持つProviderの学習 | `NotifierProvider` |

## アーキテクチャ図

### 全体のデータフロー

```mermaid
graph TB
    subgraph Presentation["Presentation層"]
        LP[LandingPage<br/>ナビゲーション]
        CP[CounterPage<br/>カウンター表示]
        MP[MessagePage<br/>メッセージ表示]
    end
    
    subgraph Provider["Provider層（DI）"]
        CP1["counterProvider<br/>(NotifierProvider)"]
        CP2["messageProvider<br/>(FutureProvider)"]
        CP3["getMessageUseCaseProvider<br/>(Provider)"]
        CP4["messageRepositoryProvider<br/>(Provider)"]
    end
    
    subgraph Domain["Domain層"]
        UC[GetMessageUseCase]
    end
    
    subgraph Data["Data層"]
        RI["MessageRepositoryImpl"]
        DS["ダミーデータ<br/>Message"]
    end
    
    LP -->|navigate| CP
    LP -->|navigate| MP
    
    CP -->|ref.watch| CP1
    CP -->|ref.read for update| CP1
    
    MP -->|ref.watch| CP2
    CP2 -->|depends on| CP3
    CP3 -->|depends on| CP4
    
    CP4 --> RI
    UC -->|ref.read| CP4
    RI --> DS
    
    style Presentation fill:#e3f2fd
    style Provider fill:#f3e0b0
    style Domain fill:#fff3e0
    style Data fill:#f3e5f5
```

---

### メッセージ機能のフロー

```mermaid
sequenceDiagram
    participant User as ユーザー
    participant UI as MessagePage
    participant FP as messageProvider
    participant UC as GetMessageUseCase
    participant Repo as MessageRepositoryImpl
    
    User->>UI: 画面ロード
    UI->>FP: ref.watch()で監視開始
    FP->>UC: execute()呼び出し
    UC->>Repo: getMessage()呼び出し
    
    Note over Repo: 1秒待機（模擬遅延）
    
    Repo-->>UC: Message返却
    UC-->>FP: Future完了
    FP-->>UI: AsyncValue.data(message)
    UI->>UI: 再描画（データ表示）
    UI->>User: メッセージを表示
```

---

### カウンター機能のフロー

```mermaid
sequenceDiagram
    participant User as ユーザー
    participant UI as CounterPage
    participant Notifier as CounterNotifier
    participant Provider as counterProvider
    
    User->>UI: 「＋」ボタンをタップ
    UI->>Notifier: ref.read().increment()
    Notifier->>Notifier: state = state + 1
    Notifier->>Provider: 状態変更を通知
    Provider->>UI: ref.watch()している<br/>Widgetに通知
    UI->>UI: 該当Widgetのみ再描画
    UI->>User: 新しいカウント値を表示
```

## アプリの実行方法
```bash
# 1. 依存関係のインストール
flutter pub get

# 2. コードを生成
dart run build_runner build --delete-conflicting-outputs

# 3. アプリの実行
flutter run
