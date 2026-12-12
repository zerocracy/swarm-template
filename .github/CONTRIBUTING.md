# Contributing

Read [these guidelines](https://www.yegor256.com/2014/04/15/github-guidelines.html).

## Quick Start

```bash
bundle install
bundle exec rake
```

## Before submitting a PR

1. Run `bundle exec rubocop` — 0 offenses
2. Run `bundle exec rake` — all tasks pass (test + judges + rubocop)
3. Keep HoC ≤ 133 (`gem install hoc && hoc master..HEAD`)
4. PR body must include `Fixes #<issue-number>`
5. Write PR description and commits in English
6. After opening a PR, ask the target repository's [code owner](CODEOWNERS)
   for a review. For PRs to `zerocracy/swarm-template`, post
   `@yegor256 please review`.
