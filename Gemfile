source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '~> 3.2.0'

gem 'rails', '~> 7.1.0'
# gem 'pg', '~> 1.5'  # PostgreSQL用（本番環境で使用）
gem 'sqlite3', '~> 1.4'  # 開発環境用（簡単に始められます）
gem 'puma', '~> 6.0'
gem 'sass-rails', '>= 6'
gem 'importmap-rails'
gem 'turbo-rails'
gem 'stimulus-rails'
gem 'jbuilder', '~> 2.11'
gem 'bootsnap', '>= 1.4.4', require: false

# Authentication & Authorization
gem 'devise'
gem 'pundit'

# PDF Generation
gem 'grover'

# Audit Logging
gem 'paper_trail'

# Money handling
gem 'money-rails'

# Active Storage (for PDF files)
gem 'aws-sdk-s3', require: false

group :development, :test do
  gem 'byebug', platforms: [:mri, :mingw, :x64_mingw]
  gem 'rspec-rails'
  gem 'factory_bot_rails'
end

# Windows環境用
gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw, :jruby]

group :development do
  gem 'web-console', '>= 4.1.0'
  gem 'listen', '~> 3.3'
  gem 'spring'
  gem 'wdm', '>= 0.1.0'  # Windows用ファイル変更監視
end
