source "https://rubygems.org"

# rails new mini_blog -d postgresql -c bootstrap -T -j esbuild
# 上記コマンドでデフォルトインしたもの以外にコメント付与すること
gem "rails", "~> 8.1.1"
gem "propshaft"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "jsbundling-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "cssbundling-rails"
gem "jbuilder"
gem "tzinfo-data", platforms: %i[ windows jruby ]
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"
gem "bootsnap", require: false
gem "kamal", require: false
gem "thruster", require: false
gem "image_processing", "~> 1.2"
gem 'haml-rails', "~> 3.0" # hamlのため追加
gem 'devise', "~> 4.9" # 認証のため追加
gem 'devise-i18n', "~> 1.15" # 認証機能日本語化のため追加
gem 'simple_form', '~> 5.4' # フォームの入力を簡素化するため追加

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "bundler-audit", require: false
  gem "brakeman", require: false
  gem 'sgcop', github: 'SonicGarden/sgcop', branch: 'main' # sgcop準拠のため追加
  gem "rspec-rails", "~> 8.0" # rpecのため追加
end

group :development do
  gem "web-console"
  gem "html2haml" # haml変換のため追加
end

group :test do
  gem "simplecov", "~> 0.0", require: false # rpecカバレッジ取得のため追加
end