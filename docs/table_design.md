# テーブル設計書

## テーブル一覧（8テーブル）

| # | テーブル名 | 日本語名 | 備考 |
|---|-----------|---------|------|
| 1 | users | ユーザー | |
| 2 | products | 商品 | 管理側カラムも統合 |
| 3 | production_histories | 作成履歴 | |
| 4 | reviews | レビュー | |
| 5 | favorites | お気に入り | 中間テーブル |
| 6 | vote_campaigns | 投票キャンペーン | |
| 7 | vote_campaign_products | 投票候補 | 中間テーブル |
| 8 | votes | 投票 | |

---

## 各テーブル詳細

### 1. users

| カラム名 | 型 | NULL | 備考 |
|---------|-----|------|------|
| id | bigint | NO | PK |
| name | string | NO | |
| email | string | NO | UNIQUE |
| age | integer | YES | |
| gender | string | YES | male / female / other |
| membership_rank | string | NO | default: 'normal' |
| provider | string | YES | OmniAuth用 |
| uid | string | YES | OmniAuth用 |
| created_at | datetime | NO | |
| updated_at | datetime | NO | |

---

### 2. products

管理側カラム（recipe, ingredients等）も統合。表示制御はアプリ・管理画面側で行う。

| カラム名 | 型 | NULL | 備考 |
|---------|-----|------|------|
| id | bigint | NO | PK |
| name | string | NO | 商品名 |
| category | integer | NO | enum（cake / cookie / bread / other） |
| description | text | YES | 商品説明 |
| expiry_info | string | YES | 消費期限 |
| image_url | string | YES | Cloudinary URL |
| recipe | text | YES | 管理側のみ表示 |
| ingredients | text | YES | 管理側のみ表示 |
| memo | text | YES | 管理側のみ表示 |
| cost | decimal | YES | 原価（管理側のみ） |
| main_ingredient_season | string | YES | spring / summer / autumn / winter |
| freezable | boolean | NO | default: false |
| created_at | datetime | NO | |
| updated_at | datetime | NO | |

---

### 3. production_histories

商品の作成履歴。商品削除時はproduct_idをNULL化（dependent: :nullify）。

| カラム名 | 型 | NULL | 備考 |
|---------|-----|------|------|
| id | bigint | NO | PK |
| product_id | bigint | YES | FK → products（NULL許容） |
| made_on | date | NO | 作成日 |
| note | text | YES | その回のメモ |
| created_at | datetime | NO | |
| updated_at | datetime | NO | |

---

### 4. reviews

| カラム名 | 型 | NULL | 備考 |
|---------|-----|------|------|
| id | bigint | NO | PK |
| user_id | bigint | NO | FK → users |
| product_id | bigint | NO | FK → products |
| rank | integer | NO | 1〜5 |
| content | text | YES | 300文字以内 |
| created_at | datetime | NO | |
| updated_at | datetime | NO | |

**制約**: user_id × product_id はUNIQUE（1人1レビュー）

---

### 5. favorites

| カラム名 | 型 | NULL | 備考 |
|---------|-----|------|------|
| id | bigint | NO | PK |
| user_id | bigint | NO | FK → users |
| product_id | bigint | NO | FK → products |
| created_at | datetime | NO | |

**制約**: user_id × product_id はUNIQUE

---

### 6. vote_campaigns

管理者がイベントごとに作成する投票。activeがtrueのものだけトップページに表示。

| カラム名 | 型 | NULL | 備考 |
|---------|-----|------|------|
| id | bigint | NO | PK |
| title | string | NO | 例: クリスマスケーキ2025 |
| description | text | YES | |
| active | boolean | NO | default: false |
| starts_at | datetime | YES | |
| ends_at | datetime | YES | |
| created_at | datetime | NO | |
| updated_at | datetime | NO | |

---

### 7. vote_campaign_products（中間テーブル）

管理者がキャンペーンに紐づける候補商品（3つ程度）。

| カラム名 | 型 | NULL | 備考 |
|---------|-----|------|------|
| id | bigint | NO | PK |
| vote_campaign_id | bigint | NO | FK → vote_campaigns |
| product_id | bigint | NO | FK → products |
| created_at | datetime | NO | |

**制約**: vote_campaign_id × product_id はUNIQUE

---

### 8. votes

| カラム名 | 型 | NULL | 備考 |
|---------|-----|------|------|
| id | bigint | NO | PK |
| vote_campaign_id | bigint | NO | FK → vote_campaigns |
| user_id | bigint | YES | FK → users（未ログイン許容する場合NULL可） |
| product_id | bigint | YES | 候補から選んだ商品のID |
| free_text | string | YES | 自由記入の場合 |
| created_at | datetime | NO | |
| updated_at | datetime | NO | |

**制約**: user_id × vote_campaign_id はUNIQUE（1人1票）

---

## ER図

```
users ──< reviews >── products
users ──< favorites >── products
users ──< votes >── vote_campaigns
products ──< production_histories
products ──< vote_campaign_products >── vote_campaigns
```

---

## 決定事項

- [x] votesのuser_idはNULL許容（未ログインユーザーの投票を許可する）
- [x] カテゴリーはenum管理（Railsのenumで固定値を定義）
- [ ] 会員ランクの種類と昇格条件（将来の拡張で対応、現在は `normal` のみ）
