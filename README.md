# Ruby × GitHub Tutorial

![Banner](assets/banner.svg)

A hands-on tutorial repository to learn **Ruby basics**, **Git** workflows, and **GitHub** features—complete with CI via **GitHub Actions**, tests with **RSpec**, linting with **RuboCop**, and a clean project structure.

> Clone, run, test, push, open a PR, watch CI pass, and ship a release. 🚀

---

## Quick Start

```bash
# 1) Install Ruby (3.2+ recommended) and Bundler
ruby -v
gem install bundler

# 2) Install dependencies
bundle install

# 3) Run the CLI
ruby bin/hello --name "Ada"

# 4) Run tests
bundle exec rspec

# 5) Lint
bundle exec rubocop

# 6) Build the gem (optional)
bundle exec rake build
```
---

## Repo Tour

```
.
├─ bin/hello              # CLI entry point
├─ lib/tutorial/version.rb
├─ lib/tutorial/greeter.rb
├─ spec/greeter_spec.rb   # RSpec tests
├─ Gemfile                # Dependencies
├─ Rakefile               # Build + tasks
├─ .rubocop.yml           # Lint rules
├─ .github/workflows/ci.yml  # GitHub Actions CI
├─ CONTRIBUTING.md
├─ CODE_OF_CONDUCT.md
├─ LICENSE
└─ README.md
```

---

## What You'll Learn

- Create a local repo, add/commit/push changes
- Branching and Pull Requests (PRs)
- Writing and running Ruby code with tests
- Setting up GitHub Actions CI for Ruby
- Releasing via tags & GitHub Releases
- Good open-source hygiene (CONTRIBUTING, CoC, license)

---

## Visual Guide (Mermaid)

### 1) Git Flow Overview
```mermaid
flowchart LR
  A[Feature idea] --> B[Create branch]
  B --> C[Commit & push]
  C --> D[Open Pull Request]
  D --> E[CI checks]
  E -->|pass| F[Code review]
  F -->|approve| G[Merge to main]
  G --> H[Tag & Release]
```

### 2) PR Lifecycle
```mermaid
sequenceDiagram
  participant Dev as Developer
  participant GH as GitHub
  Dev->>GH: Push branch
  Dev->>GH: Open PR
  GH-->>Dev: Triggers CI (RSpec + RuboCop)
  Dev->>GH: Address review comments
  GH-->>Dev: All checks pass
  Dev->>GH: Merge PR
  GH-->>Dev: Release created from tag
```

---

## Step-by-Step: From Zero to PR

1. **Fork** this repo (or click *Use this template* on GitHub).
2. **Clone** your copy:
   ```bash
   git clone https://github.com/<you>/ruby-github-tutorial.git
   cd ruby-github-tutorial
   ```
3. **Create a branch**:
   ```bash
   git checkout -b feat/add-greeting
   ```
4. **Make a change** (edit `lib/tutorial/greeter.rb` or add a new command).
5. **Run tests & lint**:
   ```bash
   bundle exec rspec
   bundle exec rubocop
   ```
6. **Commit & push**:
   ```bash
   git add -A
   git commit -m "feat: improved greeting"
   git push -u origin HEAD
   ```
7. **Open a Pull Request** on GitHub.
8. Ensure **CI passes** (see **Actions** tab).
9. Request **review**, address comments, and **merge**.

---

## Continuous Integration (CI)

This repo includes a minimal **GitHub Actions** workflow that runs on push and pull requests:
- Installs Ruby
- Caches gems
- Runs RuboCop and RSpec

See: [`.github/workflows/ci.yml`](.github/workflows/ci.yml)

---

## Release Workflow

1. Bump version in [`lib/tutorial/version.rb`](lib/tutorial/version.rb).
2. Commit with a message like `chore(release): vX.Y.Z`.
3. Tag and push:
   ```bash
   git tag vX.Y.Z
   git push --tags
   ```
4. Create a **GitHub Release** from the tag. (Optionally, attach built artifacts from `pkg/`.)

---

## Badges

![CI](https://img.shields.io/github/actions/workflow/status/yourname/ruby-github-tutorial/ci.yml?label=CI)
![License](https://img.shields.io/badge/license-MIT-green)
![Ruby](https://img.shields.io/badge/Ruby-3.2+-red)

> Replace `yourname` with your GitHub username after pushing.

---

## Troubleshooting

- **Bundler not found** → `gem install bundler`
- **RuboCop offenses** → run `bundle exec rubocop -A` to auto-correct what’s safe
- **CI fails** → click into the failing job log for details
- **Windows** → use PowerShell; commands are similar

---

## License

MIT © 2025 You. See [LICENSE](LICENSE).
