# RushOut — Codebase Ground Truth (`CODEBASE_FACTS.md`)

Tài liệu này trích xuất toàn bộ sự thật kỹ thuật trực tiếp từ mã nguồn của dự án `rush_out` (thời điểm kiểm toán: Flutter `3.47.9` / Dart `3.13.7`). Mọi thông tin đều được dẫn chiếu chính xác tới file, class, và hàm thực tế trong repository.

---

## 1. Tổng quan ứng dụng & Tech Stack

### Thông tin định danh & Môi trường
- **Tên ứng dụng**: `RushOut`
  - `pubspec.yaml`: `name: rush_out`, `version: 1.0.0+1`
  - `lib/app/rush_out_app.dart` (`RushOutApp`): `MaterialApp(title: 'RushOut')`
  - `android/app/src/main/AndroidManifest.xml`: `android:label="RushOut"`
  - `ios/Runner/Info.plist`: `CFBundleDisplayName` = `RushOut`, `CFBundleName` = `rush_out`
- **Package / Application / Bundle ID**: `com.rushout.game`
  - `android/app/build.gradle.kts`: `namespace = "com.rushout.game"`, `applicationId = "com.rushout.game"`
  - `ios/Runner.xcodeproj/project.pbxproj`: `PRODUCT_BUNDLE_IDENTIFIER = com.rushout.game` (target test: `com.rushout.game.RunnerTests`)
- **Phiên bản Flutter & Dart**:
  - `flutter --version`: Flutter `3.47.9` (channel `stable`, revision `c197ca5199`), Dart `3.13.7`
  - `pubspec.yaml`: `sdk: '>=3.0.0 <4.0.0'`

### Danh sách Dependencies (`pubspec.yaml`)

| Thư viện | Phiên bản (`pubspec.yaml`) | Vai trò thực tế trong mã nguồn |
|---|---|---|
| `flutter` | SDK | Framework UI chính |
| `flutter_bloc` | `^8.1.6` | Quản lý state theo mô hình Cubit (`GameCubit`, `LevelSelectCubit`, `DailyCubit`, `LeaderboardCubit`, `ProfileCubit`) |
| `equatable` | `^2.0.5` | So sánh value equality cho Entities (`Level`, `Vehicle`, `Move`, `BoardState`, `DailyChallenge`, `LeaderboardEntry`) và Cubit States |
| `sqflite` | `^2.3.3+1` | Lưu trữ cơ sở dữ liệu SQLite cục bộ trên mobile (`LocalDatabaseDataSource`) |
| `sqflite_common_ffi` | `^2.3.3` | Hỗ trợ SQLite trên desktop (`AppDependencies._ensureDesktopDatabaseFactory()` cho Windows/Linux/macOS) và unit test trên disk |
| `path` | `^1.9.0` | Ghép đường dẫn file database SQLite (`p.join(dbPath, _dbFileName)` trong `LocalDatabaseDataSource`) |
| `dio` | `^5.7.0` | HTTP client gọi Supabase Auth/REST/RPC (`SupabaseRemoteDataSource`) và gửi error report từ xa (`ErrorReportingService`) |
| `flutter_dotenv` | `^5.1.0` | Nạp biến môi trường từ file `.env` khi chưa có `--dart-define` (`main.dart` -> `_loadEnv()`, `SupabaseRemoteDataSource`) |
| `audioplayers` | `^6.1.0` | Phát nhạc nền lặp (`bgm_loop.mp3`) và pool 4 player phát hiệu ứng âm thanh (`AudioService`) |
| `shared_preferences` | `^2.3.2` | Lưu cấu hình cục bộ: trạng thái tắt tiếng, hoàn thành tutorial, nickname, cờ bật cloud sync và mốc thời gian sync (`AudioService`, `TutorialService`, `PlayerIdentityService`) |
| `flutter_secure_storage` | `^11.2.0` | Lưu trữ mã hóa phiên đăng nhập Supabase (`SupabaseSession` JSON) qua `FlutterSecureTokenStore` trong `SupabaseRemoteDataSource` |
| `connectivity_plus` | `^6.0.5` | Kiểm tra kết nối mạng (`NetworkInfoImpl`) và lắng nghe thay đổi mạng để tự động tải lại Daily Challenge (`DailyScreen` -> `DailyCubit`) |

**Dev Dependencies (`pubspec.yaml`)**:
- `flutter_test` (SDK): Unit test và Widget test.
- `flutter_lints` (`^4.0.0`): Bộ quy tắc lint tĩnh cho Dart/Flutter.

**Assets (`pubspec.yaml`)**:
- Levels: `assets/levels/campaign_ordered.txt`, `assets/levels/rush1000.txt`
- Images: `assets/images/vehicles/` (`target_car.png`, `car_2_police.png`, `car_2_taxi.png`, `car_2_ambulance.png`, `car_2_sedan.png`, `truck_3_firetruck.png`, `truck_3_limo.png`)
- Audio: `assets/audio/bgm_loop.mp3` và `assets/audio/sfx/` (`car_select.mp3`, `slide.mp3`, `horn_collide.mp3`, `undo_whoosh.mp3`, `hint_ping.mp3`, `win.mp3`, `star_pop.mp3`)

---

## 2. Danh sách tính năng thực tế (Feature Inventory)

### Các màn hình (`lib/presentation/screens/`)
1. **`HomeScreen`** (`home_screen.dart`):
   - Thanh trên cùng: Pill hồ sơ người chơi (`ProfileCubit` -> mở `ProfileDialog`), nút **How to Play** (`HowToPlayDialog.show`), nút **Settings** (`SettingsDialog.show`).
   - Trung tâm: Logo xe hơi, tiêu đề `RUSHOUT`, mô tả `6×6 PARKING JAM SLIDING PUZZLE`.
   - 3 nút điều hướng chính: `PLAY CAMPAIGN` (mở `LevelSelectScreen`, tự động bật tutorial nếu `TutorialService.hasCompletedTutorial()` là `false`), `DAILY CHALLENGE` (mở `DailyScreen`), `LEADERBOARD` (mở `LeaderboardScreen`).
   - Tự động gọi `widget.audioService.startBgm()` và pre-warm `widget.getLevelsUseCase()` trong `initState`.
2. **`LevelSelectScreen`** (`level_select_screen.dart`):
   - AppBar hiển thị tiêu đề `Select Level` và tổng sao đạt được (`totalEarnedStars / maxPossibleStars`).
   - Thẻ `_ContinueHeroCard` hiển thị `Level #frontierNumber` và nút `PLAY` để nhảy tới màn frontier (tự động cuộn tới `frontierIndex` khi mở màn hình).
   - Lưới 5 cột (`SliverGrid` với `_crossAxisCount = 5`) hiển thị danh sách campaign levels tuần tự từ `#1` trở đi với 3 trạng thái ô: khóa (`Icons.lock_rounded`), đã mở chưa qua (nút play), đã qua/skip (hiển thị 0–3 sao).
3. **`GameScreen`** (`game_screen.dart`):
   - AppBar: nút Back, tiêu đề `Level #<id>`, nút Skip Level (khi `state.canShowSkipButton`), nút How to Play (có tùy chọn Replay Tutorial), nút Mute/Unmute (`_gameCubit.toggleMute()`).
   - Banner hướng dẫn khi ở `isTutorialMode` (`Step X/Y` + chi tiết bước + nút `Skip`) hoặc banner gợi ý khi có `activeHint`.
   - Bàn cờ trung tâm: `ParkingBoardWidget`.
   - Thanh điều khiển dưới cùng: `GameControls` (Undo, Reset, Hint).
   - Chứa 2 dialog nội tuyến: Tutorial Welcome Dialog (`_showTutorialWelcomeDialog`) và Skip Level Confirmation Dialog (`_confirmAndSkipLevel`).
4. **`DailyScreen`** (`daily_screen.dart`):
   - Quan sát vòng đời app (`WidgetsBindingObserver`) để gọi `_dailyCubit.refreshIfNeeded()` khi app resume và lắng nghe `Connectivity().onConnectivityChanged`.
   - AppBar hiển thị `Daily Challenge`, ngày UTC (`${state.dateKey} (UTC)`), nút Leaderboard và How to Play.
   - Hiển thị 4 trạng thái (`loading`, `empty`, `error`, `content`). Nếu đã hoàn thành trong phiên trước (`isReviewMode`) hoặc đồng bộ từ server mà không có snapshot bàn thắng cục bộ, hiển thị `_buildCompletedNotificationCard` và chặn chơi lại. Nếu vừa thắng trong phiên hiện tại, mở `DailyWinDialog`.
   - Thanh điều khiển `GameControls` tắt nút Hint (`showHint: false`).
5. **`LeaderboardScreen`** (`leaderboard_screen.dart`):
   - Thanh chuyển ngày UTC (`_UtcDateSwitcherBar` với nút Previous/Next day, chặn vượt quá ngày UTC hiện tại qua `state.canGoNextDay`).
   - Thẻ `_MyRankCard` ghim thứ hạng của người chơi hiện tại (kể cả khi nằm ngoài Top 20).
   - Danh sách xếp hạng (`_LeaderboardRowCard`, highlight Top 3 và gắn badge `YOU` cho user hiện tại), hỗ trợ kéo để làm mới (`RefreshIndicator`) và phân trang (`_PaginationFooter` với nút `Load More`).

### Các Dialog (`lib/presentation/widgets/dialogs/` & `lib/presentation/widgets/`)
- **`ProfileDialog`** (`dialogs/profile_dialog.dart`): Quản lý tài khoản Guest / Cloud Account. Cho phép sửa tên (`UsernamePromptDialog`), liên kết Email qua OTP 6 chữ số (`OtpFlowStep.enterEmail` -> `enterCode`), bật/tắt `Auto Cloud Backup`, đồng bộ thủ công (`Sync Now`), đăng xuất (`Sign Out Cloud Account`), và xóa tài khoản vĩnh viễn trên server (`Delete Cloud Account` với hộp thoại xác nhận).
- **`UsernamePromptDialog`** (`dialogs/username_prompt_dialog.dart`): Nhập/sửa nickname (2–24 ký tự), có tùy chọn `Play as Guest` khi `allowGuestSkip = true`.
- **`SettingsDialog`** (`dialogs/settings_dialog.dart`): Bật/tắt `Sound & Music`, `Replay Tutorial`, `Privacy Policy & Terms`.
- **`PrivacyPolicyDialog`** (`dialogs/privacy_policy_dialog.dart`): Hiển thị chính sách lưu trữ Offline Guest, Daily Challenge & Leaderboard, Optional Email OTP & Cloud Sync, và Fair Play.
- **`WinDialog`** (`win_dialog.dart`): Hiện khi thắng Campaign level hoặc hoàn thành Tutorial; hiển thị confetti (`_ConfettiPainter`), 1–3 sao co giãn, `Your Moves` vs `Optimal`, và 3 nút: Grid (`onBackToLevels`), `Replay`, `Next`.
- **`DailyWinDialog`** (`daily_win_dialog.dart`): Hiện khi thắng Daily Challenge; hiển thị số nước đi hiện tại, best score trong ngày, form nhập nickname gửi điểm lên Leaderboard (`DailyCubit.submitPlayerScore`), và nút mở `LeaderboardScreen`.
- **`HowToPlayDialog`** (`how_to_play_dialog.dart`): Giải thích luật thoát xe hồng, trục di chuyển `↔`/`↕`, cách tính 1–3 sao, Hint/Undo, và nút `Tutorial` (nếu truyền `onReplayTutorial`).

### Cơ chế Gameplay thực tế
- **Campaign Levels**: Hằng số `AppConstants.totalCampaignLevels = 3379`, đọc từ `assets/levels/campaign_ordered.txt` (dự phòng `rush1000.txt` nếu số dòng < 3379). Mở khóa tuyến tính: Level #1 mở sẵn; thắng hoặc skip Level #N mở khóa Level #N+1 (`LevelRepositoryImpl.getLevels`). Giới hạn tối đa `maxActiveSkippedLevels = 3` màn đang skip chưa qua; chỉ được skip sau khi đi tối thiểu `min(5, max(2, level.optimalMoves))` bước (`GameState.requiredMovesToSkip`). Tự động lưu và khôi phục trạng thái bàn cờ đang chơi dở (`in_progress_levels`).
- **Daily Challenge**: Lấy đề theo ngày UTC (`YYYY-MM-DD`). Cache cục bộ vào SQLite (`daily_cache`). Nếu đã thắng thì chặn reset/replay (`DailyCubit.reset()` return nếu `state.isWon`). Gửi điểm lên server bằng chuỗi nước đi (`p_moves`) để server replay xác thực chống gian lận.
- **BFS Hint Solver**: Mỗi màn campaign mặc định có `defaultHintsPerLevel = 2` (`GameState`). Khi bấm Hint, `GameCubit.requestHint()` chạy `BfsSolver.findNextMove` trong `Isolate.run` với `maxVisitedStates: 100000` và kiểm tra `_hintRequestId` + `boardState == snapshot` để loại bỏ kết quả cũ nếu người chơi vừa di chuyển/undo/reset.
- **Undo / Reset**: Lưu danh sách `List<Move> moveHistory` trong `BoardState`. `undo()` hoàn tác 1 bước cuối và giảm `moveCount` đi 1; `reset()` đưa bàn cờ về `initialBoardString` với `moveCount = 0`.
- **Star Calculation**: 3 sao nếu `userMoves <= optimalMoves`; 2 sao nếu `userMoves <= optimalMoves + 3`; 1 sao nếu `userMoves > optimalMoves + 3` (`BoardEngine.calculateStars`).
- **Audio & Haptics**: `AudioService` dùng 1 `AudioPlayer` cho BGM (`volume: 0.35`, `ReleaseMode.loop`, tự pause/resume theo `AppLifecycleState`) và 4 `AudioPlayer` trong `_sfxPool` (`volume: 0.85`, `AudioContextConfigFocus.mixWithOthers`). `HapticService` cung cấp `lightImpact()` (gọi khi va chạm trong `playHornCollide()`) và `mediumImpact()`; `VehicleWidget` gọi `HapticFeedback.selectionClick()` khi chạm vào xe bị khóa trong Tutorial.
- **Tutorial**: Chạy tự động ở Level #1 nếu chưa hoàn thành (`TutorialService`). Dùng `BfsSolver.solve` trong `Isolate.run` để sinh chuỗi `tutorialSteps`, khóa tất cả xe khác (`unlockedVehicleIds`), giới hạn vùng kéo đúng hướng đích (`dragBoundsForTutorialVehicle`), hiển thị ô sáng đích (`tutorialTargetSlot`) và mũi tên chỉ dẫn.
- **Player Identity / Profile & Leaderboard**: Hỗ trợ chơi Guest offline hoàn toàn, hoặc liên kết Email OTP (Supabase Auth) để đồng bộ 2 chiều `player_profiles` và `player_level_progress` theo `auth.uid()`. Gửi điểm Daily sử dụng session recoverable hiện có hoặc tự động tạo Anonymous Session (`/auth/v1/signup`).

---

## 3. Kiến trúc phần mềm (Architecture)

Dự án tuân thủ **Clean Architecture** phân tách thành 5 thư mục dưới `lib/`:
1. **`lib/app/`**: Composition Root (`AppDependencies` trong `app_dependencies.dart`) và Root Widget (`RushOutApp` trong `rush_out_app.dart`).
2. **`lib/core/`**: Hằng số (`AppConstants`), Exceptions (`exceptions.dart`), kiểm tra mạng (`NetworkInfo` / `NetworkInfoImpl`), dịch vụ nền (`AudioService`, `HapticService`, `TutorialService`, `PlayerIdentityService`, `ErrorReportingService`), và bộ phân tích level (`LevelParser`).
3. **`lib/domain/`**:
   - `entities/`: `BoardState`, `Level`, `Difficulty`, `InProgressLevelState`, `Vehicle`, `Move`, `LeaderboardEntry`, `DailyChallenge`.
   - `engine/`: `BoardEngine`, `MovementBounds`, `LevelOrderingPipeline`, `LevelDifficultyMetrics`.
   - `solver/`: `BfsSolver`.
   - `repositories/` (Interfaces): `LevelRepository`, `DailyChallengeRepository`, `VerifiedDailyChallengeRepository`, `LeaderboardRepository`.
   - `usecases/`: `GetLevels`, `SaveProgress`, `GetLeaderboard`, `SubmitScore`.
4. **`lib/data/`**:
   - `datasources/`: `LevelAssetDataSource`, `LocalDatabaseDataSource`, `SupabaseRemoteDataSource`.
   - `models/`: `LevelModel`, `DailyChallengeModel`, `ScoreModel`.
   - `repositories/`: `LevelRepositoryImpl`, `DailyChallengeRepositoryImpl`, `LeaderboardRepositoryImpl`.
5. **`lib/presentation/`**: `bloc/` (Cubits & States), `screens/`, `theme/` (`daylight_theme.dart`), `widgets/` và `widgets/dialogs/`.

### Dependency Injection (`AppDependencies`)
`AppDependencies.init()` (`lib/app/app_dependencies.dart`) khởi tạo tuần tự toàn bộ đồ thị phụ thuộc:
1. `_ensureDesktopDatabaseFactory()` (khởi tạo `sqfliteFfiInit()` trên Windows/Linux/macOS).
2. `AudioService.init()`.
3. Khởi tạo `TutorialService`, `NetworkInfoImpl(Connectivity())`, `LevelAssetDataSource`, `LocalDatabaseDataSource`, `SupabaseRemoteDataSource`.
4. Khởi tạo `PlayerIdentityService` và gọi `await init()`; nếu `isCloudSyncEnabled` thì chạy `syncWithCloud()` không chặn (timeout 2s).
5. Khởi tạo `ProfileCubit`, `LevelRepositoryImpl` (gắn callback `onProgressChanged` để sync cloud nếu đã bật), `DailyChallengeRepositoryImpl`, `LeaderboardRepositoryImpl`, và các UseCase (`GetLevels`, `SaveProgress`, `SubmitScore`, `GetLeaderboard`).
6. Nếu khởi tạo lỗi ở bước sau, tự động gọi `resolvedAudioService.dispose()` trước khi `rethrow`.

### Danh sách toàn bộ Cubit / State (`lib/presentation/bloc/`)

| Cubit | State | Thuộc tính chính của State | Chức năng chính |
|---|---|---|---|
| `GameCubit` | `GameState` | `level`, `campaignLevels`, `initialBoardString`, `boardState`, `activeHint`, `isComputingHint`, `remainingHints`, `isWon`, `earnedStars`, `isMuted`, `isTutorialMode`, `isLoadingTutorial`, `tutorialSteps`, `tutorialStepIndex`, `tutorialReturnLevel`, `saveErrorMessage` | Điều phối gameplay màn Campaign & Tutorial, kéo/thả xe, undo/reset, hint qua Isolate, skip level, lưu tiến độ và in-progress state |
| `LevelSelectCubit` | `LevelSelectState` | `isLoading`, `levels`, `hasCompletedTutorial`, `errorMessage` | Tải danh sách campaign levels, tính `totalEarnedStars`, `frontierIndex`, kiểm tra `shouldRunTutorialForLevel` |
| `DailyCubit` | `DailyState` | `status` (`DailyViewStatus`), `dateKey`, `challenge`, `boardState`, `isWon`, `isReviewMode`, `hasSolvedBoardSnapshot`, `earnedStars`, `bestMoves`, `bestStars`, `isSubmittingScore`, `scoreSubmitted`, `submittedMoves`, `submittedPlayerName`, `errorMessage`, `submitErrorMessage` | Tải Daily Challenge theo ngày UTC, tự động reload khi qua 00:00:01 UTC hoặc có mạng lại, xử lý kéo/thả tuần tự qua `_dragQueue`, gửi điểm xác thực |
| `LeaderboardCubit` | `LeaderboardState` | `status` (`LeaderboardViewStatus`), `challengeDate`, `entries`, `myRank`, `currentUserId`, `hasMore`, `isLoadingMore`, `loadMoreErrorMessage`, `errorMessage` | Tải bảng xếp hạng theo trang, chuyển ngày UTC (`previousDay`/`nextDay`), tải thêm (`loadMore`), chống race condition bằng `_requestId` |
| `ProfileCubit` | `ProfileState` | `accountMode`, `username`, `email`, `cloudSyncEnabled`, `isCloudSynced`, `lastSyncedAt`, `status` (`ProfileActionStatus`), `otpStep` (`OtpFlowStep`), `pendingEmail`, `statusMessage`, `validationError` | Lắng nghe `PlayerIdentityService.snapshotNotifier`, đổi tên, luồng Email OTP, bật/tắt & kích hoạt Cloud Sync, Sign Out, Delete Cloud Account |

---

## 4. Thuật toán & Logic cốt lõi (Domain Engine)

### Quy tắc bàn cờ 6×6 (`AppConstants`)
- Kích thước lưới: `gridSize = 6`, độ dài chuỗi bàn cờ: `boardStringLength = 36`.
- Hàng thoát hiểm: `exitRow = 2` (hàng thứ 3 theo chỉ số 0-based).
- Xe mục tiêu: `targetVehicleId = 'A'`, phải nằm ngang (`isHorizontal == true`), dài 2 ô (`length == 2`), ở `row == 2`.
- Điều kiện thắng (`BoardState.isWon`): xe `'A'` chạm vị trí `row == 2`, `col == 4` (`targetWinCol = 4`). Khi thắng, UI cho xe chạy ra `targetEscapeCol = 6`.
- Ký tự ô trống: `'o'` (hoặc `'.'` khi parse); ký tự tường cố định `'x'`/`'X'` bị từ chối.

### Mã hóa chuỗi Level 36 ký tự & Sắp xếp (`LevelParser` & `LevelOrderingPipeline`)
- **Định dạng 36 ký tự (`LevelParser.parseBoardString`)**: Duyệt row-major (`row = i ~/ 6`, `col = i % 6`). Ký tự `A`–`Z` đại diện cho từng xe; mỗi xe phải có độ dài `2` hoặc `3`, các ô phải thẳng hàng (cùng hàng hoặc cùng cột) và liên tiếp nhau.
- **Định dạng file thô `rush1000.txt` (`LevelParser.parseLine`)**: `<optimal_moves> <36_char_board> [cluster_size]`. Lọc bỏ mọi dòng chứa `'x'`/`'X'`, `optimalMoves <= 0`, hoặc độ dài chuỗi khác 36.
- **Định dạng file đã sắp xếp `campaign_ordered.txt` (`LevelParser.parsePreOrderedCampaignLevels`)**: `<id> <difficulty> <optimal_moves> <36_char_board> <cluster_size>`. Đọc một lượt tuyến tính trong `Isolate.run` (`LevelAssetDataSource`); nếu số dòng hợp lệ nhỏ hơn `3379` thì fallback về `parseCampaignLevels()`.
- **Phân loại độ khó (`Difficulty.fromOptimalMoves`)**:
  - `easy`: `5..10` nước
  - `medium`: `11..18` nước
  - `hard`: `19..25` nước
- **Pipeline sắp xếp (`LevelOrderingPipeline.orderLevels`)**:
  - Tính `difficultyScore = (optimalMoves * 10.0) + (occupiedCells * 0.8) + (initialBlockers * 1.5) + (ln(clusterSize + 1) * 2.5)`.
  - Index `0` (Tutorial): mức Easy dễ nhất theo `_compareRawEasiest`.
  - `#1–#3`: 3 màn Easy khác `optimalMoves`. Các màn Easy dư sau `#3` bị loại bỏ.
  - `#4–#7`: 4 màn Medium khác `optimalMoves`.
  - `#8–#10`: 3 màn Hard khác `optimalMoves`.
  - `#11+`: Chỉ gồm Medium & Hard theo sóng răng cưa 10 màn (`microWaveSize = 10`, gồm 9 Medium + 1 Hard Boss Spike rồi đến các Micro-Wave đuôi), kiểm tra độ tương đồng Jaccard (`_BoardMask.jaccardSimilarity < 0.60` trong cửa sổ `_diversityWindow = 55`) và giới hạn tối đa `maxConsecutiveSameOptimalMoves = 3` màn liên tiếp cùng `optimalMoves`.

### Cơ chế di chuyển & Va chạm (`BoardEngine`)
- `buildOccupancyGrid(vehicles, excludeVehicleId)`: Tạo mảng 6×6 đánh dấu ID xe chiếm từng ô.
- `getMovementBounds(state, vehicleId)`: Trượt mở rộng về hai phía dọc theo trục của xe (`isHorizontal` -> `minCol..maxCol`; dọc -> `minRow..maxRow`) cho đến khi chạm biên `0..5` hoặc gặp ô khác `null`. Đảm bảo xe không nhảy qua vật cản và bị khóa trục.
- `canMoveTo` & `isValidMove`: Kiểm tra khóa trục và `bounds.contains(toRow, toCol)`.
- `snapVehicle(state, vehicleId, draggedRow, draggedCol)`: Kẹp tọa độ kéo vào `MovementBounds`, làm tròn (`.round()`) sang ô nguyên gần nhất; nếu vị trí mới khác vị trí cũ thì tạo `Move` và gọi `applyMove` (tăng `moveCount` thêm 1 và nối vào `moveHistory`). Di chuyển 1 hay nhiều ô trong 1 lần kéo chỉ tính là 1 nước đi.
- `undo(state)` & `reset(state)`: `undo` lấy phần tử cuối `moveHistory`, trả xe về `(fromRow, fromCol)`, giảm `moveCount` đi 1; `reset` parse lại `initialBoardString` hoặc lặp `undo`.

### Công thức tính sao (`BoardEngine.calculateStars`)
- `userMoves <= optimalMoves` → **3 sao**
- `userMoves <= optimalMoves + 3` → **2 sao**
- `userMoves > optimalMoves + 3` → **1 sao**

### Thuật toán tìm đường ngắn nhất (`BfsSolver`)
- `BfsSolver.solve(BoardState initialState, {int maxVisitedStates = 150000})`:
  - Sử dụng BFS với `Queue<BoardState>` và `Set<String> visited` (key là chuỗi 36 ký tự từ `BoardState.toBoardString()`).
  - Sinh tất cả nước đi hợp lệ bằng `BoardEngine.generateAllValidMoves(current)`.
  - Trả về `[]` nếu đã thắng, `List<Move>` ngắn nhất nếu tìm thấy `nextState.isWon`, hoặc `null` nếu không có lời giải hoặc `visited.length > maxVisitedStates`.
  - `BfsSolver.findNextMove` trả về `path.first`. (Trong `GameCubit.requestHint()`, tham số truyền vào là `maxVisitedStates: 100000`).

---

## 5. Thiết kế Dữ liệu & Lưu trữ (Data & Storage)

### Lưu trữ cục bộ SQLite (`LocalDatabaseDataSource`)
- Tên file DB: `rush_out.db`, phiên bản schema: `_dbVersion = 5`.
- **Bảng `level_progress`**:
  - `level_id` (`INTEGER PRIMARY KEY`), `difficulty` (`TEXT`), `best_moves` (`INTEGER`), `stars` (`INTEGER`), `is_unlocked` (`INTEGER`), `is_skipped` (`INTEGER NOT NULL DEFAULT 0`), `updated_at` (`TEXT`).
- **Bảng `daily_cache`**:
  - `date_key` (`TEXT PRIMARY KEY`), `board_string` (`TEXT NOT NULL`), `optimal_moves` (`INTEGER NOT NULL`), `is_completed` (`INTEGER NOT NULL DEFAULT 0`), `user_moves` (`INTEGER`), `solved_board_string` (`TEXT`), `best_move_history` (`TEXT` - JSON array của `Move`), `score_submitted` (`INTEGER NOT NULL DEFAULT 0`), `submitted_moves` (`INTEGER`), `submitted_player_name` (`TEXT`).
- **Bảng `app_wallet`**:
  - `wallet_key` (`TEXT PRIMARY KEY`), `int_value` (`INTEGER NOT NULL`). (Định nghĩa `hintBalanceKey = 'remaining_hints'`; các thao tác `adjustWalletValue` được tuần tự hóa qua `_walletQueue`).
- **Bảng `in_progress_levels`**:
  - `level_id` (`INTEGER PRIMARY KEY`), `board_string` (`TEXT NOT NULL`), `move_count` (`INTEGER NOT NULL`), `move_history` (`TEXT NOT NULL`), `updated_at` (`TEXT`). (Các thao tác đọc/ghi/xóa được tuần tự hóa theo từng `levelId` qua `_inProgressQueues`).

### `SharedPreferences` & `FlutterSecureStorage`
- **`SharedPreferences` keys**:
  - `rush_out_is_muted` (`bool`): Trạng thái tắt tiếng (`AudioService`).
  - `rush_out_has_completed_tutorial` (`bool`): Đã hoàn thành/bỏ qua tutorial (`TutorialService`).
  - `rush_out_player_username` (`String`): Tên hiển thị của người chơi (`PlayerIdentityService`).
  - `rush_out_username_updated_at` (`String` ISO-8601 UTC): Thời điểm cập nhật tên (`PlayerIdentityService`).
  - `rush_out_last_synced_at` (`String` ISO-8601 UTC): Mốc thời gian đồng bộ cloud gần nhất (`PlayerIdentityService`).
  - `rush_out_cloud_sync_enabled` (`bool`): Cờ bật/tắt tự động đồng bộ cloud (`PlayerIdentityService`).
- **`FlutterSecureStorage` key**:
  - `rush_out_sb_session_v2` (`String` JSON của `SupabaseSession` gồm `access_token`, `refresh_token`, `user_id`, `expires_at`, `email`, `is_anonymous`).

### Schema PostgreSQL trên Supabase (`supabase/schema.sql`)
- **Các bảng (`Tables`)**:
  1. `public.daily_puzzle_pool`: `id` (`BIGSERIAL PK`), `board_string` (`VARCHAR(36) UNIQUE`, length = 36), `optimal_moves` (`INTEGER > 0`), `difficulty` (`easy`/`medium`/`hard`), `created_at` (`TIMESTAMPTZ`).
  2. `public.daily_challenges`: `id` (`BIGSERIAL PK`), `challenge_date` (`DATE UNIQUE`), `board_string` (`VARCHAR(36)`), `optimal_moves` (`INTEGER > 0`), `difficulty` (`VARCHAR(16) DEFAULT 'hard'`), `created_at` (`TIMESTAMPTZ`). Index: `idx_daily_challenges_date`.
  3. `public.leaderboard_scores`: `id` (`UUID PK`), `user_id` (`UUID REFERENCES auth.users(id) ON DELETE CASCADE`), `player_name` (`VARCHAR(50)`), `challenge_date` (`DATE`), `moves_count` (`INTEGER > 0`), `created_at` (`TIMESTAMPTZ`). Indexes: `idx_leaderboard_scores_date_moves`, `uq_leaderboard_scores_user_date` (unique `(user_id, challenge_date) WHERE user_id IS NOT NULL`).
  4. `public.player_profiles`: `user_id` (`UUID PK DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE CASCADE`), `username` (`VARCHAR(24)`), `tutorial_completed` (`BOOLEAN DEFAULT false`), `updated_at` (`TIMESTAMPTZ`). Trigger: `trg_enforce_player_profile_username` gọi `enforce_player_profile_username()`.
  5. `public.player_level_progress`: `user_id` (`UUID REFERENCES player_profiles(user_id) ON DELETE CASCADE`), `level_id` (`INTEGER >= 1`), `difficulty` (`easy`/`medium`/`hard`), `best_moves` (`INTEGER >= 1`), `stars` (`INTEGER 0..3`), `is_unlocked` (`BOOLEAN`), `is_skipped` (`BOOLEAN`), `updated_at` (`TIMESTAMPTZ`), `PRIMARY KEY (user_id, level_id)`. Index: `idx_player_level_progress_user`.
- **View**:
  - `public.leaderboard`: Projection chỉ đọc `(id, player_name, challenge_date, moves_count, created_at)` từ `public.leaderboard_scores`.
- **Functions & RPCs**:
  - `public.schedule_daily_challenges(p_start_date, p_days_ahead)` (`SECURITY DEFINER`): Lên lịch các màn `hard` từ `daily_puzzle_pool` theo modulo ngày từ mốc `2025-01-01`; được `pg_cron` job `rushout_schedule_daily_challenges` chạy lúc `5 0 * * *`.
  - `public.is_clean_player_name(p_name)` (`IMMUTABLE`): Chuẩn hóa dấu tiếng Việt và kiểm tra từ cấm/link.
  - `public.submit_daily_score(p_player_name, p_challenge_date, p_moves)` (`SECURITY DEFINER`): Kiểm tra `auth.uid()`, chỉ cho nộp ngày `CURRENT_DATE`, kiểm tra tên hợp lệ, chống nộp trùng trong ngày, parse `board_string` 6×6 và replay từng bước trong `p_moves` (kiểm tra khóa trục, biên `0..5`, va chạm), xác nhận xe `'A'` đạt `(row=2, col=4)` và `moves_count >= optimal_moves` trước khi `INSERT` vào `leaderboard_scores`.
  - `public.delete_my_account()` (`SECURITY DEFINER`): Từ chối anonymous user; xóa toàn bộ dữ liệu của `auth.uid()` trong `player_level_progress`, `player_profiles`, `leaderboard_scores`, và `auth.users`.
- **Row Level Security (RLS) & Permissions**:
  - `daily_puzzle_pool`: `REVOKE ALL` với `anon, authenticated` (chỉ backend truy cập).
  - `daily_challenges`: Policy `FOR SELECT TO anon, authenticated USING (challenge_date <= CURRENT_DATE)`.
  - `leaderboard_scores` & `leaderboard`: `GRANT SELECT`, `REVOKE INSERT, UPDATE, DELETE` với `anon, authenticated`; policy `FOR SELECT TO anon, authenticated USING (true)`. Ghi điểm bắt buộc qua RPC `submit_daily_score`.
  - `player_profiles` & `player_level_progress`: `REVOKE ALL` với `anon`; `GRANT SELECT, INSERT, UPDATE, DELETE` với `authenticated`. Policy `FOR ALL TO authenticated` yêu cầu `auth.uid() = user_id` và `COALESCE((auth.jwt() ->> 'is_anonymous')::boolean, false) = false` (chặn anonymous sessions).

---

## 6. Hợp đồng API & Xử lý mạng (API Contract & Error Handling)

### Endpoints gọi tới Supabase (`SupabaseRemoteDataSource`)
Headers mặc định:
- `_anonHeaders`: `{'apikey': _anonKey, 'Authorization': 'Bearer $_anonKey', 'Content-Type': 'application/json'}`
- `_authHeaders(token)`: `{'apikey': _anonKey, 'Authorization': 'Bearer $token', 'Content-Type': 'application/json'}`

| Nhóm | Method & Path | Query Params / Headers | JSON Request / Response |
|---|---|---|---|
| **Email OTP** | `POST /auth/v1/otp` | Headers: `apikey`, `Content-Type` | Req: `{"email": "...", "create_user": true}` |
| **Verify OTP** | `POST /auth/v1/verify` | Headers: `apikey`, `Content-Type` | Req: `{"email": "...", "token": "...", "type": "email"}` → Res: `access_token`, `refresh_token`, `expires_in`, `user` |
| **Refresh Token** | `POST /auth/v1/token` | Query: `grant_type=refresh_token` | Req: `{"refresh_token": "..."}` → Res: `SupabaseSession` |
| **Anon Signup** | `POST /auth/v1/signup` | Headers: `apikey`, `Content-Type` | Req: `{}` → Res: `SupabaseSession` (`is_anonymous: true`) |
| **Logout** | `POST /auth/v1/logout` | Headers: `_authHeaders(accessToken)` | Revoke session trên server (best-effort) |
| **Daily Challenge** | `GET /rest/v1/daily_challenges` | Query: `challenge_date=eq.{dateKey}`, `select=*` | Res: `List<Map>` → `DailyChallengeModel.fromSupabaseJson` |
| **Leaderboard** | `GET /rest/v1/leaderboard_scores` (fallback 404 sang `/rest/v1/leaderboard`) | Query: `challenge_date=eq.{date}`, `select=id,user_id,player_name,challenge_date,moves_count,created_at`, `order=moves_count.asc,created_at.asc`, `limit`, `offset` | Res: `List<Map>` → `ScoreModel.fromJson` |
| **Player Rank** | `GET /rest/v1/leaderboard_scores` (2 requests) | 1) `user_id=eq.{uid}&challenge_date=eq.{date}&limit=1`<br>2) `or=(moves_count.lt.{m},and(moves_count.eq.{m},created_at.lt.{ts}))` + Header `Prefer: count=exact` | Đọc header `content-range` (`*/<aheadCount>`) để tính `rank = aheadCount + 1` |
| **Submit Score** | `POST /rest/v1/rpc/submit_daily_score` | Headers: `_authHeaders(accessToken)` | Req: `{"p_player_name": "...", "p_challenge_date": "YYYY-MM-DD", "p_moves": [{"vehicle_id": "A", "steps": 2, "axis": "h"}]}` |
| **Player Profile** | `GET /rest/v1/player_profiles` | Query: `user_id=eq.{uid}`, `select=*` | Res: `List<Map>` (yêu cầu recoverable session) |
| **Upsert Profile** | `POST /rest/v1/player_profiles` | Query: `on_conflict=user_id`; Header `Prefer: resolution=merge-duplicates,return=minimal` | Req: `{"user_id": "...", "username": "...", "tutorial_completed": bool, "updated_at": "..."}` |
| **Fetch Cloud Progress** | `GET /rest/v1/player_level_progress` | Query: `user_id=eq.{uid}`, `select=level_id,difficulty,best_moves,stars,is_unlocked,is_skipped,updated_at`, `order=level_id.asc`, `limit=1000`, `offset` | Phân trang lặp đến khi `page.length < safePageSize` |
| **Upsert Cloud Progress** | `POST /rest/v1/player_level_progress` | Query: `on_conflict=user_id,level_id`; Header `Prefer: resolution=merge-duplicates,return=minimal` | Req: `List<Map>` chia chunk tối đa `250` dòng (`defaultSyncBatchSize`) |
| **Delete Account** | `POST /rest/v1/rpc/delete_my_account` | Headers: `_authHeaders(accessToken)` | Req: `{}` |

*(Lưu ý: `SupabaseRemoteDataSource` còn giữ phương thức `@Deprecated fetchDeviceProfile` gọi `/rest/v1/device_profiles` để tương thích ngược với test cũ).*

### Cơ chế phân trang (`limit + 1`)
- Trong `LeaderboardRepositoryImpl.getLeaderboardPage`: Clamping `limit` trong `1..50`, gọi `fetchLeaderboard(challengeDate, limit: safeLimit + 1, offset: safeOffset)`. Nếu số phần tử trả về `> safeLimit` thì `hasMore = true` và chỉ lấy `safeLimit` phần tử đầu tiên.

### Kiểm tra mạng (`NetworkInfo`)
- Interface `NetworkInfo` (`Future<bool> get isConnected`) và `NetworkInfoImpl(Connectivity)` (`lib/core/network/network_info.dart`): kiểm tra `connectivity.checkConnectivity()` có phần tử nào khác `ConnectivityResult.none` hay không; bắt mọi exception và trả về `false`.

### Các lớp Exception & Xử lý lỗi (`lib/core/error/exceptions.dart`)
1. `ServerException`: Lỗi mạng, HTTP/Dio, cấu hình Supabase thiếu, hoặc payload server không hợp lệ.
2. `EmptyDataException`: Không có dữ liệu Daily Challenge cho ngày được yêu cầu (`fetchDailyChallenge` trả về `null`).
3. `CacheException`: Lỗi đọc/ghi/mở SQLite hoặc dữ liệu cache bị hỏng (`LocalDatabaseDataSource`, `DailyChallengeModel.fromCacheMap`).
4. `LevelParseException`: Chuỗi 36 ký tự bàn cờ sai định dạng, chứa `'x'`, hoặc thiếu/sai xe mục tiêu `'A'` (`LevelParser`).

- **`SupabaseRemoteDataSource._formatDioError`**: Chuyển lỗi timeout/connectionError thành thông báo mạng thân thiện; trích xuất `error_description`, `message`, `msg`, hoặc `error` từ JSON response của Supabase/PostgREST.
- **`ErrorReportingService`** (`lib/core/services/error_reporting_service.dart`): Lưu tối đa 20 lỗi gần nhất trong bộ nhớ, tự động che giấu (`scrubSensitiveData`) `Bearer` token, `apikey`, `access_token`/`refresh_token`, email, device ID và UUID trước khi log hoặc gửi POST ở chế độ `kReleaseMode` nếu có `--dart-define=ERROR_REPORTING_URL=https://...`.

---

## 7. Hệ thống UI/UX & Trạng thái màn hình

### Bảng màu (`DaylightColors` — `lib/presentation/theme/daylight_theme.dart`)
- **Nền**: `canvasBg` (`#F4EFE6`), `patternDot` (`#E6DEC8`).
- **Bề mặt & Viền 3D**: `surfaceWhite` (`#FFFFFF`), `surfaceLip` (`#DCD3C4`), `lockedSurface` (`#E7E0D4`), `lockedLip` (`#D5CEC0`), `lockedInk` (`#A39A8C`).
- **Màu thương hiệu & Trạng thái**:
  - `brandRed` (`#FF4D4D`), `brandRedLip` (`#C92A2A`)
  - `frontierFill` (`#FFF8EB`), `frontierAmber` (`#FF9F1C`), `frontierAmberLip` (`#E08600`)
  - `completedMint` (`#2EC4B6`), `completedMintLip` (`#1F9D91`)
  - `starGold` (`#FFB703`), `emptyStar` (`#E3DDD1`)
- **Chữ & Bàn cờ**: `inkPrimary` (`#1E242B`), `inkSecondary` (`#6C757D`), `asphaltBadge` (`#2B303A`).

### Typography (`DaylightTypography`)
- Hàm helper `DaylightTypography.rounded(...)` mặc định `fontSize: 15`, `FontWeight.w800`, `color: DaylightColors.inkPrimary`, hỗ trợ `tabular: true` (`FontFeature.tabularFigures()`) cho bộ đếm nước đi, ngày UTC và số thứ tự level.

### Hiệu ứng xúc giác & Bàn cờ (`TactileKeycap`, `ParkingBoardWidget`, `VehicleWidget`)
- **`TactileKeycap`** (`tactile_widgets.dart`): Nút/ô 3D có phần gờ dưới (`lipHeight`, mặc định `3.5`). Khi nhấn (`onTapDown`), dịch xuống `top: 2.0` và thu gọn `lipHeight` với `AnimatedContainer` 65ms.
- **`DaylightDotGridPainter`**: Vẽ lưới chấm nền (`spacing: 22.0`, `radius: 1.6`).
- **`VehicleWidget`** (`vehicle_widget.dart`):
  - Dùng `ValueNotifier<double> _dragOffsetPx`, `_shakeOffsetPx` và `Transform.translate` cho kéo mượt theo trục.
  - Khi đụng biên/xe khác lần đầu tiên trong lần kéo, gọi `_triggerCollisionFeedback()` (phát `horn_collide.mp3` + `HapticService.lightImpact()` + rung `160ms` +/- 3.0px).
  - Khi thả tay (`onPanEnd`/`onPanCancel`), chạy `_snapController` (`100ms`, `Curves.easeOutCubic`) để khớp ô trước khi gọi `onMoveCommitted`.
  - Xe `'A'` dùng `ColorFiltered` ma trận chuyển màu sang hồng và `RotatedBox(quarterTurns: 1)` nếu nằm ngang; hiển thị nhãn `↔` / `↕`.
- **Animation thắng cuộc (`ParkingBoardWidget`)**:
  - Khi `isWon` chuyển sang `true`, xe mục tiêu `'A'` dùng `AnimatedPositioned` (`450ms`, `Curves.easeInCubic`) trượt ra `targetEscapeCol = 6` kèm `AnimatedOpacity` (`420ms` về `0.0`).
  - `_escapeController` chạy `520ms` rồi gọi `onEscapeAnimationComplete` để mở `WinDialog` (có `_ConfettiPainter` 36 hạt nếu 3 sao / 20 hạt nếu < 3 sao, và 3 ngôi sao nảy theo `Curves.elasticOut`) hoặc `DailyWinDialog`.

### Trạng thái màn hình (`lib/presentation/widgets/state_views.dart`)
- **Loading (`ShimmerLoadingView`)**: Thẻ trung tâm có icon nhún lên xuống (`AnimationController` 1400ms lặp) và thanh tiến trình `_TactileIndeterminateProgressBar`.
- **Empty (`EmptyStateView`)**: Hiển thị icon, tiêu đề, mô tả và nút hành động `TactileKeycap` (ví dụ `Refresh`, `Check Again`, `Reload`).
- **Error (`ErrorStateView`)**: Hiển thị icon `Icons.wifi_off_rounded`, viền đỏ nhạt, thông báo lỗi và nút `Retry`.

---

## 8. Kiểm thử & Bảo mật hiện có

### Danh sách Test (`test/`)
Thư mục `test/` gồm **16 file test** và **1 helper** (`test/helpers/in_memory_local_database_datasource.dart` dùng `sqflite_common_ffi` in-memory):
- **Widget & Smoke**: `test/widget_test.dart` (render `HomeScreen`).
- **Core Services**: `test/core/core_services_test.dart` (`AudioService` lifecycle/BGM/concurrent init, `NetworkInfoImpl`, `ErrorReportingService.scrubSensitiveData`, `AppDependencies.init` cleanup khi lỗi).
- **Data Layer**: `test/data/local_database_datasource_test.dart` (`CacheException` khi thiếu factory, singleton DB open, lưu trữ trên disk bằng `sqflite_common_ffi`, tuần tự hóa `app_wallet`).
- **Domain Engine & Solver**:
  - `test/domain/board_engine_test.dart`: khóa trục, va chạm, snap, undo, win & tính sao.
  - `test/domain/bfs_solver_test.dart`: giải 2-move, khớp `optimal_moves` trên Easy/Medium, trả `null` khi vô nghiệm.
  - `test/domain/level_parser_test.dart`: lọc tường `'x'`, validate chuỗi 36 ký tự, `parseLine`.
  - `test/domain/level_ordering_pipeline_test.dart`: kiểm tra độ khó, phân tầng onboarding, sóng răng cưa, độ đa dạng Jaccard, giới hạn 3 màn liên tiếp cùng `optimalMoves`.
- **Game & Level Select & Tutorial**:
  - `test/domain/game_cubit_test.dart`: state bàn cờ, hint Isolate chống race condition, 2 hints mặc định, `undo`/`reset`, `saveErrorMessage`.
  - `test/domain/level1_tutorial_test.dart`: flow tutorial Level #1, khóa xe, hoàn thành/skip tutorial.
  - `test/domain/level_select_cubit_test.dart`: thứ tự pipeline, tính frontier & tổng sao, mở khóa tuyến tính, skip level & giới hạn skip.
  - `test/domain/production_fixes_test.dart`: tuần tự hóa multi-drag, khôi phục `moveHistory` qua process death, anti-cheat replay, error scrubbing.
- **Daily Challenge & Anti-Cheat**:
  - `test/domain/daily_challenge_anticheat_test.dart`: validate `DailyChallengeModel`, kiểm tra `supabase/schema.sql` (không có dữ liệu giả, toàn bộ 36 board mẫu trong pool giải đúng `optimal_moves`), `verifySolutionReplay`, khôi phục solved board khi mở lại, chặn nộp sau rollover nửa đêm UTC, tự lưu nickname Guest sang `ProfileCubit`.
- **Identity & Cloud Sync**:
  - `test/domain/player_identity_service_test.dart`: validate nickname (chữ Việt có dấu, ký tự `×`/`÷`, từ cấm, link), Guest mode offline, chặn anonymous truy cập `player_profiles`, Email OTP + `SecureTokenStore`, chunked upload 250 dòng & paginated fetch, 2-way merge theo `updated_at`, `deleteCloudAccount`.
  - `test/presentation/bloc/profile_cubit_test.dart`: unit test `ProfileCubit` và widget test `HomeScreen`, `UsernamePromptDialog`, `PrivacyPolicyDialog`, `ProfileDialog`.
- **Presentation (Board & Leaderboard)**:
  - `test/presentation/parking_board_widget_test.dart`: render & tương tác kéo thả `ParkingBoardWidget` / `VehicleWidget`.
  - `test/presentation/leaderboard_test.dart`: `ScoreModel` strict parsing, `SupabaseRemoteDataSource` & `LeaderboardRepositoryImpl` (`limit+1`, `My Rank`), `LeaderboardCubit` (chuyển ngày UTC, sanitize lỗi), `LeaderboardScreen` widget test.

### Quản lý biến môi trường (`.env.example`)
- File `.env.example` định nghĩa 2 biến:
  - `SUPABASE_URL=https://your-project-id.supabase.co`
  - `SUPABASE_ANON_KEY=your-supabase-anon-public-key`
- Trong `main.dart` (`_loadEnv`) và `SupabaseRemoteDataSource`: ưu tiên giá trị truyền lúc build qua `--dart-define` (`String.fromEnvironment('SUPABASE_URL')`, `String.fromEnvironment('SUPABASE_ANON_KEY')`), sau đó mới fallback sang `flutter_dotenv` (`dotenv.load(fileName: '.env')`).
- `SupabaseRemoteDataSource.isConfigured` từ chối các giá trị placeholder (`your-project-id`, `your-supabase-anon`).

### Quyền thiết bị & Cấu hình nền tảng
- **Android (`android/app/src/main/AndroidManifest.xml`)**:
  - Quyền khai báo: `android.permission.INTERNET`, `android.permission.ACCESS_NETWORK_STATE`.
  - `<application>`: `android:allowBackup="false"` (chặn sao lưu dữ liệu cục bộ tự động của Android).
  - `<queries>`: `android.intent.action.PROCESS_TEXT` (`text/plain`) cho Flutter text plugin.
  - Signing release (`android/app/build.gradle.kts`): bắt buộc có `android/key.properties` khi build `release`, bật `isMinifyEnabled = true` và `isShrinkResources = true`.
- **iOS (`ios/Runner/Info.plist`)**:
  - Khóa hướng màn hình dọc (`UIInterfaceOrientationPortrait`) trên iPhone và iPad.
  - Không khai báo quyền nhạy cảm (Camera, Microphone, Location, Contacts, Photo Library).
