# frozen_string_literal: true

require 'rake'
require 'rake/clean'

CLEAN.include('pkg')

desc 'Run specs'
task :spec do
  sh 'bundle exec rspec'
end

desc 'Lint with RuboCop'
task :lint do
  sh 'bundle exec rubocop'
end

desc 'Build gem (dummy)'
task :build do
  sh "mkdir -p pkg && echo 'build artifacts go here' > pkg/README.txt"
end

task default: %i[lint spec]
