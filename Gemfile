source "https://rubygems.org"

%w[actionpack actionview activesupport railties].each do |name|
  gem name, "8.2.0.alpha", path: "vendor/rails/#{name}"
end

%w[rspec-core rspec-support rspec-mocks rspec-expectations].each do |name|
  gem name, path: "vendor/rspec/#{name}"
end

gem "rspec-rails", path: "."
gem "minitest", "~> 5.0"
