# 技術スタック設計書

## プロジェクト概要

**hicafe** — 誕生日・クリスマス等イベント時に食べたいスイーツのリクエスト受付・投票・レシピ管理サイト

---

## 採用スタック

| レイヤー | 技術 | 選定理由 |
|---------|------|--------|
| Webフレームワーク | Ruby on Rails | チームに経験者サポートあり |
| ホスティング | Render.com（無料枠） | 無料で常時起動可能（keep-alive併用） |
| 常時起動維持 | UptimeRobot（無料） | 5分おきにpingを送りRenderのスリープを防止 |
| データベース | Neon（PostgreSQL） | 無料枠・スリープなし・シンプルなDB専用サービス |
| 認証 | Devise + OmniAuth（Google OAuth） | Rails標準的な認証gem・外部サービス不要 |
| 画像ストレージ | Cloudinary | 25GB無料・ActiveStorageと連携可能 |

---

## 無料運用コスト

| サービス | 無料枠 |
|---------|--------|
| Render.com | Web Service 無料 |
| UptimeRobot | 50監視まで無料 |
| Neon | 0.5GB・スリープなし |
| Cloudinary | 25GB |
| **合計** | **$0** |

---

## 採用しなかった選択肢と理由

| 検討サービス | 不採用理由 |
|------------|----------|
| Heroku | 無料プラン廃止済み |
| Render.com PostgreSQL | 無料枠廃止済み（DBは外部利用） |
| Railway | 月$5クレジット制で真の無料ではない |
| Supabase | 無料枠は1週間アクセスなしでプロジェクト一時停止。認証・ストレージも別途使わないためオーバースペック |
| Fly.io | CLI設定が複雑でチームコスト高 |
| Vercel + Next.js | Railsを優先したため |

---

## Renderスリープ対策

Render.com の無料Webサービスは15分間アクセスがないとスリープする。
**UptimeRobot** を使い5分おきにpingを送ることで常時起動を維持する。

```
UptimeRobot設定
- Monitor Type: HTTP(s)
- URL: https://<your-app>.onrender.com
- Interval: 5分
- 費用: $0（無料プラン）
```

---

## 次のステップ

- [ ] テーブル設計（ER図）
- [ ] Railsプロジェクト作成
- [ ] 各サービスアカウント準備
  - [ ] Render.com
  - [ ] Neon
  - [ ] Cloudinary
  - [ ] UptimeRobot
  - [ ] Google Cloud Console（OAuth用）
