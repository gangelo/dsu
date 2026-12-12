# frozen_string_literal: true

require 'rubygems/package'
require 'open3'

abort 'Usage: ruby script/check_package.rb GEM_FILE' unless ARGV.one?

private_paths = %r{
  (?:\A|/)
  (?:
    \.env(?:\.[^/]*)?\z|[^/]+\.bak\z|\.idea/|\.agents/|\.codex/|\.claude/|docs/ai/|
    scratch[^/]*\.rb\z|snippets\.rb\z|readme\.txt\z|
    [^/]+\.code-workspace\z|AGENTS\.md\z|CLAUDE\.md\z
  )
}x
tracked_output, status = Open3.capture2('git', 'ls-files', '-z')
abort 'Unable to inspect tracked files' unless status.success?

private_files = tracked_output.split("\0").grep(private_paths)
abort "Private development files are tracked: #{private_files.join(', ')}" unless private_files.empty?

files = Gem::Package.new(ARGV.first).contents
public_documents = %w[README.md CHANGELOG.md LICENSE.txt CODE_OF_CONDUCT.md]
unexpected = files.reject do |path|
  (path.start_with?('lib/') && path.end_with?('.rb')) ||
    path.match?(%r{\Alib/locales/.+\.yml\z}) ||
    path.match?(%r{\Alib/seed_data/.+(?:\.json|/\.dsu)\z}) ||
    path == 'exe/dsu' ||
    (path.start_with?('sig/') && path.end_with?('.rbs')) || public_documents.include?(path)
end
abort "Unexpected gem files: #{unexpected.join(', ')}" unless unexpected.empty?

required = public_documents + %w[
  exe/dsu
  lib/dsu.rb
  lib/dsu/env.rb
  lib/dsu/version.rb
  lib/seed_data/0/.dsu
  lib/seed_data/20230613121411/.dsu
  lib/seed_data/20240210161248/.dsu
  lib/seed_data/20240210161248/dsu/projects/default/project.json
]
required += Dir['lib/locales/**/*.yml', 'lib/seed_data/**/*.json', 'lib/seed_data/**/.dsu']
missing = required - files
abort "Missing public gem files: #{missing.join(', ')}" unless missing.empty?

puts "Verified #{files.length} public gem files; no tracked private development files."
