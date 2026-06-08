# Recipe Book (Книга рецептів)

A Ruby on Rails web application for publishing, browsing, and managing recipes. Guests can browse and search recipes without an account. Registered users can create, rate, comment, and save recipes. An admin account provides full content moderation.

## Features

- Browse all recipes, search by title, filter by category, sort by rating / A–Z / Z–A / newest
- View individual recipe pages with rich-text description, banner image, gallery, tags, category, and rating
- User registration, sign-in (by username), and password reset (Devise)
- Create, edit, and delete own recipes (authenticated users)
- Rich-text recipe descriptions (ActionText / Trix editor)
- Banner image and multiple-photo gallery per recipe (Active Storage)
- 1–5 star ratings and comments via a combined review form (non-owners only)
- Save recipes to a personal collection (non-owners only)
- User dashboard: my recipes, saved recipes, profile settings (change username / password)
- Admin panel at `/admin`: moderate recipes, comments, users (block/unblock), and categories

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Ruby on Rails 8.1 |
| Database (dev/test) | SQLite 3 |
| Database (production) | PostgreSQL |
| CSS | Tailwind CSS + Flowbite |
| JavaScript | Importmap, Hotwire (Turbo + Stimulus) |
| Assets | Propshaft |
| Auth | Devise (login by username) |
| Rich text | ActionText / Trix |
| File storage | Active Storage + image_processing |
| Background jobs | Solid Queue |
| Deployment | Kamal (Docker) |

## Getting Started

```bash
# Install dependencies
bundle install

# Set up the database and seed admin + categories
bin/rails db:schema:load db:seed

# Start the development server (Rails + Tailwind watcher)
bin/dev
```

The app runs at `http://localhost:3000`. Recipes are listed at `/home`.

Default admin credentials: username `admin`, password `admin`.

## Development Commands

```bash
bin/rails test                                         # run all tests
bin/rails test test/models/receipt_test.rb             # run a single test file
bin/rails db:migrate                                   # run pending migrations
bin/rails console                                      # open Rails console
bin/rubocop                                            # lint
bin/brakeman                                           # static security analysis
bin/bundler-audit                                      # dependency vulnerability check
```

## Routes

| Path | Action |
|---|---|
| `/` | Redirects to `/home` |
| `GET /home` | Recipe listing (search, filter, sort) |
| `GET /home/:id` | Recipe detail |
| `GET /home/new` | New recipe form (auth required) |
| `GET /home/:id/edit` | Edit recipe form (owner or admin) |
| `POST /home/:id/review` | Submit rating and/or comment |
| `GET /users/sign_in` | Sign in |
| `GET /users/sign_up` | Register |
| `GET /users/password/new` | Password reset |
| `GET /dashboard` | User dashboard — my recipes |
| `GET /dashboard/saved` | User dashboard — saved recipes |
| `GET /dashboard/settings` | User dashboard — profile settings |
| `GET /admin` | Admin panel |
| `GET /admin/receipts` | Admin — recipe moderation |
| `GET /admin/comments` | Admin — comment moderation |
| `GET /admin/users` | Admin — user management |
| `GET /admin/categories` | Admin — category management |
