# Contributing

Thanks for your interest!

## Setup
1. Fork and clone this repository.
2. Run `bundle install` to install dependencies.
3. Run `bundle exec rspec` and `bundle exec rubocop` to verify everything is green.

## Workflow
- Create a feature branch from `main` using conventional names like `feat/...`, `fix/...`, or `docs/...`.
- Add tests for your changes.
- Ensure CI passes locally before pushing.
- Open a Pull Request—link issues where relevant.

## Commit Messages
Use [Conventional Commits](https://www.conventionalcommits.org/):
- `feat: add new greeter variant`
- `fix: handle empty name`
- `docs: update README`

## Code Style
- Follow RuboCop (run `bundle exec rubocop -A` for safe auto-corrections).
- Keep methods small and focused.
