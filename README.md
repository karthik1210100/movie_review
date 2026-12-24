<div align="center">

# Movie Review

**A Ruby on Rails app for movie reviews, ratings and comments.**

[![CI](https://img.shields.io/github/actions/workflow/status/karthik1210100/movie_review/rubyonrails.yml?branch=main&style=for-the-badge&label=CI&logo=github)](https://github.com/karthik1210100/movie_review/actions/workflows/rubyonrails.yml)
&nbsp;
[![Ruby on Rails](https://img.shields.io/badge/Ruby_on_Rails-CC0000?style=for-the-badge&logo=rubyonrails&logoColor=white)](https://rubyonrails.org)
&nbsp;
[![RSpec](https://img.shields.io/badge/Tested_with-RSpec-5a6350?style=for-the-badge)](https://rspec.info)
&nbsp;
[![License: MIT](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](LICENSE)

[Code walkthrough](#follow-an-account-through-the-code) &middot; [Features](#features) &middot; [Built with](#built-with) &middot; [Domain model](#domain-model) &middot; [Getting started](#getting-started)

</div>

![Movie catalogue with search, date filters, posters, genre tags and average ratings](docs/catalogue.png)

<sub>Sample data: the films and accounts shown are invented.</sub>

---

## What it is

A full-stack, server-rendered Rails app for discovering and reviewing movies. You sign up, browse a catalogue with posters and trailers, rate and review films, and discuss them in review comments.

## Follow an account through the code

Start with the [registration request spec](spec/requests/registrations_controller_spec.rb). It exercises both ends of the account lifecycle.

1. **Sign up.** The test posts to `/users`, checks that one user was created and verifies the redirect to the movie catalogue.
2. **Check ownership.** In [Ability](app/models/ability.rb), the CanCanCan rule matches a record's user to the signed-in user. The rule is separate from the registration tests.
3. **Close the account.** The deletion example signs in a factory user, clears previous mail deliveries, then checks for one outgoing email and a redirect to sign-in.

After [setup](#getting-started), run just the two request examples with

```bash
bundle exec rspec spec/requests/registrations_controller_spec.rb
```

## Features

- **Accounts** — sign up and log in with Devise, with password reset and remember-me.
- **Movies** — each film has a poster (Active Storage), a trailer URL, genre tags, and a release date.
- **Reviews** — write, edit, and delete reviews on any movie.
- **Ratings** — rate a movie and see its running average, kept fast with a counter cache.
- **Review comments** — discuss a review in the comments below it.
- **Ownership checks** — CanCanCan defines permissions for records associated with the signed-in user.
- **Tested** — RSpec request and mailer specs with FactoryBot data, run on every push via GitHub Actions.

## Built with

| Area | Tech |
|---|---|
| Framework | Ruby 4.0, Rails 8.1 with Hotwire (server-rendered, MVC) |
| Auth | Devise |
| Authorization | CanCanCan |
| Media & files | Active Storage + image_processing |
| Tagging | acts-as-taggable-on |
| Database | SQLite (dev / test) |
| Tests & CI | RSpec &middot; FactoryBot &middot; GitHub Actions |

## Domain model

```
User ──< Review ──< Comment      a user writes reviews; comments belong to a review
User ──< Rating >── Movie         ratings link users and movies
Movie ──< Taggings (genres)       genres via acts-as-taggable-on

Movie: Active Storage poster · trailer_url · average_rating (+ counter cache)
```

## Getting started

You need the Ruby version in [.ruby-version](.ruby-version), and [libvips](https://www.libvips.org/install.html) to resize posters and profile pictures.

```bash
bundle install
rails db:setup        # create, load schema, and seed
rails server          # http://localhost:3000
```

Run the test suite:

```bash
bundle exec rspec
```

## Project layout

```
app/
  models/        User, Movie, Review, Rating, Comment, Ability
  controllers/   movies, reviews, ratings, comments + Devise controllers
spec/
  requests/      request specs
  mailers/       mailer specs
.github/workflows/rubyonrails.yml   CI
```

## License

MIT — see [LICENSE](LICENSE). © Karthikeyan Subramanian

---

<div align="center">

Built by [Karthikeyan Subramanian](https://github.com/karthik1210100) &middot; [LinkedIn](https://www.linkedin.com/in/karthik-webdev/) &middot; [Portfolio](https://karthik1210100.github.io/portfolio_2026/)

If this is a useful Rails reference, a ⭐ is appreciated.

[![Star](https://img.shields.io/github/stars/karthik1210100/movie_review?style=social)](https://github.com/karthik1210100/movie_review/stargazers)

</div>
