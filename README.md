# Sandbox App

**Sandbox App** is a demonstration Rails application built to showcase production-ready Rails 8 development skills, including background processing patterns, document-oriented datastores, and HTTP integrations.

## Overview

This application demonstrates:

- **Email Events Webhook Processing** (MongoDB/Mongoid)
- **Page Views Tracking** (PostgreSQL/ActiveRecord) with real-time updates
- **Multi-database Dashboard** combining both datastores
- **Modern Rails 8** patterns with Turbo Streams and Hotwire
- **RESTful JSON APIs** alongside HTML interfaces

## Features

### Email Events Webhook (MongoDB / Mongoid)

- Receives webhook events from email providers (e.g., SendGrid) via `POST /webhooks/email_event`
- Stores events in MongoDB with comprehensive metadata:
  - Provider, event type, status
  - Idempotency key for duplicate prevention
  - Raw payload storage
  - Processing metadata (processed_at, retry_count, error_message)
- **Idempotency enforcement** via unique index on `idempotency_key`
- Ready for background job processing with `ProcessEmailEventJob` integration
- Optimized with indexes on status, timestamps, and idempotency keys

### Page Views Tracking (PostgreSQL / ActiveRecord)

- Tracks page views with URL and user agent information
- `POST /page_views` - Create new page views (JSON or HTML/Turbo)
- `GET /page_views` - List page views (HTML or JSON API)
- **Real-time updates** using Turbo Streams - new views appear instantly without page reload
- Automatic broadcasting via `after_create_commit` callbacks

### Dashboard

- Unified view showing recent activity from both databases:
  - Page Views (PostgreSQL)
  - Email Events (MongoDB)
- Demonstrates reading from multiple persistence layers in a single interface

### Home Page

- Product-style overview explaining all features
- Ready-to-run `curl` examples for API testing
- Serves as lightweight API documentation

## Technical Stack

- **Ruby on Rails 8.x**
- **PostgreSQL** (ActiveRecord) for Page Views
- **MongoDB** (Mongoid) for Email Events
- **Turbo Streams / Hotwire** for real-time UI updates
- **Importmaps** for JavaScript
- **System fonts** and minimal CSS (no external frameworks)

## Getting Started

### Prerequisites

- Ruby (check `.ruby-version` or `Gemfile`)
- PostgreSQL
- MongoDB
- Bundler

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   bundle install
   ```

3. Set up databases:
   ```bash
   rails db:create
   rails db:migrate
   ```

4. Start the server:
   ```bash
   rails server
   ```

5. Visit `http://localhost:3000`

## API Examples

### Email Events Webhook

```bash
curl -X POST http://localhost:3000/webhooks/email_event \
  -H "Content-Type: application/json" \
  -d '{
    "provider": "sendgrid",
    "event_type": "delivered",
    "idempotency_key": "xyz999",
    "email": "user@test.com"
  }'
```

### Create Page View

```bash
curl -X POST http://localhost:3000/page_views \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "page_view": {
      "url": "https://example.com/page",
      "user_agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)"
    }
  }'
```

### Get Page Views (JSON)

```bash
curl -H "Accept: application/json" http://localhost:3000/page_views
```

## How This Demonstrates Production Rails Skills

### Modern Rails Codebase
- Rails 8 conventions and best practices
- Importmaps, Turbo, and Hotwire integration
- Clean controller/view organization

### Background & Async Workflows
- Idempotency patterns for webhook processing
- Background job integration hooks
- Retry and error handling structure

### Document-Oriented Datastore
- Mongoid models with explicit field definitions
- Strategic indexing for performance
- Real-world document modeling patterns

### HTTP APIs & Integrations
- Webhook endpoint for external providers
- JSON APIs with proper content negotiation
- External client integration examples

### Real-Time UI Updates
- Turbo Streams for live updates
- Broadcasting patterns with `after_create_commit`
- Seamless user experience without page reloads

### Multi-Database Architecture
- Simultaneous use of PostgreSQL and MongoDB
- Appropriate model choices for different data patterns
- Unified read interfaces

### Production-Ready Patterns
- Idempotency enforcement
- Error handling and validation
- Clean separation of concerns
- Testable architecture

## Project Structure

```
app/
  controllers/
    dashboard_controller.rb      # Unified dashboard
    email_events_controller.rb   # Email events UI
    home_controller.rb           # Landing page
    page_views_controller.rb     # Page views API & UI
    webhooks_controller.rb       # Webhook ingestion
  models/
    email_event.rb              # Mongoid model
    page_view.rb                # ActiveRecord model
  views/
    dashboard/                  # Dashboard views
    email_events/               # Email events views
    home/                       # Home page
    page_views/                 # Page views UI
    layouts/                    # Application layout
```

## License

This is a demonstration project.
