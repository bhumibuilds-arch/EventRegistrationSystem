# EventHub — Event Registration & Management System (Flutter + Serverpod)

A full-stack Event Registration & Management System built with **Flutter**, **Serverpod 4.2.0**, **PostgreSQL**, and **Docker Compose**. Supports two distinct roles (**Participant** and **Event Organizer**), real-time capacity enforcement, unique registration IDs, QR-code ticketing, and organizer ticket check-in verification.

---

## Features

### Authentication & Profiles
- Email & password registration and login powered by `serverpod_auth_idp_server` (Argon2id password hashing) and JWT session management (`serverpod_auth_core`).
- Role-based access control (**Participant** and **Event Organizer**).
- Editable user profiles and multi-device sign-out.

### Event Management (Organizers)
- Create, edit, publish, unpublish (draft), cancel, and delete own events.
- Upload event banner images to Serverpod storage or attach image URLs.
- Configure category, venue/location, online/offline mode, meeting URL, start/end timestamps, registration deadline, and participant capacity.
- Organizer Dashboard with live metrics: total events, upcoming events, confirmed registrations, cancelled registrations, available seats, checked-in count, and recent registrations.
- Manage participants per event (search, filter by status, check in, cancel registration).

### Event Discovery, Registration & Ticketing (Participants)
- Home Dashboard showcasing newest and upcoming events plus registration/ticket summary.
- Explore Events with search by name/venue/location, category filters, online/offline filter, date presets & custom date range picker, and sorting (Soonest / Newest).
- Atomic event registration with database row locking (`SELECT ... FOR UPDATE`) to safely enforce capacity under concurrent requests.
- Duplicate registration prevention (database unique constraint on `(eventId, participantId)`), deadline blocking, and cancelled-event blocking.
- Unique Registration ID (`REG-...`) and unique Ticket ID (`TKT-...`) with HMAC-SHA256 signed QR payload (`EVREG:v1:...`).
- Organizer Ticket Verification screen supporting both live camera QR scanning (`mobile_scanner`) and manual Ticket ID / QR payload lookup with duplicate check-in prevention.

---

## Technology Stack

- **Frontend:** Flutter (Dart), Material 3, `google_fonts`, `qr_flutter`, `mobile_scanner`, `image_picker`, `intl`
- **Backend:** Serverpod 4.2.0 (Dart)
- **Database:** PostgreSQL 16 (via Docker Compose)
- **Cache/PubSub:** Redis 6.2.6 (via Docker Compose)
- **API Client:** Serverpod generated strongly-typed client (`event_registration_client`)

---

## Folder Structure

```text
event_registration/
├── pubspec.yaml                      # Dart workspace configuration
├── README.md
├── event_registration_server/        # Serverpod backend, .spy.yaml models, migrations, endpoints
│   ├── bin/main.dart
│   ├── config/                       # development.yaml, test.yaml, staging.yaml, production.yaml
│   ├── docker-compose.yaml           # PostgreSQL & Redis containers
│   ├── lib/
│   │   ├── server.dart
│   │   └── src/
│   │       ├── auth/                 # Auth setup, Email IDP, JWT refresh endpoints
│   │       ├── endpoints/            # AuthAppEndpoint, EventEndpoint, RegistrationEndpoint, OrganizerEndpoint
│   │       ├── helpers/              # Role guards, code generators, HMAC QR signing
│   │       └── models/               # .spy.yaml models (UserProfile, Event, EventRegistration, EventTicket, TicketCheckIn)
│   ├── migrations/
│   └── test/integration/             # Serverpod backend integration tests
├── event_registration_client/        # Auto-generated Serverpod client SDK
└── event_registration_flutter/       # Flutter application (14+ screens)
    ├── assets/config.json            # API server URL configuration
    ├── lib/
    │   ├── main.dart
    │   ├── client.dart
    │   ├── state/app_state.dart
    │   ├── theme/app_theme.dart
    │   ├── widgets/                  # Reusable cards, badges, event form
    │   └── screens/                  # Splash, Login, Register, Home, Explore, Details, Tickets, Organizer screens, Profile
    └── test/widget_test.dart
```

---

## Prerequisites

- **Dart SDK:** `>= 3.12.2` (verified on Dart `3.14.4`)
- **Flutter SDK:** `>= 3.44.4` (verified on Flutter `3.50.4`)
- **Serverpod CLI:** `4.2.0` (`dart pub global activate serverpod_cli`)
- **Docker Desktop** (for PostgreSQL and Redis)

---

## Installation & Setup

1. **Install workspace dependencies:**
   ```bash
   cd event_registration
   dart pub get
   ```

2. **Start PostgreSQL & Redis with Docker Compose:**
   ```bash
   cd event_registration_server
   docker compose up -d postgres redis
   ```
   *(Configured ports: PostgreSQL `8095`, Redis `8096`; API Server `8085`, Insights `8086`, Web Server `8087`.)*

3. **Generate Serverpod client & server code (if models/endpoints change):**
   ```bash
   cd event_registration_server
   serverpod generate
   ```

4. **Create / apply database migrations:**
   ```bash
   cd event_registration_server
   serverpod create-migration
   dart run bin/main.dart --apply-migrations --mode development --role monolith
   ```

---

## Running the Application

1. **Start the Serverpod Backend:**
   ```bash
   cd event_registration_server
   dart run bin/main.dart --apply-migrations --mode development --role monolith
   ```

2. **Launch the Flutter App:**
   - **Web (Chrome / Web Server):**
     ```bash
     cd event_registration_flutter
     flutter run -d chrome
     ```
   - **Mobile / Desktop:**
     ```bash
     cd event_registration_flutter
     flutter run
     ```
   *(If testing on a physical device or custom host, pass `--dart-define=SERVER_URL=http://<YOUR_IP>:8085` or update `event_registration_flutter/assets/config.json`.)*

---

## Testing & Verification

1. **Run Dart & Flutter static analysis:**
   ```bash
   cd event_registration_server
   dart analyze

   cd ../event_registration_client
   dart analyze

   cd ../event_registration_flutter
   flutter analyze
   ```

2. **Run Serverpod backend integration tests** (uses Serverpod's embedded test PostgreSQL):
   ```bash
   cd event_registration_server
   dart test
   ```

3. **Run Flutter widget tests:**
   ```bash
   cd event_registration_flutter
   flutter test
   ```
