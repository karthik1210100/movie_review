source "https://rubygems.org"

ruby file: ".ruby-version"

gem "rails", "~> 8.1.4"

# Database and web server
gem "sqlite3", "~> 2.11"
gem "puma", "~> 8.2"

# Front end
gem "importmap-rails"
gem "propshaft"
gem "stimulus-rails"
gem "turbo-rails"

gem "jbuilder"

# Accounts and permissions
gem "cancancan", "~> 3.7"
gem "devise", "~> 5.0"

# Movies
gem "acts-as-taggable-on", "~> 13.0"
gem "image_processing", "~> 2.3"
gem "ruby-vips", "~> 2.2", require: false
gem "will_paginate", "~> 4.0"

gem "bootsnap", require: false
gem "tzinfo-data", platforms: %i[ windows jruby ]

group :development, :test do
  gem "brakeman", require: false
  gem "bullet"
  gem "bundler-audit", require: false
  gem "debug", platforms: %i[ mri windows ]
  gem "factory_bot_rails"
  gem "rspec-rails", "~> 8.1"
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end
