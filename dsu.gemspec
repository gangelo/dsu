# frozen_string_literal: true

require_relative 'lib/dsu/version'

Gem::Specification.new do |spec|
  spec.name = 'dsu'
  spec.version = Dsu::VERSION

  spec.authors      = ['Gene M. Angelo, Jr.']
  spec.email        = ['public.gma@gmail.com']

  spec.summary      = 'dsu (Agile Daily Stand Up/DSU) mini-manager.'
  spec.description  = <<-DESC
    dsu is ruby gem that enables anyone practicing Agile methodology to record, keep track of, and manage their daily standup (DSU) activities.

    * dsu uses no network connections whatsoever.
    * dsu stores all of its data locally, in .json files.
    * dsu is a simple (but powerful) command-line tool for users who love to work within the terminal.
    * dsu versioning follows the semantic versioning standard (MAJOR.MINOR.PATCH).
  DESC
  spec.homepage = 'https://github.com/gangelo/dsu'
  spec.license = 'MIT'
  spec.required_ruby_version = Gem::Requirement.new('>= 3.3', '< 4.1')

  spec.metadata['documentation_uri'] = 'https://github.com/gangelo/dsu/wiki'
  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['bug_tracker_uri'] = "#{spec.homepage}/issues"
  spec.metadata['changelog_uri'] = 'https://github.com/gangelo/dsu/blob/main/CHANGELOG.md'

  spec.files = Dir[
    'lib/**/*.rb', 'lib/locales/**/*.yml', 'lib/seed_data/**/*.json',
    'lib/seed_data/**/.dsu', 'sig/**/*.rbs', 'exe/dsu', 'README.md',
    'CHANGELOG.md', 'LICENSE.txt', 'CODE_OF_CONDUCT.md'
  ].sort
  spec.bindir = 'exe'
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  spec.add_dependency 'activesupport', '>= 8.1.4.1', '< 9.0'
  spec.add_dependency 'activemodel', '>= 8.1.4.1', '< 9.0'
  spec.add_dependency 'csv', '>= 3.3.7', '< 4.0'
  spec.add_dependency 'i18n', '>= 1.14', '< 2.0'
  spec.add_dependency 'json', '>= 2.19.9', '< 4.0'
  spec.add_dependency 'colorize', '>= 1.1', '< 2.0'
  spec.add_dependency 'os', '>= 1.1', '< 2.0'
  spec.add_dependency 'thor', '~> 1.5'
  spec.add_dependency 'thor_nested_subcommand', '~> 2.0'
  spec.add_dependency 'tzinfo-data', '>= 1.2026.6', '< 2.0'

  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.post_install_message = <<~POST_INSTALL
    Thank you for installing dsu.

    Run `dsu` from your command line to get started.

    View the dsu README.md here: https://github.com/gangelo/dsu
    View the dsu CHANGELOG.md: https://github.com/gangelo/dsu/blob/main/CHANGELOG.md

                *
               ***
             *******
            *********
     ***********************
        *****************
          *************
         ******* *******
        *****       *****
       ***             ***
      **                 **

    Using dsu? dsu is made available free of charge. Please consider giving dsu a STAR on GitHub as well as sharing dsu with your fellow developers on social media.

    Knowing that dsu is being used and appreciated is a great motivator to continue developing and improving dsu.

    >>> Star it on github: https://github.com/gangelo/dsu
    >>> Share on social media: https://rubygems.org/gems/dsu

    Thank you!

    <3 Gene

    dsu now uses "Projects"! Run `dsu help project` to get started. Or, visit the dsu wiki for more information: https://github.com/gangelo/dsu/wiki/Managing-dsu-Projects
  POST_INSTALL
end
