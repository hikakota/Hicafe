source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.4.7"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 7.0.10"

# Tailwind CSS
gem "tailwindcss-rails"

# The original asset pipeline for Rails [https://github.com/rails/sprockets-rails]
gem "sprockets-rails"

# Use postgresql as the database for Active Record
gem "pg", "~> 1.1"

# Use the Puma web server [https://github.com/puma/puma]
gem "puma", ">= 5.0"

# Use JavaScript with ESM import maps [https://github.com/rails/importmap-rails]
gem "importmap-rails"

# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"

# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails"

# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem "jbuilder"

# Use Redis adapter to run Action Cable in production
# gem "redis", "~> 4.0"

# Use Kredis to get higher-level data types in Redis [https://github.com/rails/kredis]
# gem "kredis"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ mingw mswin x64_mingw jruby ]

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# 画像変換（ActiveStorage用）
gem "image_processing", "~> 1.2"

# Sass（ActiveAdmin用）
gem "sassc-rails"

# ============================================================
# 認証
# ============================================================

# ユーザー認証（Rails 7.0対応のため4.x系を使用）
gem "devise", "~> 4.9"

# Google OAuthログイン
gem "omniauth-google-oauth2"

# OmniAuthのCSRF対策（Rails必須）
gem "omniauth-rails_csrf_protection"

# ============================================================
# 管理画面
# ============================================================

gem "activeadmin"
gem "ransack"  # ActiveAdminの検索機能

# ============================================================
# 画像アップロード
# ============================================================

# Cloudinary連携
gem "cloudinary"

# ============================================================
# 便利系
# ============================================================

# ページネーション
gem "pagy"

# 環境変数（.envファイル読み込み）
gem "dotenv-rails"

group :development, :test do
  gem "debug", platforms: %i[ mri mingw x64_mingw ]
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end
