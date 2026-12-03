# Martigua2

[![CI](https://github.com/joel1di1/martigua2/actions/workflows/main.yml/badge.svg)](https://github.com/joel1di1/martigua2/actions/workflows/main.yml)
[![Maintainability](https://qlty.sh/gh/joel1di1/projects/martigua2/maintainability.svg)](https://qlty.sh/gh/joel1di1/projects/martigua2)
[![Code Coverage](https://qlty.sh/gh/joel1di1/projects/martigua2/coverage.svg)](https://qlty.sh/gh/joel1di1/projects/martigua2)

The app behind [www.martigua.org](https://www.martigua.org): it manages handball clubs, their
sections, teams, players, trainings and matches.

Rails 8 on Ruby (version in `.ruby-version`), PostgreSQL, Slim, Tailwind, Hotwire
(Turbo + Stimulus), Solid Queue / Cache / Cable, RSpec.
Project notes and conventions are in [`CLAUDE.md`](CLAUDE.md): read it before contributing.

## Setup

Prerequisites: the Ruby version from `.ruby-version`, Docker, libvips (`brew install vips`),
Chrome for the JS feature specs (`SHOW_BROWSER=1` to watch them), PostgreSQL client tools
16+ (`brew install libpq`) for the restore and worktree scripts, and the
Heroku CLI with access to the app to restore production data.

```bash
docker compose up -d   # Postgres on localhost:54321
bin/setup              # bundle install, db:prepare, then starts bin/dev
```

## Daily commands

| Command | What it does |
|---------|--------------|
| `bin/dev` | Rails server and Tailwind watcher, on http://localhost:3000 |
| `bin/rspec` | Test suite |
| `bin/parallel_rspec spec` | Test suite on every CPU (once before: `RAILS_ENV=test bin/rails parallel:create parallel:load_schema`) |
| `bin/rubocop` | Lint (`-A` to autocorrect) |
| `bundle exec i18n-tasks missing` / `unused` / `check-normalized` | i18n checks, run them before pushing |

## Restore the production database locally

```bash
heroku pg:backups:capture -a martigua2
heroku pg:backups:download -a martigua2
pg_restore --verbose --clean --no-acl --no-owner -h localhost -p 54321 -U postgres -d martigua2_development latest.dump
bin/rails db:environment:set RAILS_ENV=development
bin/rails db:migrate
```

Uploaded files (avatars…) of that dump live in the production S3 bucket. To see them, add to your
`.env` (git-ignored): `ACTIVE_STORAGE_SERVICE=amazon`, `AWS_S3_ACCESS_KEY_ID` and `AWS_S3_SECRET_ACCESS_KEY`.
Without it, uploads go to `storage/` on disk.

## Several branches in parallel

```bash
bin/new-worktree my-feature   # ../martigua2-my_feature, branch my-feature
cd ../martigua2-my_feature
bin/dev                       # http://localhost:3010 for the first worktree (the script prints it)
bin/rm-worktree my-feature    # drops its databases and removes the worktree
```

Each worktree gets its own databases and port against the shared docker-compose stack, and
starts from `latest.dump` when that file is at the root of the main checkout. Details are
at the top of `bin/new-worktree`.

## Deployment

Production runs on Heroku: a `web` dyno (Puma) and a `worker` dyno (Solid Queue), with
migrations run on release (see `Procfile`).

## Agent workflow

Issues and pull requests can be handed to the coding agent with labels: `agent:refine!` on
an issue to refine it, `agent:dev!` on an issue to implement it or on a pull request to address
its review. Only labels added by the repository owner start it. See
`.github/workflows/agent.yml` and `config/managed_agents/`.

## License

MIT
