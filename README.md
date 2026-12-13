# `dsu`

[![Ruby](https://github.com/gangelo/dsu/actions/workflows/ruby.yml/badge.svg)](https://github.com/gangelo/dsu/actions/workflows/ruby.yml)
[![GitHub version](http://badge.fury.io/gh/gangelo%2Fdsu.svg?refresh=16)](https://badge.fury.io/gh/gangelo%2Fdsu)
[![Gem Version](https://badge.fury.io/rb/dsu.svg?refresh=16)](https://badge.fury.io/rb/dsu)
[![Documentation](http://img.shields.io/badge/docs-rdoc.info-blue.svg)](http://www.rubydoc.info/gems/dsu/)
[![Report Issues](https://img.shields.io/badge/report-issues-red.svg)](https://github.com/gangelo/dsu/issues)
[![License](http://img.shields.io/badge/license-MIT-yellowgreen.svg)](#license)

`dsu` is a [ruby gem](https://rubygems.org/gems/dsu) that enables anyone practicing the [Agile methodology](https://www.agilealliance.org/agile101/) to record, keep track of and manage their [daily standup (DSU)](https://www.agilealliance.org/glossary/daily-meeting/) activities.

- `dsu` uses _no_ network connections whatsoever.
- `dsu` stores all of its data _locally_, in .json files.
- `dsu` is a simple (but powerful) command-line tool for users who _love_ to work within the terminal.
- `dsu` versioning follows the [semantic versioning standard](https://semver.org/) (MAJOR.MINOR.PATCH).
  - See the [CHANGELOG.md](https://github.com/gangelo/dsu/blob/main/CHANGELOG.md) before upgrading to a MAJOR `dsu` version.
  - See the [Exporting DSU entries](https://github.com/gangelo/dsu/wiki/Exporting-DSU-entries) wiki on how to export (backup) your data.

# Installation
```shell
gem install dsu
```

# Documentation
The [dsu wiki](https://github.com/gangelo/dsu/wiki) is currently the gold standard for `dsu` documentation.

# Examples
* The [dsu wiki](https://github.com/gangelo/dsu/wiki) is replete with practical examples on how to use `dsu`.
* Visit the [How I use dsu daily as an Agile developer](https://github.com/gangelo/dsu/wiki/How-I-use-dsu-daily-as-an-Agile-developer) wiki for examples of how _I_ use `dsu` on a daily basis.

# Supported Ruby versions

Version 4.0.0 supports CRuby **3.3, 3.4, and 4.0** (`>= 3.3`, `< 4.1`).
GitHub Actions tests the latest patch of each series on Linux, macOS, and Windows.
The development default is Ruby 4.0.10.

The runtime uses Active Model and Active Support 8.1.4.1 or later within 8.x,
Thor 1.5, and thor_nested_subcommand 2.x. CSV and JSON are explicit dependencies,
including on Ruby versions that no longer bundle them.

# Upgrading to 4.0.0

This is a major release because support for older Ruby and dependency versions
has been removed. Review the [changelog](CHANGELOG.md) before upgrading.
Back up your existing `~/.dsu` configuration and `~/dsu/` data directory first.
Version 4.0.0 retains the existing data schema (`20240210161248`); it does not
introduce a new migration. Existing migrations still run automatically when the
application loads, including on first use.

Project names must be single directory names. Names containing `/`, `\`, or
`:` and names consisting only of dots or spaces are rejected to keep project
operations inside the projects directory. Spaces in ordinary names remain supported.
Renames validate the destination before moving project data.

An unrelated `.env.development` file in the current directory is no longer loaded
automatically. Source development must explicitly select `DSU_ENV=development`
before running the CLI or console. That mode uses the checkout's
`.development_home` directory and requires the development dependencies.

# Quick start

```shell
dsu version
dsu add "Finished the configuration upgrade"
dsu list today
dsu project list
dsu help project
dsu project help rename
```

Use the [wiki](https://github.com/gangelo/dsu/wiki) for project management,
CSV import/export, themes, and date options. Normal commands operate on the
current user's local data. Command errors are displayed in the terminal; scripts
should not assume every displayed error produces a nonzero exit status.

# Development

```shell
bundle install
bundle exec rake
bundle exec bundle-audit check --update
bundle exec yard doc --no-output --no-save
```

The suite expects US Eastern local time to match its Active Support time zone.
Set `TZ=EST5EDT` in the test process environment; this POSIX value works with
native Windows Ruby as well as Linux and macOS. CI sets it and checks winter
and summer UTC offsets before running the suite. `America/New_York` is also
supported on Linux/macOS, but is not a portable native Windows `TZ` value.

The test helper selects test mode before loading application code, preventing
production migrations. Each example gets its own temporary directory, which is
removed afterward. Set `DSU_TEST_TMPDIR` to an existing directory to choose the
parent for test storage. Tests do not need a `.env.test` file or SimpleCov.

`bundle exec reek lib` reports code smells. There are existing findings in legacy
code; a successful test/lint run does not imply that this separate report is clean.

To inspect the distributable package:

```shell
gem build dsu.gemspec --output /tmp/dsu.gem
ruby script/check_package.rb /tmp/dsu.gem
```

The package check verifies the archive allowlist, required locale and migration
seed assets, and tracked private development files.

# Releasing

Review the complete changes before committing. After the release PR is approved
and merged, require green main CI for all supported Ruby/platform combinations.
Build and inspect the exact reviewed commit, confirm the version, and obtain
explicit approval before publication. Add an annotated `vVERSION` tag to that
commit and push the tag without moving an existing release tag. Verify the
RubyGems artifact, then record its date, source commit, version tag, and SHA-256
checksum in the changelog through a reviewed PR.

Copyright (c) 2023-2026 Gene Angelo. See [LICENSE](LICENSE.txt) for details.
