# Gravitas

> A high-performance, minimalist Project Management System built with Ruby on Rails 8.

Gravitas is inspired by tools like Linear and Notion — fast, clean, and developer-friendly. It follows the Rails 8 "One-Person Framework" philosophy: convention over configuration, no unnecessary abstractions, and a modern Hotwire-powered UI.

## ✨ Features

- **Authentication** — Built-in Rails 8 `has_secure_password` (no Devise)
- **Project Management** — Full CRUD for Projects
- **Issue Tracking** — Issues with statuses (Backlog, In Progress, Completed), assignees, and authors
- **Hotwire / Turbo** — Inline issue creation without page reloads using Turbo Frames & Streams
- **Fragment Caching** — Issue lists cached via Solid Cache, auto-invalidated on changes
- **Background Jobs** — Solid Queue for async job processing
- **Minimalist UI** — Tailwind CSS with a clean, whitespace-heavy SaaS aesthetic

## 🛠 Tech Stack

| Layer       | Technology                        |
|-------------|-----------------------------------|
| Framework   | Ruby on Rails 8.0                 |
| Language    | Ruby 4.0                          |
| Database    | PostgreSQL (via Docker)           |
| CSS         | Tailwind CSS                      |
| JS          | Hotwire (Turbo + Stimulus)        |
| Queue       | Solid Queue                       |
| Cache       | Solid Cache                       |
| Auth        | Rails built-in `has_secure_password` |

## 🚀 Getting Started

### Prerequisites

- Ruby 4.0+ (via Homebrew)
- Docker & Docker Compose
- Node.js (for Tailwind compilation)

### Setup

```bash
# 1. Start the PostgreSQL database
docker compose up -d

# 2. Install Ruby dependencies
bundle install

# 3. Set up the database
bin/rails db:create db:migrate

# 4. Start the development server (Rails + Tailwind watcher)
bin/dev
```

Then visit `http://localhost:3000`, create an account, and start managing projects!

## 📁 Project Structure

```
app/
├── controllers/
│   ├── projects_controller.rb   # Project CRUD
│   └── issues_controller.rb     # Issue CRUD (nested under projects)
├── models/
│   ├── user.rb                  # has_secure_password, issue associations
│   ├── project.rb               # has_many issues
│   └── issue.rb                 # belongs_to project, author, assignee; enum status
├── views/
│   ├── projects/                # Project list, detail, form views
│   └── issues/                  # Issue form, Turbo Stream templates
└── jobs/
    └── process_issue_job.rb     # Solid Queue background job example
```

## License

MIT
