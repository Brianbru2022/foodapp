# Healthy Eating & Diabetes Food Tracker

Windows-first Flutter + FastAPI MVP for logging food, reviewing healthier swaps, and understanding how a choice may support both general healthy eating and steadier diabetes-friendly patterns.

## Overview

This project is a UK-first food tracker built around three principles:

- Gemini helps interpret and disambiguate foods
- the app keeps numeric scoring deterministic and explainable
- every food requires user confirmation before it is saved

The current codebase includes a real end-to-end manual-entry flow with:

- Flutter desktop app for Windows
- FastAPI backend
- Drift/SQLite local persistence
- deterministic Healthy Eating and Diabetes Control scoring
- daily summary cards and category ratings
- hybrid food resolution with internal UK profiles, Gemini-grounded branded resolution, and OpenFoodFacts support

## Current MVP scope

- Manual text food entry
- Food confirmation flow with candidate selection and portion confirmation
- Branded vs generic resolution metadata in the UI
- Daily log and daily summary views
- Local-only storage
- Windows desktop target polished first

Not yet in scope:

- image food logging
- barcode scanning
- user accounts
- cloud sync

## Tech stack

### Frontend

- Flutter
- Riverpod
- GoRouter
- Drift
- dio

### Backend

- FastAPI
- Pydantic v2
- Gemini API
- OpenFoodFacts

## Repository layout

```text
healthy_food_tracker/
|-- apps/
|   |-- backend_fastapi/
|   `-- frontend_flutter/
|-- docs/
|-- packages/
|-- scripts/
|-- .env.example
`-- README.md
```

## Quick start

### 1. Configure the backend environment

Copy the example environment file and add your Gemini key:

```powershell
cd apps/backend_fastapi
Copy-Item ..\..\ .env.example .env
```

Example `.env`:

```env
GEMINI_API_KEY=your_key_here
BACKEND_HOST=127.0.0.1
BACKEND_PORT=8000
GEMINI_MODEL=gemini-2.5-flash
```

If no Gemini key is set, the backend falls back to local heuristics for development.

### 2. Run the backend

```powershell
cd apps/backend_fastapi
python -m pip install -e .
python -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload
```

Health check:

```powershell
Invoke-RestMethod http://127.0.0.1:8000/health
```

### 3. Run the Flutter app

```powershell
cd apps/frontend_flutter
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d windows
```

If you want a different backend URL:

```powershell
flutter run -d windows --dart-define=BACKEND_BASE_URL=http://127.0.0.1:8000
```

## Manual test flow

1. Open the app and select `Add food`
2. Try a query such as `beans on toast`, `large latte`, or `Co-op Tuna Crunch Sub Roll`
3. Confirm the closest candidate and portion
4. Save the food
5. Review the scores and explanation
6. Open `Daily log` and `Daily summary`

## Verification

### Backend

```powershell
cd apps/backend_fastapi
pytest -q
```

### Frontend

```powershell
cd apps/frontend_flutter
flutter analyze
flutter test
flutter build windows --debug
```

## Product notes

- UK English is used throughout prompts, aliases, UI copy, and summary text
- Gemini is used for interpretation, retrieval, and structured scoring assessment
- final numeric scores are still produced by deterministic backend rules
- branded product matching preserves source metadata where available
- saved entries remain local in this milestone

## GitHub workflow

This repository includes CI in `.github/workflows/ci.yml` to run:

- backend tests with `pytest`
- Flutter static analysis
- Flutter widget and unit tests

## Security

- Do not commit real `.env` files
- Keep API keys backend-only
- Use `.env.example` as the shareable template
