# frozen_string_literal: true

require "rake"
require "rake/testtask"
require "rubocop/rake_task"
require "yard"

desc "Build the gem"
task :build do
  version = File.read(File.expand_path("lib/markdown_to_mrkdwn/version.rb", __dir__)).match(/VERSION = "(.*)"/)[1]
  sh "gem build markdown_to_mrkdwn.gemspec"
  mkdir_p "pkg"
  mv Dir["*.gem"], "pkg/"
  puts "Built pkg/markdown_to_mrkdwn-#{version}.gem"
end

desc "Install the gem locally"
task install: :build do
  version = File.read(File.expand_path("lib/markdown_to_mrkdwn/version.rb", __dir__)).match(/VERSION = "(.*)"/)[1]
  sh "gem install pkg/markdown_to_mrkdwn-#{version}.gem"
end

desc "Clean build artifacts"
task :clean do
  rm_rf "pkg"
  rm_f Dir["*.gem"]
  rm_rf "coverage"
  rm_rf "doc"
  rm_rf ".yardoc"
end

desc "Release gem to RubyGems"
task release: %i[clean quality build] do
  version = File.read(File.expand_path("lib/markdown_to_mrkdwn/version.rb", __dir__)).match(/VERSION = "(.*)"/)[1]

  puts "Releasing markdown_to_mrkdwn #{version}..."

  abort "Must be on main branch to release" unless `git branch --show-current`.strip == "main"

  abort "Working directory must be clean to release" unless `git status --porcelain`.strip.empty?

  sh "git tag -a v#{version} -m 'Release v#{version}'"

  sh "gem push pkg/markdown_to_mrkdwn-#{version}.gem"

  sh "git push origin v#{version}"

  puts "Released markdown_to_mrkdwn #{version}!"
end

Rake::TestTask.new(:test) do |t|
  t.libs << "lib"
  t.libs << "test"
  t.test_files = FileList["test/**/*_test.rb"]
  t.verbose = true
end

RuboCop::RakeTask.new

YARD::Rake::YardocTask.new do |t|
  t.files = ["lib/**/*.rb"]
  t.options = ["--readme", "README.md"]
end

desc "Run security audit"
task :audit do
  sh "bundle exec bundle-audit check --update"
end

desc "Run all quality checks"
task quality: %i[test rubocop audit]

task default: :quality
