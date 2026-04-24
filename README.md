# Healthy Eating & Diabetes Food Tracker — Milestone 1

Windows-first Flutter + FastAPI MVP for manual food entry with UK-first food matching, deterministic scoring, local Drift persistence, and daily summaries.

## What Milestone 1 includes
- Manual text food entry only
- FastAPI backend with `POST /analyze/text-food`, `POST /score/food`, `POST /daily-summary`, and `GET /health`
- Gemini for food interpretation and disambiguation only
- Internal UK food profiles only for nutrition resolution in this milestone
- Deterministic Healthy Eating and Diabetes Control scoring
- Flutter Windows desktop UI with add, confirm, daily log, and daily summary flows
- Local SQLite/Drift storage for saved entries and computed summaries

## Project layout
- [apps/frontend_flutter](./apps/frontend_flutter)
- [apps/backend_fastapi](./apps/backend_fastapi)

## Prerequisites
- Flutter stable with Windows desktop enabled
- Python 3.13+
- A Gemini API key for live interpretation

## Environment setup
1. Copy `.env.example` to `.env` inside `apps/backend_fastapi`.
2. Add your `GEMINI_API_KEY`.
3. Optional: change `GEMINI_MODEL`, `BACKEND_HOST`, or `BACKEND_PORT`.

Example `.env`:

```env
GEMINI_API_KEY=your_key_here
BACKEND_HOST=127.0.0.1
BACKEND_PORT=8000
GEMINI_MODEL=gemini-2.5-flash
```

If no Gemini key is set, the backend falls back to a local heuristic interpreter so the vertical slice still runs for development.

## Backend setup
```powershell
cd apps/backend_fastapi
python -m pip install -e .
python -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload
```

Health check:

```powershell
Invoke-RestMethod http://127.0.0.1:8000/health
```

## Frontend setup
```powershell
cd apps/frontend_flutter
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d windows
```

If you need a different backend URL:

```powershell
flutter run -d windows --dart-define=BACKEND_BASE_URL=http://127.0.0.1:8000
```

## Sample manual test flow
1. Open the app and choose `Add food`.
2. Type `2 slices of white toast with butter` or `large latte`.
3. Confirm the closest food and portion on the confirm screen.
4. Save the entry.
5. Open `Daily log` to see the saved item and scores.
6. Open `Daily summary` to see averages and the 7 category ratings.

## Verification
Backend:

```powershell
cd apps/backend_fastapi
pytest
```

Frontend:

```powershell
cd apps/frontend_flutter
flutter analyze
flutter test
flutter build windows --debug
```

## Notes
- UK English is used throughout the backend prompts, seeded aliases, UI copy, and daily rating text.
- Numeric scoring is fully deterministic and does not depend on Gemini.
- Every analyzed food still requires user confirmation before save, even when the confidence is high.
