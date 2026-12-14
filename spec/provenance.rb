require "digest"
require "rspec/rails/version"

def fingerprint(file)
  Digest::SHA256.file(file).hexdigest
end

puts "#{RUBY_DESCRIPTION}, Bundler #{Bundler::VERSION}"
puts "Consumer Gemfile.lock SHA256 #{fingerprint("Gemfile.lock")}"
%w[actionview actionpack activesupport railties rspec-rails rspec-core rspec-support rspec-mocks rspec-expectations].each do |name|
  spec = Gem.loaded_specs.fetch(name)
  root = File.realpath(spec.full_gem_path)
  files = Dir.glob("lib/**/*", base: root).sort.select { |path| File.file?(File.join(root, path)) }
  hashes = files.map { |path| "#{path} #{fingerprint(File.join(root, path))}" }
  puts "#{spec.full_name} #{root} lib SHA256 #{Digest::SHA256.hexdigest(hashes.join("\n"))}"
end

root = File.realpath(Gem.loaded_specs.fetch("actionview").full_gem_path)
abort "Expected the freshly installed gem" unless root.include?("/commitkin-gem-")
source, line = ActionView::ViewPaths::ClassMethods.instance_method(:_prefixes).source_location
abort "Unexpected prefixes source" unless File.realpath(source) == "#{root}/lib/action_view/view_paths.rb"
abort "Unexpected Action View version" unless ActionView.version.to_s == "8.2.0.alpha"
puts "_prefixes #{source}:#{line} SHA256 #{fingerprint(source)}"
view_group = File.realpath("lib/rspec/rails/example/view_example_group.rb")
abort "Unexpected view example group" unless $LOADED_FEATURES.include?(view_group)
puts "rspec-rails #{RSpec::Rails::Version::STRING} #{view_group} SHA256 #{fingerprint(view_group)}"
puts "View spec SHA256 #{fingerprint("spec/rspec/rails/example/view_example_group_spec.rb")}"

RSpec.configure do |config|
  config.after(:suite) do
    features = $LOADED_FEATURES.grep(%r{/action_view(?:/|\.rb$)})
    abort "Mixed Action View paths" unless features.any? && features.all? { |f| File.realpath(f).start_with?("#{root}/lib/") }
    puts "Verified #{features.size} Action View files from #{root}"
  end
end
