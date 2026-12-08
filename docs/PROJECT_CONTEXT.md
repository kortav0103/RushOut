# RushOut — Project Context (`PROJECT_CONTEXT.md`)

Tài liệu này tổng hợp các thông tin ngữ cảnh phi mã nguồn phục vụ việc biên soạn **Assignment 01 (Comprehensive Specification Document)** cho dự án **RushOut**, bám sát các tiêu chí trong [`evaluation_criteria.md`](file:///c:/Users/Lenovo/Desktop/Na/evaluation_criteria.md).

---

## 1. Thông tin hành chính & Khai báo AI (Administrative Info & AI Declaration)

*Phục vụ trang bìa (Cover Page), Metadata và mục Additional Rules trong `evaluation_criteria.md`.*

| Hạng mục (Field) | Thông tin chính thức (Official Details) |
| :--- | :--- |
| **Tên dự án (Project Name)** | **RushOut** — Daylight Tactile Sliding Block Puzzle |
| **Môn học (Course)** | Mobile Application Development (`CO3043`) |
| **Đơn vị đào tạo (Institution)** | Ho Chi Minh City University of Technology (HCMUT) — VNU-HCM *(Trường ĐHBK – ĐHQG TP.HCM)* |
| **Giảng viên hướng dẫn (Instructor)** | Minh Khuê PHAN TRAN |
| **Sinh viên thực hiện (Student / Author)** | Dương Đăng Khoa — MSSV: `2352551` |
| **Ngôn ngữ trình bày tài liệu (Document Language)** | **English** (Tiếng Anh) |

### Khai báo sử dụng công cụ AI (AI Tools Declaration — *Bắt buộc theo Additional Rules*)
> **English Declaration (Ready for A01):**
> *This project utilized **Antigravity** as an AI engineering assistant for architecture analysis, boilerplate code generation, automated test scaffolding, and specification document review. All source code, architectural decisions, and specification contents have been thoroughly verified, refined, and mastered by the student (Dương Đăng Khoa — 2352551).*

*(Bản tiếng Việt đối chiếu: Sử dụng Antigravity hỗ trợ phân tích kiến trúc, sinh mã nguồn mẫu, kiểm thử tự động và rà soát tài liệu đặc tả; toàn bộ mã nguồn và đặc tả đều được sinh viên kiểm chứng, chỉnh sửa và làm chủ.)*

---

## 2. Phân tích đối thủ cạnh tranh (Competitor Analysis)

*Phục vụ **Criterion 1.1: Problem analysis & requirements elicitation** (15 điểm).*

### 2.1. Bảng so sánh đối thủ cùng thể loại (Sliding Block Puzzle trên Google Play / App Store)

| Tiêu chí (Criteria) | **Rush Hour** *(ThinkFun)* | **Unblock Me** *(Kiragames)* | **Parking Jam 3D** *(Popcore)* | **RushOut** *(Our App)* |
| :--- | :--- | :--- | :--- | :--- |
| **Thẩm mỹ & UI/UX** | Bản gốc kinh điển nhưng giao diện lỗi thời, thiếu độ phản hồi xúc giác hiện đại. | Giao diện 2D đơn giản, nhiều banner/popup quảng cáo gây rối mắt. | Đồ họa 3D nặng máy, dễ gây nóng máy và hao pin khi chơi lâu. | **"Daylight Tactile"**: Thẩm mỹ boardgame vật lý, khối 3D keycap + haptic feedback + âm thanh đồng bộ. |
| **Trải nghiệm quảng cáo** | Ít quảng cáo nhưng nội dung/UI ít được cập nhật. | Quảng cáo dày đặc (interstitial/banner) làm gián đoạn mạch suy nghĩ. | Quảng cáo xen kẽ liên tục giữa các màn chơi ngắn. | **Không quảng cáo gây gián đoạn**; tập trung hoàn toàn vào trải nghiệm giải đố thuần túy. |
| **Hệ thống màn chơi & Độ khó** | Số lượng màn giới hạn theo gói cổ điển. | Nhiều màn chơi nhưng chất lượng phân tầng độ khó chưa đồng đều. | Thiên về giải trí nhanh (hyper-casual), ít tính toán logic sâu. | **3,379 màn chơi** phân tầng độ khó chuẩn xác, kèm bước tối ưu (`par` / optimal moves). |
| **Gợi ý & Đánh giá tối ưu** | Gợi ý tĩnh, không có bộ giải offline tức thì. | Gợi ý (Hint) bị giới hạn, yêu cầu trả phí hoặc xem quảng cáo. | Không chú trọng tối ưu số bước đi (optimal moves). | **Client-side BFS Solver** chạy offline cho gợi ý bước đi tối ưu tức thì, không mất phí. |
| **Chế độ Daily & Cạnh tranh** | Thiếu chế độ Daily Challenge toàn cầu đồng bộ theo ngày chuẩn UTC. | Không có Daily Challenge chuẩn hóa bảng xếp hạng theo UTC. | Bảng xếp hạng mang tính giải trí, không kiểm soát tính tối ưu. | **UTC-synchronized Daily Challenge** với Global Leaderboard, chống gian lận (anti-cheat) phía server. |
| **Quyền riêng tư & Dữ liệu** | Lưu cục bộ đơn giản, thiếu đồng bộ linh hoạt. | Yêu cầu theo dõi quảng cáo (ad tracking). | Thu thập nhiều dữ liệu hành vi phục vụ quảng cáo. | Tùy chọn ẩn danh / không ép buộc tạo tài khoản rườm rà; hỗ trợ **xóa tài khoản tức thì** (instant account deletion). |

### 2.2. Lợi thế cạnh tranh cốt lõi (Unique Value Proposition — UVP)
- **Daylight Tactile Experience**: Giao diện sáng sủa, mô phỏng cảm giác chạm bàn cờ vật lý thông qua thiết kế khối 3D keycap, phản hồi rung (haptic feedback) và âm thanh tương tác.
- **3,379 Curated Levels**: Kho màn chơi phong phú được phân tầng độ khó rõ ràng, phù hợp từ người mới làm quen đến người chơi chuyên sâu.
- **Offline Client-Side BFS Solver**: Bộ giải thuật tìm kiếm theo chiều rộng (Breadth-First Search) chạy trực tiếp trên thiết bị (offline), cung cấp gợi ý bước đi tối ưu tức thì mà không cần kết nối mạng hay xem quảng cáo.
- **Fair UTC Daily Challenge & Privacy-First**: Thử thách hàng ngày đồng bộ theo chuẩn giờ UTC với bảng xếp hạng toàn cầu có cơ chế chống gian lận (anti-cheat), đồng thời tôn trọng quyền riêng tư với tính năng xóa tài khoản và dữ liệu tức thì.

---

## 3. Bằng chứng khảo sát & Phỏng vấn người dùng (Elicitation Evidence)

*Phục vụ **Criterion 1.1: Problem analysis & requirements elicitation** (15 điểm).*

### 3.1. Phương pháp thu thập yêu cầu (Elicitation Methodology)
- **Khảo sát định lượng (Google Forms Survey)**: Thực hiện khảo sát nhanh với **$N = 10$ sinh viên đại học** về thói quen chơi game giải đố di động trong các khoảng thời gian rảnh ngắn (5–15 phút).
- **Phỏng vấn sâu (In-depth Interviews)**: Phỏng vấn trực tiếp **4 người chơi game giải đố di động** để tìm hiểu động lực chơi lại, kỳ vọng về độ khó, và các rào cản khiến họ bỏ ứng dụng.

#### Các vấn đề chính được ghi nhận (Key Pain Points Identified)
1. **Quảng cáo làm phiền (Intrusive Ads)**: Quảng cáo bật lên giữa các màn chơi phá vỡ sự tập trung khi đang suy luận logic.
2. **Mất tiến trình khi đổi máy (Progress Loss)**: Nhiều game offline không có cơ chế đồng bộ gọn nhẹ, khiến người chơi mất toàn bộ màn đã vượt qua khi đổi điện thoại.
3. **Hiệu năng kém / Nóng máy (Lag & Battery Drain)**: Các game 3D nặng tiêu tốn pin nhanh và khởi động chậm trong khi người chơi chỉ có 5–10 phút nghỉ giải lao.
4. **Thiếu thước đo độ tối ưu (No Optimality Feedback)**: Người chơi hoàn thành màn chơi nhưng không biết mình giải đã đạt số bước tối ưu hay chưa, hoặc bị kẹt mà không có gợi ý miễn phí hợp lý.

### 3.2. Hồ sơ người dùng điển hình (User Personas)

#### Persona 1: Minh Anh — Casual Student Gamer
- **Nhân khẩu học**: 20 tuổi, Sinh viên năm 2 đại học.
- **Bối cảnh & Thói quen**: Chơi giải trí ngắn (5–10 phút) giữa các tiết học hoặc trên xe buýt đi học.
- **Nhu cầu & Kỳ vọng (Goals & Needs)**:
  - Mở ứng dụng nhanh (**cold start < 2 giây**) để tranh thủ chơi ngay.
  - Chơi **offline** ổn định khi đi xe buýt hoặc ở khu vực sóng yếu.
  - Giao diện sáng sủa, thân thiện, dễ nhìn ngoài trời ("Daylight").
  - Có **hướng dẫn trực quan (interactive tutorial)** ngay màn đầu tiên để nắm luật chơi tức thì.
- **Điểm đau (Pain Points)**: Bực mình khi gặp quảng cáo ép xem và game 3D nặng gây hao pin điện thoại.

#### Persona 2: Hoàng Nam — Logic & Competitive Puzzle Enthusiast
- **Nhân khẩu học**: 24 tuổi, Kỹ sư phần mềm (Software Engineer).
- **Bối cảnh & Thói quen**: Chơi vào buổi tối hoặc giờ nghỉ trưa để rèn luyện tư duy logic và cạnh tranh nhẹ nhàng hàng ngày.
- **Nhu cầu & Kỳ vọng (Goals & Needs)**:
  - Tham gia **Daily Challenge** mỗi ngày để so tài với cộng đồng người chơi khác trên bảng xếp hạng.
  - Quan tâm sâu đến **số bước tối ưu (optimal moves / 3 sao)** và muốn dùng gợi ý để học cách giải ngắn nhất khi bị kẹt.
  - Muốn vào chơi ngay mà **không bị ép tạo tài khoản rườm rà**, nhưng vẫn có thể đồng bộ tiến trình/điểm số an toàn khi cần.
- **Điểm đau (Pain Points)**: Ghét các ứng dụng bắt đăng nhập bắt buộc ngay khi mở app, hoặc bảng xếp hạng thiếu công bằng do không kiểm soát gian lận.

---

## 4. Danh sách tài nguyên UI Mockups trong `docs/images/`

*Phục vụ **Criterion 1.6: UI/UX design & mockups** (15 điểm) — nhúng trực tiếp vào Section 6 (UI/UX Design) của tài liệu Assignment 01.*

| STT | Tên file (File Path) | Màn hình / Trạng thái tương ứng (Screen / UI State) | Gợi ý mô tả trong Section 6 (A01) |
| :-: | :--- | :--- | :--- |
| 1 | `docs/images/loading_screen.png` | **Loading / Splash Screen** | Màn hình khởi động và trạng thái tải dữ liệu ban đầu (`Loading state`). |
| 2 | `docs/images/01_home.png` | **Home Screen** | Màn hình chính với điều hướng tới Play/Levels, Daily Challenge, Leaderboard và Settings. |
| 3 | `docs/images/02_level_select.png` | **Level Select Screen** | Màn hình chọn màn chơi theo nhóm độ khó, hiển thị tiến trình và số sao đạt được. |
| 4 | `docs/images/03_gameplay_tutorial.png` | **Gameplay — Tutorial State** | Màn hình chơi ở trạng thái hướng dẫn trực quan cho người mới (Persona 1). |
| 5 | `docs/images/04_gameplay_hint.png` | **Gameplay — Hint State (BFS Solver)** | Màn hình chơi hiển thị gợi ý bước đi tối ưu trực quan từ bộ giải BFS offline. |
| 6 | `docs/images/05_win_dialog.png` | **Gameplay — Win Dialog** | Hộp thoại hoàn thành màn chơi, hiển thị số bước đi, chuẩn tối ưu (par) và đánh giá sao. |
| 7 | `docs/images/06_daily_challenge.png` | **Daily Challenge Screen** | Màn hình thử thách hàng ngày đồng bộ theo ngày UTC. |
| 8 | `docs/images/07_leaderboard.png` | **Global Leaderboard Screen** | Màn hình bảng xếp hạng toàn cầu cho Daily Challenge (Persona 2). |
| 9 | `docs/images/08_setting.png` | **Settings & Privacy Screen** | Màn hình cài đặt âm thanh/nhạc nền, đồng bộ tài khoản, và xóa tài khoản tức thì. |
| 10 | `docs/images/submit_score.png` | **Submit Score Flow / Dialog** | Giao diện/hộp thoại xác nhận gửi điểm lên bảng xếp hạng Daily Challenge. |
