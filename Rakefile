require "minitest/test_task"

desc "Start local site"
task :start do
  sh "bundle exec jekyll serve"
end

desc "Build site"
task :build do |_, args|
  sh "bundle exec jekyll build"
end

Minitest::TestTask.create(:test) do |t|
  t.warning = false
  t.test_globs = ["tests/**/*_test.rb"]
end

task :default => :start
