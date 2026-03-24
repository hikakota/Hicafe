# 初回セットアップ

開発に参加するときに最初に一度だけやる作業です。

---

## 1. 必要なツールの確認

以下がインストールされていることを確認してください。

| ツール | 確認コマンド | 必要バージョン |
|-------|------------|-------------|
| rbenv | `rbenv --version` | 任意 |
| Ruby | `ruby --version` | 3.4.7 |
| Bundler | `bundle --version` | 任意 |
| PostgreSQL | `psql --version` | 15 以上 |
| Git | `git --version` | 任意 |

---

## 2. リポジトリをクローン

```bash
git clone <リポジトリURL>
cd hicafe
```

---

## 3. Ruby バージョンを合わせる

```bash
rbenv install 3.4.7   # まだインストールしていない場合
rbenv local 3.4.7
ruby --version        # ruby 3.4.7 と表示されればOK
```

---

## 4. gem をインストール

```bash
bundle install
```

---

## 5. 環境変数ファイルを作る

`.env.example` をコピーして `.env` を作ります。

```bash
cp .env.example .env
```

`.env` を開いて中身を書き換えてください。

```
DATABASE_URL=postgresql://localhost/hicafe_development
GOOGLE_CLIENT_ID=（サポートメンバーから受け取ってください）
GOOGLE_CLIENT_SECRET=（サポートメンバーから受け取ってください）
```

> ⚠️ `.env` は秘密情報が入っているので Git にコミットしないでください（.gitignore で除外済みです）

---

## 6. データベースを作る

PostgreSQL がローカルで起動していることを確認してから実行します。

```bash
bin/rails db:create
bin/rails db:migrate
```

---

## 7. 管理画面の初期ユーザーを作る

```bash
bin/rails db:seed
```

管理画面（`/admin`）に `admin@example.com` / `password` でログインできるようになります。

---

## 8. 動作確認

```bash
bin/dev
```

ブラウザで http://localhost:3000 を開いてトップページが表示されればセットアップ完了です。
