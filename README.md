# Partner Interview App

Partner Interview App is a Rails API + Vue (Vite) project used for interview exercises.

## App Structure

Key folders and where to find things:

```text
app/
  controllers/
    api/                      # Rails JSON API controllers
    pages_controller.rb       # Server-rendered page entry point
  models/                     # ActiveRecord models
  blueprints/api/             # API serializers (Blueprinter)
  views/
    pages/                    # Rails page templates
  frontend/
    components/               # Shared Vue components
    pages/                    # Route-level Vue pages/screens
    api/                      # Frontend API modules
    router/                   # Vue Router setup
    lib/                      # Shared frontend utilities
    styles/                   # Frontend styles
    entrypoints/              # Vite/Rails frontend entrypoints
```

Common files:
- Controllers (backend): `app/controllers/api/projects_controller.rb`, `app/controllers/api/service_types_controller.rb`, `app/controllers/api/project_services_controller.rb`
- Models (backend): `app/models/project.rb`, `app/models/service_type.rb`, `app/models/project_service.rb`
- Frontend components: `app/frontend/components/App.vue`
- Frontend pages: `app/frontend/pages/ProjectsIndexPage.vue`, `app/frontend/pages/ProjectDetailPage.vue`

## Prerequisites

- Ruby `3.4.9`
- Bundler
- Node.js (current LTS recommended)
- npm
- SQLite3

## Manual Setup

1. Install Ruby gems:
```bash
bundle install
```

2. Install frontend dependencies:
```bash
npm install
```

3. Create and migrate the database:
```bash
bundle exec rails db:setup
```

`db:setup` also runs `db:seed`, so sample data is loaded on first setup.

If you already have a database and only need migrations:
```bash
bundle exec rails db:migrate
```

If you want to (re)load sample data only:
```bash
bundle exec rails db:seed
```

## Run Locally

Start Rails + Vite together:
```bash
bin/dev
```

This boots:
- Rails API/web server
- Vite dev server for Vue frontend assets

Open the Rails URL shown by Puma (look for `Listening on ...`). By default this is `http://127.0.0.1:3000`.
If the requested Rails or Vite port is already in use, `bin/dev` will automatically pick the next available port.

Frontend app routes:
- Projects list: `http://127.0.0.1:3000/projects`
- Project details: `http://127.0.0.1:3000/projects/:id`

## Run With Docker Compose

Start the app (Rails + Vite) in Docker:

```bash
docker compose up --build
```

Then open:
- `http://127.0.0.1:3000/projects` (frontend route)
- `http://127.0.0.1:3000/api/projects` (API)

Stop containers:

```bash
docker compose down
```

Remove volumes too (clean install state for gems/node_modules):

```bash
docker compose down -v
```

## Run Tests

Run all tests + lint/type checks in one command:
```bash
bin/check
```

Backend (RSpec):
```bash
bundle exec rspec
```

Frontend (Vitest):
```bash
npm run test:frontend
```

## Linting

Backend (RuboCop):
```bash
bundle exec rubocop
```

Frontend (ESLint):
```bash
npm run lint:frontend
```

Frontend type checks (TypeScript):
```bash
npm run typecheck:frontend
```

## Report Preview Notes

- API contract: `POST /api/projects/:id/report_preview` with JSON `{ "template": "...", "project_service_id": 123 }`
- Response shape: raw plain text (`text/plain`) containing the rendered output only
- Boundary choice: the controller validates request input, project ownership, and shared API error semantics; `ReportRenderer` owns token replacement so preview rendering stays reusable and testable outside HTTP.
- Guardrails: unsupported tokens resolve to an empty string instead of raising, which keeps draft previews resilient while still limiting rendering to known tokens.
- Deferred on purpose: richer template syntax, token authorization beyond the static whitelist, and any caching or compiled-template optimization until preview volume or template complexity justifies it.
