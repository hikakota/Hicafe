# hicafe

誕生日・クリスマスなど特別な日のスイーツをリクエスト・投票・管理するサイトです。

## 概要

- スイーツの投票キャンペーンを開催し、メンバーが食べたいものを投票できる
- 商品ごとにレビューやお気に入り登録ができる
- Googleアカウントでログイン

## 技術スタック

| レイヤー | 技術 |
|---------|------|
| フレームワーク | Ruby on Rails 7.0 |
| データベース | PostgreSQL（本番: Neon） |
| 認証 | Devise + Google OAuth2 |
| ホスティング | Render.com |
| 画像ストレージ | Cloudinary |
| CSSフレームワーク | Tailwind CSS |

## ドキュメント

- [技術スタック設計書](docs/tech_stack.md)
- [テーブル設計書](docs/table_design.md)
- [初回セットアップ](docs/setup.md)
- [開発ガイド](docs/development.md)
