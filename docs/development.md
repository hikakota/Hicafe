# 開発ガイド

日常の開発作業でよく使う操作をまとめています。

---

## サーバーの起動・停止

### 起動

```bash
bin/dev
```

Rails サーバーと Tailwind CSS のビルドが同時に起動します。
ブラウザで http://localhost:3000 を開いてください。

> 別のアプリがポート3000を使っている場合は別のポートを指定できます：
> ```bash
> PORT=3001 bin/dev
> ```

### 停止

ターミナルで `Ctrl + C` を押してください。

### 「already running」エラーが出るとき

前回サーバーが正常に終了していないと出ることがあります。

```bash
rm -f tmp/pids/server.pid
bin/dev
```

---

## データベース操作

### テーブルを変更したい（マイグレーション）

```bash
# 変更内容のファイルを作る
bin/rails generate migration マイグレーション名

# 実行する
bin/rails db:migrate

# 直前の変更を取り消す
bin/rails db:rollback
```

### データを直接確認・操作したい（コンソール）

```bash
bin/rails console
```

コンソール内の操作例：

```ruby
# ユーザー一覧を見る
User.all

# 商品の件数を確認する
Product.count

# 終了するとき
exit
```

---

## ルーティングの確認

どのURLがどのコントローラーに対応しているかを一覧で確認できます。

```bash
bin/rails routes
```

特定のキーワードで絞り込むこともできます：

```bash
bin/rails routes | grep product
```

---

## Gitの基本操作

### 今の変更状況を確認する

```bash
git status
```

### 変更内容の差分を見る

```bash
git diff
```

### コミットする

```bash
git add ファイル名      # 特定のファイルだけ
git add -A             # 全ファイルまとめて

git commit -m "コミットメッセージ（何をしたか短く書く）"
```

### GitHubにプッシュする

```bash
git push origin ブランチ名
```

### ブランチを切る（新機能を作るとき）

```bash
git checkout -b ブランチ名
```

---

## ファイル構成

```
hicafe/
├── app/
│   ├── controllers/     # リクエストの処理
│   ├── models/          # データベースのロジック
│   ├── views/           # 画面のHTML（.erbファイル）
│   └── admin/           # 管理画面の設定（ActiveAdmin）
├── config/
│   ├── routes.rb        # URLとコントローラーの対応表
│   └── database.yml     # DB接続設定
├── db/
│   ├── migrate/         # テーブル変更の履歴
│   └── schema.rb        # 現在のテーブル構造（自動生成）
├── docs/                # 設計ドキュメント
├── .env                 # 環境変数（自分の環境用・Gitに含めない）
├── .env.example         # 環境変数のサンプル（Gitに含める）
└── Gemfile              # 使用するgemの一覧
```

---

## 困ったときのチェックリスト

| 症状 | 確認すること |
|------|------------|
| サーバーが起動しない | `tmp/pids/server.pid` を削除してみる |
| DBエラーが出る | PostgreSQLが起動しているか確認（`brew services list`） |
| Googleログインできない | `.env` の `GOOGLE_CLIENT_ID` / `GOOGLE_CLIENT_SECRET` を確認 |
| CSSが反映されない | `bin/dev` でTailwindのウォッチャーも一緒に起動しているか確認 |
| gem が見つからないエラー | `bundle install` を実行する |
