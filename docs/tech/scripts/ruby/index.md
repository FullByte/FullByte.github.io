---
date: 2023-12-22
modified: 2026-12-10
description: Select a project's Ruby runtime and use RVM for historical Ruby versions.
tags:
- Tech
- Scripting
---

# Ruby

## Select the Project's Ruby Version

A `.ruby-version` file tells a version manager which installed interpreter to select. A `ruby` declaration in `Gemfile` states the version requirement Bundler checks; it does not install or switch the interpreter.

For example, a historical project might use:

``` text title=".ruby-version"
2.6.5
```

``` ruby title="Gemfile"
ruby "2.6.5"
```

Select the matching interpreter first, then run `ruby --version` and `bundle install`. `bundle install` resolves and installs gems; it does not prove that the application works on a different Ruby version. Run the project's tests when changing its runtime requirement.

Ruby 2.6 and 3.0 are deprecated/end-of-life. The old 2.6.5 and 3.0.2 examples are retained as references; current branch status is listed on [Ruby's maintenance page](https://www.ruby-lang.org/en/downloads/branches/).

## RVM on Linux, macOS or WSL

[RVM](https://rvm.io/rvm/install) manages multiple Ruby interpreters in a Unix-like shell; it is not a native Windows PowerShell version manager.

Install RVM and load it into the current shell:

``` sh
gpg --keyserver keyserver.ubuntu.com --recv-keys 409B6B1796C275462A1703113804BB82D39DC0E3 7D2BAF1CF37B13E2069D6956105BD0E739499BDB
curl -sSL https://get.rvm.io | bash -s stable
source "$HOME/.rvm/scripts/rvm"
```

Select the historical runtime:

``` sh
rvm install 2.6.5
rvm use 2.6.5
ruby --version
bundle install
```

If a legacy build fails on a modern OS, use a matching older build environment or update the project and its dependencies together. Changing only the version string in `Gemfile` does not fix interpreter or native-extension compatibility.
