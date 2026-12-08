# RushOut — Daylight Tactile Sliding Block Puzzle

> **Course:** Mobile Application Development (`CO3043`) — Ho Chi Minh City University of Technology (HCMUT)  
> **Instructor:** Minh Khuê PHAN TRAN  
> **Student / Author:** Dương Đăng Khoa — Student ID: `2352551`  
> **Application ID:** `com.rushout.game` (`rush_out` v`1.0.0+1`)  
> **Tech Stack:** Flutter `3.47.9` · Dart `3.13.7` · `flutter_bloc` (`Cubit`) · `sqflite` · `dio` · Supabase (PostgreSQL + RLS + GoTrue)

---

## 1. Overview & Key Features

**RushOut** is an ad-free, offline-first 6×6 *Rush Hour* sliding block puzzle featuring a warm **"Daylight Tactile"** 3D keycap UI, synchronized audio-haptic feedback, an on-device Breadth-First Search (`BfsSolver`) hint engine, and a cheat-proof UTC Daily Challenge.

| Feature Area | Spec ID | Description & Implementation Highlights |
| :--- | :---: | :--- |
| **3,379 Curated Campaign Levels** | `FR-01` | Pre-ordered at build time via `tool/parse_levels.dart` (`assets/levels/rush1000.txt` → `assets/levels/campaign_ordered.txt`) using `LevelOrderingPipeline` composite difficulty scoring and Jaccard similarity diversity, then parsed in `Isolate.run`. |
| **6×6 Tactile Physics & Collision** | `FR-02` | Axis-locked sliding (`BoardEngine`, `MovementBounds`), `100ms` cell snapping, `160ms` collision shake (`±3.0px`) with `horn_collide.mp3` and haptic light impact. |
| **Win Escape & 1–3 Star Rating** | `FR-03` | Target car `'A'` at `(row=2, col=4)` triggers a `520ms` escape animation, confetti `WinDialog`, and par-based stars (`<= optimal`: 3★, `<= optimal + 3`: 2★, `> optimal + 3`: 1★). |
| **Undo, Reset & Auto-Save** | `FR-04` | Full `moveHistory` stack with 1-step Undo, Reset, and automatic mid-level persistence in SQLite `in_progress_levels`. |
| **Offline BFS Hint Solver** | `FR-05` | `BfsSolver.findNextMove` runs in a background `Isolate.run` (`maxVisitedStates: 100000`) with `_hintRequestId` race-condition protection (2 free hints per level). |
| **Interactive Level #1 Tutorial** | `FR-06` | Solver-driven onboarding (`TutorialService` + `BfsSolver.solve`) locking non-target vehicles and highlighting target slots. |
| **Fair Skip Policy & Frontier Jump** | `FR-07` | Skip stuck levels after minimum effort moves (`min(5, max(2, optimalMoves))`, max `3` active skipped levels); `LevelSelectScreen` auto-scrolls to the frontier tile. |
| **UTC Daily Challenge** | `FR-08` | Synchronized to UTC `YYYY-MM-DD` (`daily_challenges`), cached offline in SQLite `daily_cache`, with automatic rollover and connectivity-restore reload. |
| **Anti-Cheat Global Leaderboard** | `FR-09` | Scores are submitted as full move sequences (`p_moves`) to `submit_daily_score` RPC for 100% server-side board replay verification; `LeaderboardScreen` supports `limit + 1` pagination and pinned `_MyRankCard`. |
| **Guest-First + Email OTP Cloud Sync** | `FR-10` | Zero-friction offline Guest Mode; optional 6-digit Email OTP linking (`FlutterSecureStorage`), 2-way `updated_at` cloud merge (`player_profiles`, `player_level_progress`), and instant `delete_my_account()` RPC. |
| **Audio, Haptics & Settings** | `FR-11` | Loopable BGM + 4-player SFX pool (`AudioService`), `HapticService`, `SettingsDialog`, `HowToPlayDialog`, and `PrivacyPolicyDialog`. |

---

## 2. Software Architecture Summary

RushOut enforces **Clean Architecture** across five layers under `lib/`, with dependencies pointing strictly inward toward the pure-Dart `domain` layer:

| Layer / Directory | Key Components | Responsibility |
| :--- | :--- | :--- |
| **`lib/app/`** | `AppDependencies`, `RushOutApp` | Composition root, manual constructor DI, desktop SQLite FFI initialization, root `MaterialApp`. |
| **`lib/core/`** | `AppConstants`, `LevelParser`, `NetworkInfoImpl`, `AudioService`, `HapticService`, `TutorialService`, `PlayerIdentityService`, `ErrorReportingService` | Shared constants, 36-char board parser, typed exceptions, connectivity stream, audio/haptics, secure PII-scrubbed error logging. |
| **`lib/domain/`** | `BoardEngine`, `BfsSolver`, `LevelOrderingPipeline`, Entities, Repository Interfaces, UseCases (`GetLevels`, `SaveProgress`, `GetLeaderboard`, `SubmitScore`) | Pure-Dart game rules, shortest-path BFS solver, difficulty pipeline, and business contracts (zero Flutter dependencies). |
| **`lib/data/`** | `LevelAssetDataSource`, `LocalDatabaseDataSource` (`rush_out.db` v6), `SupabaseRemoteDataSource`, Repository Impls | Bundled asset loading (`campaign_ordered.txt`), serialized SQLite queue (`_inProgressQueues`), encrypted JWT storage (`FlutterSecureTokenStore`), and Supabase REST/RPC client (`Dio`). |
| **`lib/presentation/`** | 5 Cubits (`GameCubit`, `LevelSelectCubit`, `DailyCubit`, `LeaderboardCubit`, `ProfileCubit`), 5 Screens, Tactile Widgets & Dialogs | Unidirectional BLoC/Cubit state management and the Daylight Tactile UI (`DaylightColors`, `TactileKeycap`, `ParkingBoardWidget`, `VehicleWidget`). |
| **`supabase/`** | `supabase/schema.sql` | PostgreSQL tables (`daily_puzzle_pool`, `daily_challenges`, `leaderboard_scores`, `player_profiles`, `player_level_progress`), RLS policies, `pg_cron` scheduler, and `SECURITY DEFINER` RPCs. |

---

## 3. Getting Started (Build & Run Instructions)

### Prerequisites
- **Flutter SDK:** `3.x` (tested on Flutter `3.47.9` / Dart `3.13.7`, constraint `sdk: '>=3.0.0 <4.0.0'`)
- **Tooling:** Android Studio / Android SDK (for Android APK) or Xcode (for iOS), plus a connected device or emulator.
- **Supabase Project *(Optional for Offline Campaign)*:** Campaign gameplay (all 3,379 levels), BFS Hints, and Tutorial run **100% offline** without Supabase credentials. Daily Challenge, Global Leaderboard, and Email OTP Cloud Sync require a configured Supabase project.

### Step 1: Install Dependencies
```bash
flutter pub get
```

### Step 2: Configure Environment Variables (`.env` via `--dart-define-from-file`)
`SupabaseRemoteDataSource` reads `SUPABASE_URL` and `SUPABASE_ANON_KEY` from compile-time `--dart-define-from-file=.env` / `--dart-define` values (`.env` is intentionally **not** bundled as a Flutter asset in `pubspec.yaml` to avoid leaking secrets in packaged archives).

1. Copy the template file:
   ```bash
   cp .env.example .env
   ```
2. Edit `.env` with your Supabase project credentials:
   ```env
   SUPABASE_URL=https://your-project-id.supabase.co
   SUPABASE_ANON_KEY=your-supabase-anon-public-key
   ```
   *(Do not commit `.env`—it is git-ignored to prevent secret exposure.)*

3. *(If setting up a fresh Supabase backend)* Execute `supabase/schema.sql` in the **Supabase SQL Editor** to create all tables, RLS policies, `submit_daily_score`, `delete_my_account`, and `schedule_daily_challenges`.

### Step 3: Run Static Analysis & Automated Tests
```bash
flutter analyze --fatal-infos
flutter test
```

### Step 4: Run the Application
- **Using `.env` *(Recommended — enables Daily Challenge, Leaderboard & Cloud Sync)*:**
  ```bash
  flutter run --dart-define-from-file=.env
  ```
- **Or injecting credentials explicitly via `--dart-define`:**
  ```bash
  flutter run --dart-define=SUPABASE_URL=https://your-project-id.supabase.co --dart-define=SUPABASE_ANON_KEY=your-supabase-anon-public-key
  ```
- **Offline Campaign only *(no Supabase config needed)*:**
  ```bash
  flutter run
  ```

### Step 5: Build a Signed Release APK (`android/key.properties`)
`android/app/build.gradle.kts` enforces release signing with ProGuard/R8 minification (`isMinifyEnabled = true`, `isShrinkResources = true`) and requires `android/key.properties`:

1. Copy the example signing config:
   ```bash
   cp android/key.properties.example android/key.properties
   ```
2. Generate a release keystore (if you do not already have `android/app/rushout-release.jks`):
   ```bash
   keytool -genkey -v -keystore android/app/rushout-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias rushout
   ```
3. Update `android/key.properties` with your keystore passwords:
   ```properties
   storePassword=YOUR_STORE_PASSWORD
   keyPassword=YOUR_KEY_PASSWORD
   keyAlias=rushout
   storeFile=rushout-release.jks
   ```
4. Build the release APK:
   ```bash
   flutter build apk --release --dart-define-from-file=.env
   ```
   *(Or pass `--dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...` directly.)*
   The compiled APK will be output to `build/app/outputs/flutter-apk/app-release.apk`.

---

## 4. Project Documentation

- **Assignment 01 Specification:** [`docs/ASSIGNMENT_01_SPECIFICATION.md`](docs/ASSIGNMENT_01_SPECIFICATION.md)
- **Assignment 02 Test Report & Change Log:** [`docs/TEST_REPORT_AND_CHANGELOG.md`](docs/TEST_REPORT_AND_CHANGELOG.md)
- **Supabase Database Schema & Anti-Cheat RPCs:** [`supabase/schema.sql`](supabase/schema.sql)

---

## 5. AI Tools Usage Declaration

> *In compliance with the **Additional Rules** of `evaluation_criteria.md`, all AI-assisted tooling used during this project is formally declared below:*

| AI Tool | Scope of Assistance | Verification & Ownership |
| :--- | :--- | :--- |
| **Antigravity** | Architecture analysis, boilerplate code generation, automated test scaffolding, and specification/QA documentation structuring and review. | All source code, architectural decisions, database schemas, and test/specification artifacts have been thoroughly verified, refined, and mastered by the student (**Dương Đăng Khoa — `2352551`**). |
