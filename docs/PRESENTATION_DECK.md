---
marp: true
theme: default
size: 16:9
paginate: true
header: "RUSHOUT  •  Assignment 01 Software Specification (CO3043 — HCMUT)"
footer: "Dương Đăng Khoa (2352551)  •  Daylight Tactile Sliding Block Puzzle"
style: |
  :root {
    --canvas-bg: #F4EFE6;
    --pattern-dot: #E6DEC8;
    --surface: #FFFFFF;
    --surface-lip: #DCD3C4;
    --ink: #1E242B;
    --ink-muted: #5A626A;
    --red: #FF4D4D;
    --red-lip: #C92A2A;
    --mint: #2EC4B6;
    --mint-lip: #1F9D91;
    --amber: #FF9F1C;
    --amber-lip: #E08600;
    --asphalt: #2B303A;
  }

  section {
    background-color: var(--canvas-bg);
    background-image: radial-gradient(var(--pattern-dot) 1.5px, transparent 1.5px);
    background-size: 24px 24px;
    color: var(--ink);
    font-family: 'Segoe UI', 'Inter', -apple-system, BlinkMacSystemFont, Roboto, sans-serif;
    font-variant-numeric: tabular-nums;
    padding: 60px 52px 48px 52px;
    justify-content: flex-start;
    font-size: 18px;
    line-height: 1.42;
  }

  header {
    top: 20px;
    left: 52px;
    right: 52px;
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 0.09em;
    text-transform: uppercase;
    color: var(--ink-muted);
  }

  footer {
    bottom: 16px;
    left: 52px;
    right: 120px;
    font-size: 12px;
    font-weight: 700;
    color: var(--ink-muted);
  }

  section::after {
    bottom: 14px;
    right: 52px;
    font-size: 12px;
    font-weight: 800;
    color: var(--ink);
    background: var(--surface);
    border: 1.5px solid var(--pattern-dot);
    border-bottom: 3px solid var(--surface-lip);
    border-radius: 10px;
    padding: 3px 11px;
    line-height: 1.3;
  }

  h6 {
    font-size: 13.5px;
    font-weight: 800;
    letter-spacing: 0.12em;
    text-transform: uppercase;
    color: var(--red);
    margin: 0 0 4px 0;
  }

  h2 {
    font-size: 28px;
    font-weight: 900;
    line-height: 1.18;
    color: var(--ink);
    margin: 0 0 16px 0;
    padding-bottom: 10px;
    border-bottom: 2px solid var(--pattern-dot);
  }

  h3 {
    font-size: 14px;
    font-weight: 800;
    letter-spacing: 0.07em;
    text-transform: uppercase;
    color: var(--ink-muted);
    margin: 4px 0 9px 0;
  }

  p {
    margin: 0 0 10px 0;
  }

  code {
    background: rgba(220, 211, 196, 0.42);
    color: var(--ink);
    border-radius: 5px;
    padding: 1px 6px;
    font-size: 0.88em;
    font-weight: 700;
    font-family: 'Cascadia Code', 'Consolas', monospace;
    white-space: nowrap;
  }

  blockquote {
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-left: 6px solid var(--red);
    border-bottom: 4px solid var(--surface-lip);
    border-radius: 14px;
    padding: 12px 18px;
    margin: 14px 0 0 0;
    color: var(--ink);
    font-size: 16px;
    line-height: 1.44;
  }

  blockquote strong {
    color: var(--ink);
  }

  /* ==================== SLIDE 1: COVER ==================== */
  section.cover {
    justify-content: center;
    padding: 56px 400px 56px 68px;
  }

  section.cover h6 {
    font-size: 14.5px;
    color: var(--mint-lip);
    margin-bottom: 8px;
  }

  section.cover h1 {
    font-size: 76px;
    font-weight: 900;
    letter-spacing: 0.05em;
    color: var(--ink);
    margin: 0 0 6px 0;
    line-height: 1.02;
  }

  section.cover h2 {
    font-size: 27px;
    font-weight: 800;
    color: var(--red);
    border-bottom: none;
    padding-bottom: 0;
    margin: 0 0 26px 0;
  }

  section.cover blockquote {
    border-left: 6px solid var(--mint);
    padding: 18px 24px;
    font-size: 17px;
    line-height: 1.68;
    margin-top: 0;
  }

  section.cover > p:last-of-type {
    position: absolute;
    right: 68px;
    top: 50%;
    transform: translateY(-50%);
    margin: 0;
  }

  section.cover > p:last-of-type img {
    display: block;
    height: 580px;
    width: auto;
    border-radius: 24px;
    border: 4.5px solid var(--asphalt);
    box-shadow: 0 16px 36px rgba(30, 36, 43, 0.20);
  }

  /* ==================== SLIDE 2: KPI & AGENDA ==================== */
  section.kpi-agenda > ul {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 14px;
    list-style: none;
    padding: 0;
    margin: 0 0 16px 0;
  }

  section.kpi-agenda > ul > li {
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-bottom: 5px solid var(--surface-lip);
    border-radius: 16px;
    padding: 14px 16px;
  }

  section.kpi-agenda > ul > li > p:first-child {
    font-size: 36px;
    font-weight: 900;
    color: var(--red);
    margin: 0 0 4px 0;
    line-height: 1.08;
  }

  section.kpi-agenda > ul > li:nth-child(even) > p:first-child {
    color: var(--mint-lip);
  }

  section.kpi-agenda > ul > li > p:last-child {
    font-size: 15.5px;
    color: var(--ink-muted);
    margin: 0;
    line-height: 1.35;
  }

  section.kpi-agenda > ol {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 10px 14px;
    list-style: none;
    padding: 0;
    margin: 0;
  }

  section.kpi-agenda > ol > li {
    background: var(--surface);
    border: 1.5px solid var(--pattern-dot);
    border-left: 5px solid var(--asphalt);
    border-bottom: 3.5px solid var(--surface-lip);
    border-radius: 12px;
    padding: 10px 15px;
    font-size: 15.2px;
    line-height: 1.34;
  }

  section.kpi-agenda > ol > li:last-child {
    grid-column: span 2;
    border-left-color: var(--mint);
    background: #F7FCFB;
  }

  /* ==================== 2x2 CARDS ==================== */
  section.cards-2 > ul {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 16px;
    list-style: none;
    padding: 0;
    margin: 0;
  }

  section.cards-2 > ul > li {
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-top: 5px solid var(--red);
    border-bottom: 5px solid var(--surface-lip);
    border-radius: 16px;
    padding: 18px 20px;
  }

  section.cards-2 > ul > li:nth-child(2) { border-top-color: var(--amber); }
  section.cards-2 > ul > li:nth-child(3) { border-top-color: var(--mint); }
  section.cards-2 > ul > li:nth-child(4) { border-top-color: var(--asphalt); }

  section.cards-2 > ul > li > p:first-child {
    font-size: 20px;
    font-weight: 900;
    color: var(--ink);
    margin: 0 0 7px 0;
  }

  section.cards-2 > ul > li > p:last-child {
    font-size: 17px;
    color: var(--ink-muted);
    margin: 0;
    line-height: 1.42;
  }

  /* ==================== SLIDE 4: ELICITATION & PERSONAS ==================== */
  section.elicit > ul {
    display: grid;
    gap: 12px;
    list-style: none;
    padding: 0;
    margin: 0 0 12px 0;
  }

  section.elicit > ul:first-of-type {
    grid-template-columns: repeat(4, 1fr);
  }

  section.elicit > ul:last-of-type {
    grid-template-columns: repeat(2, 1fr);
    margin-bottom: 0;
  }

  section.elicit > ul > li {
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-bottom: 5px solid var(--surface-lip);
    border-radius: 16px;
    padding: 14px 16px;
  }

  section.elicit > ul:first-of-type > li > p:first-child {
    font-size: 38px;
    font-weight: 900;
    color: var(--red);
    margin: 0 0 4px 0;
    line-height: 1.05;
  }

  section.elicit > ul:first-of-type > li:nth-child(2) > p:first-child { color: var(--amber-lip); }
  section.elicit > ul:first-of-type > li:nth-child(3) > p:first-child { color: var(--mint-lip); }
  section.elicit > ul:first-of-type > li:nth-child(4) > p:first-child { color: var(--asphalt); }

  section.elicit > ul:first-of-type > li > p:last-child {
    font-size: 15.2px;
    color: var(--ink-muted);
    margin: 0;
    line-height: 1.38;
  }

  section.elicit > ul:last-of-type > li {
    border-left: 6px solid var(--red);
    padding: 16px 20px;
  }

  section.elicit > ul:last-of-type > li:nth-child(2) {
    border-left-color: var(--mint);
  }

  section.elicit > ul:last-of-type > li > p:first-child {
    font-size: 19px;
    font-weight: 900;
    color: var(--ink);
    margin: 0 0 6px 0;
  }

  section.elicit > ul:last-of-type > li > p:last-child {
    font-size: 16px;
    color: var(--ink);
    margin: 0;
    line-height: 1.44;
  }

  /* ==================== TABLES / MATRICES ==================== */
  section.matrix table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-bottom: 5px solid var(--surface-lip);
    border-radius: 14px;
    overflow: hidden;
    font-size: 15px;
    line-height: 1.32;
    margin: 0;
  }

  section.matrix th {
    background: var(--asphalt);
    color: #FFFFFF;
    font-weight: 800;
    text-align: left;
    padding: 9px 12px;
    border: none;
    font-size: 14.5px;
  }

  section.matrix td {
    padding: 8.5px 12px;
    border: none;
    border-bottom: 1px solid #EAE3D5;
    vertical-align: top;
    color: var(--ink);
  }

  section.matrix tr:last-child td {
    border-bottom: none;
  }

  section.matrix tbody tr:nth-child(even) td {
    background: #FAF7F2;
  }

  section.matrix-compare th:last-child {
    background: var(--red);
    color: #FFFFFF;
  }

  section.matrix-compare td:last-child {
    background: #E9FAF8;
    font-weight: 600;
    border-left: 2px solid var(--mint);
  }

  section.matrix-compare tbody tr:nth-child(even) td:last-child {
    background: #DCF5F2;
  }

  section.matrix-rtm table {
    font-size: 14.5px;
  }

  section.matrix-rtm th:nth-child(2),
  section.matrix-rtm td:nth-child(2) {
    white-space: nowrap;
  }

  /* ==================== 3-COLUMN CARDS (3 OR 6) ==================== */
  section.cards-3 > ul {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 14px;
    list-style: none;
    padding: 0;
    margin: 0;
  }

  section.cards-3 > ul > li {
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-top: 5px solid var(--red);
    border-bottom: 5px solid var(--surface-lip);
    border-radius: 16px;
    padding: 15px 17px;
  }

  section.cards-3 > ul > li:nth-child(3n+2) { border-top-color: var(--mint); }
  section.cards-3 > ul > li:nth-child(3n+3) { border-top-color: var(--amber); }

  section.cards-3 > ul > li > p:first-child {
    font-size: 18px;
    font-weight: 900;
    color: var(--ink);
    margin: 0 0 6px 0;
    line-height: 1.25;
  }

  section.cards-3 > ul > li > p:not(:first-child) {
    font-size: 15.5px;
    color: var(--ink);
    margin: 0;
    line-height: 1.4;
  }

  section.cards-3 blockquote {
    margin: 0 0 14px 0;
    border-left-color: var(--mint);
    font-size: 15.5px;
  }

  /* ==================== NESTED COMPACT LISTS INSIDE CARDS ==================== */
  section.cards-3 ul ul,
  section.moscow ul ul {
    display: flex;
    flex-direction: column;
    gap: 6px;
    list-style: none;
    padding: 0;
    margin: 7px 0 0 0;
  }

  section.cards-3 ul ul li,
  section.moscow ul ul li {
    background: transparent;
    border: none;
    border-radius: 0;
    padding: 0;
    margin: 0;
    font-size: 15.5px;
    line-height: 1.38;
    color: var(--ink);
    box-shadow: none;
  }

  section.cards-3 ul ul li p,
  section.moscow ul ul li p {
    font-size: 15.5px;
    font-weight: 400;
    line-height: 1.38;
    color: var(--ink);
    margin: 0;
  }

  /* ==================== MOSCOW GRID ==================== */
  section.moscow > ul {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 14px;
    list-style: none;
    padding: 0;
    margin: 0;
  }

  section.moscow > ul > li {
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-top: 5px solid var(--red);
    border-bottom: 5px solid var(--surface-lip);
    border-radius: 16px;
    padding: 14px 18px;
  }

  section.moscow > ul > li:nth-child(2) { border-top-color: var(--amber); }
  section.moscow > ul > li:nth-child(3) { border-top-color: var(--mint); }
  section.moscow > ul > li:nth-child(4) { border-top-color: var(--ink-muted); background: #FAF7F2; }

  section.moscow > ul > li > p:first-child {
    font-size: 18px;
    font-weight: 900;
    margin: 0 0 4px 0;
  }

  section.moscow > ul > li > p:not(:first-child) {
    font-size: 15.5px;
    margin: 0;
    line-height: 1.38;
  }

  section.moscow blockquote {
    border-left-color: var(--amber);
    font-size: 15px;
    padding: 11px 16px;
  }

  /* ==================== ARCHITECTURE STACK ==================== */
  section.arch > ol {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 26px;
    list-style: none;
    padding: 0;
    margin: 0 0 12px 0;
  }

  section.arch > ol > li {
    position: relative;
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-top: 4.5px solid var(--asphalt);
    border-bottom: 4.5px solid var(--surface-lip);
    border-radius: 14px;
    padding: 11px 15px;
  }

  section.arch > ol > li:nth-child(2) { border-top-color: var(--amber); }
  section.arch > ol > li:nth-child(3) { border-top-color: var(--mint); }

  section.arch > ol > li:not(:last-child)::after {
    content: "↔";
    position: absolute;
    right: -23px;
    top: 50%;
    transform: translateY(-50%);
    font-size: 20px;
    font-weight: 900;
    color: var(--mint-lip);
    width: 20px;
    text-align: center;
  }

  section.arch > ol > li > p:first-child {
    font-size: 17px;
    font-weight: 900;
    margin: 0 0 4px 0;
    color: var(--ink);
  }

  section.arch > ol > li > p:last-child {
    font-size: 14.5px;
    color: var(--ink-muted);
    margin: 0;
    line-height: 1.35;
  }

  section.arch > ul {
    display: flex;
    flex-direction: column;
    gap: 8px;
    list-style: none;
    padding: 0;
    margin: 0;
  }

  section.arch > ul > li {
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-left: 7px solid var(--red);
    border-bottom: 4px solid var(--surface-lip);
    border-radius: 13px;
    padding: 10px 18px;
    font-size: 15.8px;
    line-height: 1.38;
  }

  section.arch > ul > li:nth-child(2) {
    background: #E9FAF8;
    border-color: var(--mint);
    border-left: 7px solid var(--mint-lip);
    border-bottom: 4px solid var(--mint-lip);
  }

  section.arch > ul > li:nth-child(3) { border-left-color: var(--amber); }
  section.arch > ul > li:nth-child(4) { border-left-color: var(--asphalt); }
  section.arch > ul > li:nth-child(5) { border-left-color: var(--ink-muted); }

  /* ==================== FLOW PIPELINES ==================== */
  section.flows > ol {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 24px;
    list-style: none;
    padding: 0;
    margin: 0 0 16px 0;
  }

  section.flows > ol > li {
    position: relative;
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-top: 5px solid var(--red);
    border-bottom: 5px solid var(--surface-lip);
    border-radius: 15px;
    padding: 14px 16px;
  }

  section.flows > ol > li:not(:last-child)::after {
    content: "→";
    position: absolute;
    right: -21px;
    top: 50%;
    transform: translateY(-50%);
    font-size: 19px;
    font-weight: 900;
    color: var(--red);
    width: 18px;
    text-align: center;
  }

  section.flows > ol:last-of-type {
    margin-bottom: 0;
  }

  section.flows > ol:last-of-type > li {
    border-top-color: var(--mint);
  }

  section.flows > ol:last-of-type > li:not(:last-child)::after {
    color: var(--mint-lip);
  }

  section.flows > ol > li > p:first-child {
    font-size: 17px;
    font-weight: 900;
    color: var(--ink);
    margin: 0 0 6px 0;
  }

  section.flows > ol > li > p:last-child {
    font-size: 15.2px;
    color: var(--ink-muted);
    margin: 0;
    line-height: 1.4;
  }

  /* ==================== DESIGN SPLIT ==================== */
  section.design-split > ul {
    margin-right: 280px;
    display: flex;
    flex-direction: column;
    gap: 13px;
    list-style: none;
    padding: 0;
    margin-top: 0;
    margin-bottom: 0;
  }

  section.design-split > ul > li {
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-left: 6px solid var(--red);
    border-bottom: 4.5px solid var(--surface-lip);
    border-radius: 14px;
    padding: 14px 20px;
  }

  section.design-split > ul > li:nth-child(2) { border-left-color: var(--amber); }
  section.design-split > ul > li:nth-child(3) { border-left-color: var(--mint); }

  section.design-split > ul > li > p:first-child {
    font-size: 19px;
    font-weight: 900;
    color: var(--ink);
    margin: 0 0 5px 0;
  }

  section.design-split > ul > li > p:last-child {
    font-size: 16.2px;
    color: var(--ink);
    margin: 0;
    line-height: 1.42;
  }

  section.design-split > p:last-of-type {
    position: absolute;
    right: 60px;
    top: 152px;
    margin: 0;
  }

  section.design-split > p:last-of-type img {
    display: block;
    height: 484px;
    width: auto;
    border-radius: 22px;
    border: 4px solid var(--asphalt);
    box-shadow: 0 12px 28px rgba(30, 36, 43, 0.18);
  }

  /* ==================== GALLERY & 4-STATE MATRIX ==================== */
  section.gallery > p:first-of-type {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 14px;
    margin: 2px 0 8px 0;
  }

  section.gallery > p:first-of-type img {
    border-radius: 18px;
    border: 3.5px solid var(--asphalt);
    box-shadow: 0 8px 18px rgba(30, 36, 43, 0.16);
  }

  section.gallery h3 {
    text-align: center;
    letter-spacing: 0.05em;
    margin: 2px 0 10px 0;
    font-size: 13.5px;
  }

  section.gallery > ul {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 12px;
    list-style: none;
    padding: 0;
    margin: 0;
  }

  section.gallery > ul > li {
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-top: 4.5px solid var(--amber);
    border-bottom: 4px solid var(--surface-lip);
    border-radius: 14px;
    padding: 11px 14px;
  }

  section.gallery > ul > li:nth-child(2) { border-top-color: var(--ink-muted); }
  section.gallery > ul > li:nth-child(3) { border-top-color: var(--red); }
  section.gallery > ul > li:nth-child(4) { border-top-color: var(--mint); }

  section.gallery > ul > li > p:first-child {
    display: block;
    font-size: 16.5px;
    font-weight: 900;
    margin: 0 0 4px 0;
  }

  section.gallery > ul > li > p:last-child {
    font-size: 14.2px;
    color: var(--ink-muted);
    margin: 0;
    line-height: 1.36;
  }

  /* ==================== CLOSING ==================== */
  section.closing {
    justify-content: center;
    text-align: center;
    padding: 56px 64px;
  }

  section.closing h6 {
    color: var(--mint-lip);
    font-size: 15px;
    margin-bottom: 8px;
  }

  section.closing h1 {
    font-size: 48px;
    font-weight: 900;
    color: var(--ink);
    margin: 0 0 26px 0;
    line-height: 1.12;
  }

  section.closing > ul {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 16px;
    list-style: none;
    padding: 0;
    margin: 0 0 26px 0;
    text-align: left;
  }

  section.closing > ul > li {
    background: var(--surface);
    border: 2px solid var(--pattern-dot);
    border-top: 5px solid var(--red);
    border-bottom: 5px solid var(--surface-lip);
    border-radius: 16px;
    padding: 18px 20px;
  }

  section.closing > ul > li:nth-child(2) { border-top-color: var(--mint); }
  section.closing > ul > li:nth-child(3) { border-top-color: var(--amber); }

  section.closing > ul > li > p:first-child {
    font-size: 18.5px;
    font-weight: 900;
    margin: 0 0 7px 0;
  }

  section.closing > ul > li > p:last-child {
    font-size: 16px;
    color: var(--ink-muted);
    margin: 0;
    line-height: 1.42;
  }

  section.closing blockquote {
    border-left: none;
    border-top: 4px solid var(--asphalt);
    display: inline-block;
    padding: 13px 30px;
    margin: 0 auto;
    font-size: 16.5px;
  }
---
<!-- _class: cover -->
<!-- _paginate: false -->
<!-- _header: "" -->
<!-- _footer: "" -->

###### HCMUT • CO3043 MOBILE APPLICATION DEVELOPMENT

# RUSHOUT

## Daylight Tactile 6×6 Sliding Block Puzzle

> **Deliverable:** Assignment 01 — Software Specification (v1.0.0)
> **Instructor:** Minh Khuê PHAN TRAN  •  **Author:** Dương Đăng Khoa (2352551)
> **Platforms:** Android & iOS (Flutter 3.47.9 / Dart 3.13.7 • `com.rushout.game`)
> **AI Declaration:** Antigravity (reviewed & verified by author)

![h:580](images/01_home.png)

<!--
[⏱ 00:00 – 00:30 | ~30s]

Xin chào cô Minh Khuê và các bạn. Em là Dương Đăng Khoa, MSSV 2352551. Hôm nay em xin trình bày bản Đặc tả Phần mềm Assignment 01 cho ứng dụng RushOut — tựa game giải đố trượt khối 6×6 trên Flutter với giao diện thực tế như bên phải màn hình. Dự án hướng tới trải nghiệm bàn cờ vật lý mượt mà, không quảng cáo, hoạt động offline-first. Em cũng khai báo minh bạch việc sử dụng AI Antigravity để hỗ trợ rà soát tài liệu, toàn bộ nội dung kỹ thuật đều do em trực tiếp kiểm chứng trên mã nguồn.
-->

---
<!-- _class: kpi-agenda -->

###### OVERVIEW • ASSIGNMENT 01 ROADMAP

## RushOut pairs 3,379 offline puzzles with fair daily global competition

- **3,379**

  Curated levels • Up to 10,137 stars

- **< 2s / 60 FPS**

  Fast launch & smooth drag physics

- **100%**

  Offline campaign, tutorial & smart hints

- **16 Suites**

  Automated tests verifying every requirement

1. **1.1 Problem & Research (15 pts):** Market gaps, Survey (N = 10), Interviews (N = 4) & Competitors
2. **1.2 Functional Specs (20 pts):** 13 Use Cases, MoSCoW Priorities & Acceptance Criteria
3. **1.3 Quality & Constraints (10 pts):** Measurable Speed, Offline, Security & Permission Targets
4. **1.4 System Architecture (20 pts):** Hybrid Client–Cloud Design, Clean Layers & Tech Stack
5. **1.5 Data & API Design (10 pts):** Conceptual Data Model, 3-Tier Storage & Server Security
6. **1.6 UI/UX & Mockups (15 pts):** Daylight Tactile Design, Live App Screens & Accessibility
7. **1.7 Traceability & Audit (10 pts):** End-to-End Requirement-to-Test Matrix & Quality Check

<!--
[⏱ 00:30 – 01:10 | ~40s]

Trong 15 phút trình bày hôm nay, em sẽ đi trọn vẹn 7 phần theo đúng rubric Assignment 01 như lộ trình trên slide. Điểm nhấn của RushOut gói gọn trong 4 con số: 3,379 màn chơi offline hoàn toàn, khởi động dưới 2 giây và giữ 60 FPS mượt mà, bộ giải gợi ý tối ưu chạy ngay trên máy không cần mạng, và toàn bộ yêu cầu đều có truy vết xuống 16 bộ automated test. Em xin bắt đầu với Phần 1.1: Phân tích vấn đề và thu thập yêu cầu.
-->

---
<!-- _class: cards-2 -->

###### SECTION 1.1 • PROBLEM ANALYSIS (15 PTS)

## Existing mobile sliding puzzles break player focus in four ways

- **Flat 2D vs. Heavy 3D Overhead**

  Old 2D clones feel lifeless, while 3D hyper-casual games run heavy shaders that overheat phones and drain battery.

- **Intrusive Advertising Loops**

  Full-screen ads interrupt 20-second levels, and basic hints are locked behind 30-second video ads.

- **Offline Fragility & Data Loss**

  Games fail during commutes with weak signal, or wipe all progress when switching devices without accounts.

- **Static Hints & Unfair Daily Ranks**

  Generic hints ignore current board states, par benchmarks are missing, and daily scores can be spoofed.

> **Our Solution:** An ad-free, tactile 6×6 puzzle with 100% offline campaign play, instant on-device shortest-path hints, cheat-proof UTC Daily Challenges, and optional Email OTP cloud backup.

<!--
[⏱ 01:10 – 02:05 | ~55s]

Khi khảo sát các game trượt khối dạng Rush Hour trên thị trường, em nhận thấy bốn vấn đề lớn làm đứt gãy trải nghiệm người chơi.
Thứ nhất, game 2D cũ thì phẳng và đơn điệu, còn game 3D hyper-casual lại chạy shader nặng gây nóng máy và hao pin trên điện thoại tầm trung.
Thứ hai, quảng cáo xen ngang quá dày: giải một màn 20 giây nhưng phải xem quảng cáo 30 giây, thậm chí bị khóa tính năng gợi ý.
Thứ ba, người dùng di chuyển trên xe buýt mất sóng sẽ không tải được màn hoặc mất sạch tiến trình khi đổi máy.
Cuối cùng là gợi ý cứng nhắc không theo bàn cờ hiện tại, thiếu chỉ số số bước tối ưu, và bảng xếp hạng dễ bị gian lận vì server tin tưởng điểm gửi từ client. RushOut giải quyết đồng bộ cả bốn lỗ hổng này.
-->

---
<!-- _class: elicit -->

###### SECTION 1.1 • REAL USER ELICITATION

## Survey (N = 10) and interviews (N = 4) shaped every product decision

### Quantitative Survey (Google Forms, N = 10) & In-Depth Interviews (N = 4)

- **90%**

  Uninstall over forced ads → Completely ad-free experience

- **80%**

  Play 5–15 min bursts & quit forced sign-up → Guest play & auto-save

- **70%**

  Play offline on commutes & want *par* → Bundled levels & 1–3★ rating

- **60%**

  Enjoy daily puzzles & hate lag/heat → Daily UTC mode & 2.5D UI

### Key User Personas • Serving Casual, Competitive, Academic & Ops Stakeholders

- **Minh Anh (20) — Casual Student Gamer**

  Plays 5–10 minutes on bus commutes using a mid-range Android phone. Needs sub-2s launch, full offline play, glare-friendly visuals, interactive Level 1 onboarding, and automatic mid-level saving.

- **Hoàng Nam (24) — Competitive Puzzle Solver**

  Software Engineer on iOS & Android. Wants fair global UTC Daily Challenges with anti-cheat verification, adaptive shortest-path hints, and optional Email OTP backup without mandatory sign-up.

<!--
[⏱ 02:05 – 03:10 | ~65s]

Để yêu cầu xuất phát từ dữ liệu thực tế, em đã khảo sát 10 sinh viên qua Google Forms và phỏng vấn sâu 4 người chơi game giải đố.
Số liệu cho thấy 90% người tham gia gỡ app vì quảng cáo xen ngang; 80% chơi trong khoảng 5 đến 15 phút và thoát app nếu bị ép đăng ký ngay khi mở; 70% chơi lúc mất sóng và muốn biết số nước tối ưu để tự đánh giá sao.
Qua phỏng vấn sâu 4 người chơi, các nỗi đau về độ khó tăng vọt, gợi ý trả phí, lo ngại mất tiến trình và thiếu cảm giác bấm vật lý đã chuyển hóa trực tiếp thành các tính năng cốt lõi: sắp xếp độ khó mượt mà, giới hạn bỏ qua màn khó, gợi ý tìm đường miễn phí trên máy và nút bấm nổi Tactile.
Từ đó hình thành 2 Persona tiêu biểu là Minh Anh — sinh viên cần chơi offline gọn lẹ lúc đi xe buýt, và Hoàng Nam — kỹ sư chú trọng bảng xếp hạng Daily công bằng và đồng bộ đa thiết bị.
-->

---
<!-- _class: matrix matrix-compare -->

###### SECTION 1.1 • COMPETITIVE POSITIONING

## RushOut is the only puzzle combining zero-ad tactile UX with offline AI & fair play

| Dimension | Rush Hour *(ThinkFun)* | Unblock Me *(Kiragames)* | Parking Jam 3D *(Popcore)* | **RushOut *(Our Solution)*** |
| :--- | :--- | :--- | :--- | :--- |
| **Visual & Tactile Feel** | Classic board game look, dated UI | Flat 2D wood, cluttered ad banners | Heavy 3D; battery drain & device heat | **Warm Daylight 2.5D, 3D keycaps, SFX & haptics** |
| **Advertisements** | Minimal ads, rarely updated | Heavy banner & popup ads | Frequent forced video ads | **Zero intrusive ads (completely ad-free)** |
| **Level Pacing** | Limited paid level packs | Thousands, uneven difficulty | Short hyper-casual rounds | **3,379 algorithmically paced levels + optimal *par*** |
| **Smart Hints** | Static pre-recorded tips | Paid or ad-gated hints | No optimal move target | **Free offline shortest-path hints from any state** |
| **Daily Competition** | No global daily mode | No verified daily ranking | Easily spoofed scores | **UTC Daily mode with server move verification** |
| **Privacy & Sync** | Local saves only | Ad-tracking telemetry | Heavy behavioral ad tracking | **Guest-first, optional Email OTP sync, 1-tap delete** |

<!--
[⏱ 03:10 – 04:00 | ~50s]

Đặt cạnh ba đối thủ lớn là Rush Hour, Unblock Me và Parking Jam 3D, cột nổi bật bên phải cho thấy lợi thế cạnh tranh rõ rệt của RushOut.
Thay vì đánh đổi trải nghiệm bằng quảng cáo hay đồ họa 3D hao pin, RushOut tập trung vào 4 giá trị độc bản:
Thứ nhất là giao diện Daylight Tactile nhẹ 60 FPS kết hợp âm thanh và rung xúc giác; thứ hai là 3,379 màn chơi có đường cong độ khó được sắp xếp bằng thuật toán; thứ ba là bộ giải tìm đường ngắn nhất chạy hoàn toàn offline ngay trên máy; và thứ tư là giải Daily theo giờ UTC được bảo vệ chống gian lận ở tầng server cùng chính sách riêng tư tối giản.
-->

---
<!-- _class: cards-3 -->

###### SECTION 1.2 • FUNCTIONAL REQUIREMENTS (20 PTS)

## 13 Use Cases across 4 Actors define clear offline and cloud boundaries

> **Actors:** **Player** *(all users)* • **New Player** *(first-time guided tutorial)* • **Authenticated Player** *(cloud sync & account deletion)* • **Supabase Cloud Backend** *(Daily mode & optional backup)*

- **Session & Identity (4 UCs)**

  - **UC-01:** Fast app launch & session restore
  - **UC-11:** Edit nickname & link Email OTP
  - **UC-12:** 2-way cloud sync or delete account
  - **UC-13:** Audio settings, tutorial replay & privacy

- **Campaign Gameplay (6 UCs • Offline)**

  - **UC-02:** Browse 3,379 levels & jump to frontier
  - **UC-03:** Slide vehicles, undo & reset board
  - **UC-04:** Escape exit gate & earn 1–3 stars
  - **UC-05:** Request optimal shortest-path hint
  - **UC-06:** Interactive Level 1 guided tutorial
  - **UC-07:** Skip stuck level (max 3 active skips)

- **Daily & Leaderboard (3 UCs • Cloud)**

  - **UC-08:** Play UTC-synced Daily Challenge
  - **UC-09:** Submit move sequence for verification
  - **UC-10:** Browse global rankings & own rank

<!--
[⏱ 04:00 – 05:00 | ~60s]

Sang Phần 1.2 về Yêu cầu Chức năng. Sơ đồ Use Case của RushOut xác định 4 Actor: Player mặc định, New Player cho tutorial màn đầu, Authenticated Player cho đồng bộ và xóa tài khoản, cùng hệ thống ngoài Supabase Cloud.
Toàn bộ 13 Use Case chia thành 3 phân hệ rõ ràng:
Phân hệ Session & Identity lo khởi tạo phiên, đổi tên, liên kết Email OTP, đồng bộ hai chiều và cài đặt ứng dụng.
Phân hệ Campaign Gameplay chứa 6 Use Case chơi game cốt lõi hoạt động 100% offline: duyệt 3,379 màn, kéo xe khóa trục, lưu ván đang chơi, tính sao khi thoát cổng, xin gợi ý đường ngắn nhất và bỏ qua màn khó.
Còn phân hệ Daily & Leaderboard xử lý thử thách hằng ngày theo giờ UTC, gửi lịch sử nước đi để server chấm điểm và xem bảng xếp hạng toàn cầu.
-->

---
<!-- _class: moscow -->

###### SECTION 1.2 • SCOPE & ACCEPTANCE BASELINE

## MoSCoW locks 7 Must-have features with clear, testable acceptance rules

- **Must-have (Core Release — 7 Requirements)**

  - **FR-01–FR-04:** 3,379 paced levels, 6×6 physics, exit win & 1–3 stars, undo/reset & auto-save
  - **FR-05, FR-08, FR-09:** Offline shortest-path hints, UTC Daily Challenge & server-verified leaderboard

- **Should-have (High-Value UX — 3 Requirements)**

  - **FR-06:** Interactive Level 1 guided tutorial for new players
  - **FR-07:** Fair level-skip policy (max 3 active skips) & frontier auto-scroll
  - **FR-10:** Guest mode, Email OTP backup, 2-way sync & instant account deletion

- **Could-have (Sensory Polish — 1 Requirement)**

  - **FR-11:** Background music, sound effects, haptic feedback, help guide & privacy settings

- **Won't-have (Out of Scope in v1.0 — 1 Requirement)**

  - **FR-12:** Intrusive interstitial ads, real-time PvP multiplayer, friend graphs & custom level editor

> **Key Acceptance Rules (*Given / When / Then*):**
> **Star Scoring:** Solving within optimal par earns **3★**; up to +3 extra moves earns **2★**; more earns **1★**.
> **Hint Safety:** Sliding a vehicle while a hint is calculating cancels the stale hint without charging hint count.
> **Anti-Cheat:** Forged, colliding, or incomplete daily move lists are rejected automatically by the server.

<!--
[⏱ 05:00 – 06:10 | ~70s]

Để kiểm soát phạm vi cho bản v1.0, 12 yêu cầu chức năng được phân loại theo chuẩn MoSCoW.
Nhóm Must-have gồm 7 tính năng xương sống: tải 3,379 màn chơi, vật lý 6×6, tính 1 đến 3 sao, undo/reset và lưu tự động, gợi ý tìm đường offline, chế độ Daily UTC và bảng xếp hạng chống gian lận.
Nhóm Should-have mang lại trải nghiệm trọn vẹn với hướng dẫn tương tác màn 1, giới hạn skip tối đa 3 màn đang kẹt, và đồng bộ Email OTP tùy chọn.
Nhóm Could-have bổ sung âm thanh – rung xúc giác, còn Won't-have chủ động loại bỏ quảng cáo xen ngang và PvP thời gian thực.
Ở khung dưới là 3 tiêu chuẩn nghiệm thu tiêu biểu làm mốc kiểm thử cho Assignment 02: công thức tính sao theo số bước tối ưu, cơ chế hủy gợi ý cũ nếu người chơi đi nước khác khi máy đang tính, và việc server từ chối nước đi giả mạo.
-->

---
<!-- _class: cards-3 -->

###### SECTION 1.3 • NON-FUNCTIONAL REQUIREMENTS (10 PTS)

## Every quality goal has measurable mobile targets — no vague promises

- **1. Speed & 60 FPS Smoothness**

  - Cold launch to Home in **< 2 seconds**
  - Sustained **60 FPS** during drags & animations
  - Smart hints computed in **< 150 ms** off the UI thread

- **2. Offline-First Reliability**

  - **100%** of 3,379 levels work with **zero network**
  - Startup cloud sync capped at **2s** (non-blocking)
  - Daily mode caches locally & reloads on reconnect

- **3. Security & User Privacy**

  - Tokens encrypted in Android Keystore / iOS Keychain
  - Device local DB backup disabled; sensitive logs redacted
  - Strict access policies & 1-tap cloud account deletion

- **4. Data Integrity & Anti-Cheat**

  - Server replays **100%** of daily moves before ranking
  - Serialized local writes prevent race conditions
  - Out-of-order hint & network replies safely ignored

- **5. Platform & Minimal Permissions**

  - Portrait-locked layout for comfortable one-hand play
  - Release builds minified & shrunk for small footprint
  - Only **2** permissions: Internet & Network State

- **6. Battery & Maintainability**

  - Zero background polling, timers, or wake locks
  - Audio pauses automatically when app leaves foreground
  - Clean 5-layer architecture backed by **16 test suites**

<!--
[⏱ 06:10 – 07:10 | ~60s]

Chuyển sang Phần 1.3 về Yêu cầu Phi chức năng. Tất cả 6 nhóm NFR đều đặt ngưỡng đo lường cụ thể thay vì các mô tả chung chung.
Về hiệu năng, app khởi động lạnh dưới 2 giây, duy trì 60 FPS khi kéo xe nhờ tách biệt cập nhật giao diện và đẩy thuật toán tìm đường sang luồng nền để trả kết quả dưới 150 ms.
Về độ tin cậy offline, toàn bộ 3,379 màn chơi tốn 0 byte mạng, đồng bộ lúc mở app giới hạn tối đa 2 giây không làm treo màn hình, còn chế độ Daily tự tải lại khi có mạng.
Về bảo mật và quyền di động: token được mã hóa bằng phần cứng thiết bị, tắt sao lưu DB qua ADB, và ứng dụng chỉ xin đúng 2 quyền là Internet và Trạng thái mạng nên không hề có popup xin quyền nhạy cảm. Hệ thống cũng tự ngắt âm thanh và không chạy tiến trình ngầm khi app xuống nền để tiết kiệm pin.
-->

---
<!-- _class: arch -->

###### SECTION 1.4 • SYSTEM ARCHITECTURE DESIGN (20 PTS)

## Offline-first hybrid architecture with a pure-Dart Clean Architecture core

1. **Mobile Client (Flutter)**

   Responsive UI, state controllers & on-device puzzle solver

2. **On-Device Storage**

   Bundled 3,379 levels, SQLite progress, settings & encrypted tokens

3. **Supabase Cloud Backend**

   Anonymous / Email OTP auth, PostgreSQL & anti-cheat verification

### 5-Layer In-App Clean Architecture (Dependencies Point Strictly Inward)

- **1. Presentation Layer:** 5 core screens, 7 modal dialogs, tactile board widgets & 5 state controllers (Cubits)
- **2. Domain Layer (100% Pure Dart — Zero UI/Network Dependency):** 6×6 sliding physics, shortest-path BFS solver, difficulty pacing & business rules
- **3. Data Layer:** Repositories bridging bundled level assets, local SQLite cache & remote Supabase APIs
- **4. Core Services:** Audio & haptic feedback, tutorial state, guest/cloud identity, network monitor & safe logging
- **5. App Bootstrap:** Central dependency injection & cross-platform database setup at launch

<!--
[⏱ 07:10 – 08:20 | ~70s]

Ở Phần 1.4, kiến trúc tổng thể của RushOut đi theo mô hình lai ưu tiên offline. Toàn bộ màn chơi campaign, kiểm tra va chạm và bộ giải gợi ý chạy cục bộ trên thiết bị; ứng dụng chỉ kết nối Supabase khi tải Daily Challenge, nộp điểm bảng xếp hạng hoặc đồng bộ đám mây tự chọn.
Bên trong ứng dụng, mã nguồn áp dụng Clean Architecture 5 tầng với chiều phụ thuộc hướng thẳng vào tâm:
Điểm sáng quan trọng nhất là tầng Domain màu xanh mint được viết 100% bằng Pure Dart, hoàn toàn độc lập với giao diện Flutter, database hay mạng. Nhờ vậy, cả Campaign và Daily đều dùng chung một bộ máy vật lý duy nhất, đồng thời cho phép chạy unit test cực nhanh chỉ trong vài mili-giây.
Tầng Presentation sử dụng mô hình Cubit tách sạch logic khỏi giao diện, còn tầng Bootstrap kết nối toàn bộ phụ thuộc tường minh khi khởi chạy.
-->

---
<!-- _class: flows -->

###### SECTION 1.4 • MAIN BEHAVIORAL FLOWS

## Background solving and server-side replay keep gameplay fast and fair

### Flow 1 — Campaign Gameplay, Smart Hint & Progress Save

1. **Slide & Snap**

   Lock vehicle axis, block collisions & snap cleanly to nearest grid cell.

2. **Background Hint**

   Run BFS solver in a background Isolate; discard stale result if board changes.

3. **Exit & Rate**

   Animate red car through exit gate and award 1–3 stars against optimal par.

4. **Safe Save**

   Save best moves, unlock next level & clear active draft; sync if opted in.

### Flow 2 — UTC Daily Challenge & Verified Leaderboard

1. **UTC Fetch & Cache**

   Load today's UTC puzzle from cloud and cache locally for offline play.

2. **Solve & Pre-Check**

   Validate full move sequence locally before sending to the backend.

3. **Server Replay**

   Backend replays every move on a 6×6 grid and computes score itself.

4. **Paginated Rank**

   Load 20 ranks per page and pin the player's exact global rank card.

<!--
[⏱ 08:20 – 09:20 | ~60s]

Slide này tóm tắt hai luồng xử lý chính từ các biểu đồ tuần tự trong đặc tả.
Ở luồng Campaign phía trên: khi người chơi thả tay, bộ máy vật lý khóa trục di chuyển, chặn va chạm và đưa xe về ô nguyên hợp lệ. Khi bấm Hint, thuật toán tìm đường chạy trên Isolate nền; nếu người chơi kịp đi nước khác trong lúc chờ, gợi ý cũ tự động bị hủy mà không trừ lượt. Khi xe mục tiêu thoát cổng, màn hình tính 1 đến 3 sao và lưu an toàn xuống SQLite.
Ở luồng Daily phía dưới: đề bài đồng bộ theo ngày UTC sau khi tải về được lưu cache ngay trên máy. Khi nộp điểm, client gửi toàn bộ chuỗi nước đi để server tự replay lại 100% trên bàn cờ 6×6 và tự tính điểm trước khi ghi nhận. Bảng xếp hạng tải 20 người mỗi trang và luôn ghim rõ vị trí hạng của người chơi dù nằm ngoài Top 20.
-->

---
<!-- _class: matrix -->

###### SECTION 1.4 • TECHNOLOGY TRADE-OFFS

## Six deliberate stack choices built for 60 FPS physics and zero server overhead

| Decision Area | Chosen Technology | Alternatives | Why It Fits RushOut |
| :--- | :--- | :--- | :--- |
| **1. Mobile Framework** | **Flutter & Dart** | React Native, Native | Native-speed 60 FPS canvas with no JS bridge; built-in background Isolates; single Android/iOS codebase. |
| **2. State Management** | **BLoC (Cubit)** | Provider, Riverpod | Predictable state flow, minimal boilerplate, and clean automated state testing. |
| **3. Architecture** | **5-Layer Clean Arch** | MVC, Simple MVVM | Keeps game physics & BFS solver in pure Dart for instant unit tests and reuse across modes. |
| **4. Local Storage** | **SQLite + Prefs + Secure Storage** | Hive, Isar | Reliable relational queries & schema migrations, simple flags, and hardware-encrypted tokens. |
| **5. Backend & Auth** | **Supabase (PostgreSQL + Auth)** | Firebase + Functions | Enforces 1 score per day, row-level security, and instant server replay without cold starts. |
| **6. Hint Solver** | **On-Device BFS (Isolate)** | Cloud Solver API | Works 100% offline across 3,379 levels in < 150 ms with zero server compute cost. |

<!--
[⏱ 09:20 – 10:10 | ~50s]

Về lựa chọn công nghệ, ba quyết định mang tính đánh đổi rõ nhất trong bảng là:
Thứ nhất, chọn Flutter thay vì React Native để thao tác kéo xe đạt 60 FPS mượt mà không nghẽn qua cầu nối JavaScript và tận dụng tốt Dart Isolate.
Thứ hai, chọn Supabase PostgreSQL thay vì Firebase để thực thi ràng buộc một điểm mỗi ngày và chạy hàm replay chống gian lận trực tiếp trong database, loại bỏ độ trễ cold-start của serverless function.
Thứ ba, đặt bộ giải BFS chạy ngay trên thiết bị giúp game hoạt động 100% offline trên cả 3,379 màn chơi với chi phí máy chủ bằng 0.
-->

---
<!-- _class: cards-3 -->

###### SECTION 1.5 • DATA DESIGN & LOCAL STORAGE (10 PTS)

## Unified 36-character board model, smart pacing, and 3-tier local storage

> **Board & Pacing Model:** Every 6×6 puzzle uses a compact 36-character string (empty cells, red car, 2–3 cell obstacles). Levels are scored by optimal moves, density, blockers & complexity, then filtered for layout variety across **Easy (5–10)**, **Medium (11–18)** & **Hard (19–25)**.
> **Core Relationships:** Levels **1 : 1** Progress & Drafts • Daily Pool **1 : N** Daily Puzzles **1 : N** Leaderboard Scores • User **1 : 1** Profile **1 : N** Cloud Progress.

- **Tier 1: SQLite Database**

  Stores campaign stars & unlocks, interrupted mid-game boards, cached daily puzzles, and remaining hint balance using serialized write queues.

- **Tier 2: App Preferences**

  Stores 6 lightweight settings: tutorial completion, audio mute state, display nickname, sync opt-in flag, and sync timestamps.

- **Tier 3: Encrypted Secure Storage**

  Isolates authentication tokens inside Android Keystore / iOS Keychain; automatically wiped on revocation, sign-out, or account deletion.

<!--
[⏱ 10:10 – 11:10 | ~60s]

Sang Phần 1.5 về Thiết kế Dữ liệu. Toàn bộ hệ thống dùng chung một chuẩn biểu diễn bàn cờ 36 ký tự theo hàng ngang — đồng bộ từ kho màn chơi cục bộ, bộ giải tìm đường cho đến bước xác thực trên server.
Để 3,379 màn chơi có nhịp độ hợp lý, hệ thống chấm điểm độ khó dựa trên số nước tối ưu, mật độ xe, số xe cản đầu và kích thước không gian trạng thái, kết hợp bộ lọc đa dạng để không xếp các màn giống nhau liền kề qua 3 cấp độ Dễ, Trung bình và Khó.
Trên thiết bị, dữ liệu phân tách rõ thành 3 tầng: SQLite lưu các bảng tiến trình và ván dở dang kèm hàng đợi chống xung đột ghi; App Preferences giữ 6 cờ cấu hình nhẹ; còn token đăng nhập được bảo vệ bằng mã hóa phần cứng Keystore/Keychain.
-->

---
<!-- _class: matrix -->

###### SECTION 1.5 • BACKEND DATABASE & API CONTRACT

## Row-level security and resilient API contracts protect fair play and privacy

| Feature / Data | API / Database Role | Security Policy (RLS) | Contract & Behavior |
| :--- | :--- | :--- | :--- |
| **Daily Puzzles** | Read Daily Challenge *(Puzzle Pool hidden)* | Public read for today & past dates only | Hides future daily puzzles; rotates curated hard puzzles deterministically. |
| **Score Submission** | Server Replay (`submit_daily_score`) | Authenticated users only (incl. Guest Auth) | Receives name, UTC date & move list → server replays 6×6 grid & records score. |
| **Leaderboard** | Paginated Query + Exact Rank Count | Public read; direct writes blocked; 1 entry/day | Loads 20 entries per page sorted by fewest moves & time, plus exact rank. |
| **Email OTP Auth** | Send & Verify 6-Digit Email Code | Anonymous session upgraded to verified JWT | Frictionless Guest play on Day 1; optional Email OTP enables cross-device backup. |
| **2-Way Cloud Sync** | Profile & Level Progress Merge | Owner only (anonymous accounts blocked) | Pulls cloud progress, merges by latest time / best stars & uploads in 250-row batches. |
| **Account Deletion** | Instant Erasure Function | Verified account owner only | Permanently removes profile, progress, leaderboard scores, auth user & local tokens. |

> **Resilient Error Handling:** Expired token (**401**) triggers silent refresh + 1 retry • Invalid/forbidden requests (**400 / 403**) purge bad tokens • Missing view (**404**) uses safe fallback • Conflicts (**409**), server errors (**500**) & timeouts show friendly retry screens.

<!--
[⏱ 11:10 – 12:05 | ~55s]

Trên backend Supabase, toàn bộ dữ liệu được bảo vệ bằng Row-Level Security nhiều lớp.
Kho đề Daily bị khóa quyền đọc hoàn toàn từ client để không lộ đề ngày mai, còn bảng đề hằng ngày chỉ trả dữ liệu từ ngày hiện tại trở về trước. Bảng xếp hạng chặn mọi thao tác ghi trực tiếp, bắt buộc điểm số phải đi qua hàm server replay.
Khi người dùng xác thực Email OTP để bật đồng bộ 2 chiều, tiến trình được đối chiếu theo thời gian cập nhật mới nhất hoặc số sao cao hơn và tải lên theo từng lô 250 dòng. Người dùng cũng có quyền xóa vĩnh viễn toàn bộ dữ liệu cá nhân chỉ với một lần chạm.
Cuối cùng, tầng kết nối tự động xử lý các mã lỗi HTTP: tự làm mới token khi gặp lỗi 401 và hiển thị giao diện thử lại thân thiện khi mất mạng.
-->

---
<!-- _class: design-split -->

###### SECTION 1.6 • UI/UX DESIGN SYSTEM (15 PTS)

## Daylight Tactile design: physical warmth, ≤ 2-tap depth, WCAG AAA clarity

- **Shallow Hub-and-Spoke Navigation**

  Centered on the Home screen: reach Campaign or Daily Challenge in **2 taps or fewer**, with 7 clean modal dialogs for Profile, Settings, Help & Win screens.

- **Daylight Tactile Aesthetic (Material 3 & HIG)**

  Warm parchment canvas (`#F4EFE6`), dark asphalt board, and mechanical keycaps that physically depress on tap — paired with ≥ 48dp touch targets, portrait lock & audio/haptics.

- **Inclusive Accessibility by Default**

  **> 12:1** text contrast exceeds WCAG AAA standards; color-blind friendly **↔ / ↕** direction arrows mark every vehicle; fixed-width digits stop counter jitter.

![h:484](images/04_gameplay_hint.png)

<!--
[⏱ 12:05 – 13:00 | ~55s]

Sang Phần 1.6 về Thiết kế UI/UX, bên phải là ảnh chụp thực tế màn hình chơi game khi bật gợi ý đường đi.
Luồng điều hướng đi theo cấu trúc hình sao nông tại màn hình chính: người chơi chỉ mất tối đa 2 chạm để vào Campaign hoặc Daily Challenge, mọi tính năng phụ đều gọn trong 7 hộp thoại modal.
Phong cách Daylight Tactile dùng nền giấy ấm #F4EFE6 kết hợp mặt đường tối tương phản cao và các nút bấm 3D có độ lún vật lý khi chạm, đi cùng âm thanh và rung phản hồi đồng bộ trên kích thước nút đạt chuẩn Material 3 và Apple HIG.
Về khả năng tiếp cận, độ tương phản chữ chính đạt trên 12:1 vượt chuẩn WCAG AAA, trên thân mỗi xe đều có mũi tên ngang dọc giúp người mù màu nhận biết hướng trượt ngay lập tức, và các bộ đếm dùng số cố định độ rộng để không bị rung giật khi thay đổi.
-->

---
<!-- _class: gallery -->

###### SECTION 1.6 • HI-FI PROTOTYPE & UI STATES

## Live Flutter prototype covers all 10 screens and 4 deterministic UI states

![h:280](images/loading_screen.png) ![h:280](images/02_level_select.png) ![h:280](images/03_gameplay_tutorial.png) ![h:280](images/05_win_dialog.png) ![h:280](images/07_leaderboard.png)

### Loading State  •  Level Select (3,379)  •  Guided Tutorial  •  Campaign Win (1–3★)  •  Global Leaderboard

- **Loading State**

  Animated tactile shimmer cards & progress bar while fetching levels, daily boards, or rankings.

- **Empty State**

  Clear guidance & Reload / Refresh buttons when no levels or daily scores exist yet.

- **Error State**

  Friendly offline/error screen with Retry button, plus automatic reload when internet returns.

- **Content State**

  Responsive 6×6 board, frontier auto-scroll, daily review summary & pinned personal rank.

<!--
[⏱ 13:00 – 13:55 | ~55s]

Trên slide là 5 màn hình tiêu biểu trong tổng số 10 màn hình và hộp thoại hi-fi được chụp trực tiếp từ ứng dụng Flutter chạy thật — đóng vai trò luôn là clickable prototype cho việc kiểm thử, loại bỏ hoàn toàn độ lệch giữa bản vẽ và mã nguồn.
Từ trái qua phải là: màn hình chờ tải dữ liệu, lưới chọn 3,379 màn chơi tự cuộn tới màn đang mở, màn hình hướng dẫn Level 1 khóa các xe ngoài luồng, hộp thoại chiến thắng 1 đến 3 sao, và bảng xếp hạng UTC có thẻ thứ hạng cá nhân ghim cố định.
Mọi màn hình phụ thuộc dữ liệu đều xử lý đủ 4 trạng thái Loading, Empty, Error và Content, đặc biệt tự động tải lại ngay khi thiết bị có mạng trở lại.
-->

---
<!-- _class: matrix matrix-rtm -->

###### SECTION 1.7 • TRACEABILITY & QUALITY AUDIT (10 PTS)

## 100% traceability from every requirement to architecture and 16 test suites

| Requirement Group | Use Cases | Screens & Dialogs | System Modules | Automated Verification (16 Suites) |
| :--- | :--- | :--- | :--- | :--- |
| **Campaign Core (FR-01–04)** | UC-01–04 | Loading, Home, Levels, Game, Win | Level Loader, 6×6 Engine, SQLite, Board UI | Board physics, parser, level ordering, game flow & widget tests |
| **Hints, Tutorial & Skip (FR-05–07)** | UC-05–07 | Levels, Game + Hint, Settings | BFS Solver, Isolate Runner, Tutorial Service | Shortest-path solver, Level 1 tutorial & skip policy tests |
| **UTC Daily & Anti-Cheat (FR-08–09)** | UC-08–10 | Daily, Daily Win, Leaderboard | Daily Cache, Supabase RPC, Rank Pagination | Move-replay anti-cheat, leaderboard & write-queue tests |
| **Identity, Sync & Polish (FR-10–11)** | UC-11–13 | Profile, Nickname, Help, Privacy | Identity Service, Secure Storage, Audio/Haptics | OTP sync, account deletion, log scrubbing & Home UI tests |
| **Excluded Scope (FR-12)** | *Excluded* | *None* | *Zero ad SDKs, PvP, or level editor* | Verified via dependency & Android permission audit |
| **Quality & Mobile (NFR-01–06)** | *All flows* | All 10 screens & 7 dialogs | 5-Layer Clean Arch + PostgreSQL RLS | Full 16-suite Flutter & SQLite FFI verification |

> **Quality Audit Passed (7/7 Rubric Criteria):** Unified ID system across all sections, zero hardcoded secrets, 100% code alignment • **AI Tool Declared:** Antigravity (reviewed & verified by Dương Đăng Khoa — 2352551).

<!--
[⏱ 13:55 – 14:40 | ~45s]

Ở Phần 1.7 cuối cùng, ma trận truy vết đảm bảo liên kết hai chiều 100% từ mọi yêu cầu chức năng và phi chức năng qua từng Use Case, màn hình giao diện, phân hệ kiến trúc cho đến 16 bộ kiểm thử tự động trong dự án.
Không có yêu cầu nào bị bỏ sót và cũng không có tính năng thừa ngoài đặc tả, tạo thành mốc nghiệm thu vững chắc cho giai đoạn triển khai ở Assignment 02.
-->

---
<!-- _class: closing -->
<!-- _paginate: false -->
<!-- _header: "" -->
<!-- _footer: "" -->

###### THANK YOU • CO3043 ASSIGNMENT 01

# Ready for Assignment 02 & Live Q&A

- **User-Validated & Ad-Free**

  Grounded in real surveys (N = 10) & interviews (N = 4) with warm 60 FPS tactile design.

- **Offline-First & Cheat-Proof**

  3,379 levels & shortest-path hints locally; server-side move replay in the cloud.

- **100% Spec-to-Code Traceable**

  5-layer Clean Architecture & complete traceability verified across 16 test suites.

> **Dương Đăng Khoa (2352551)**  •  Assignment 01 Specification (v1.0.0)  •  Android & iOS (`com.rushout.game`)

<!--
[⏱ 14:40 – 15:00 | ~20s]

Tổng kết lại, bản đặc tả RushOut đã gắn kết chặt chẽ nhu cầu người dùng thực tế, xử lý offline hiệu năng cao, bảo mật phía máy chủ và tính truy vết 100% xuống mã nguồn. Em xin cảm ơn cô và các bạn đã lắng nghe, rất mong nhận được câu hỏi góp ý từ cô ạ.

==================== Q&A DEFENSE CHEAT-SHEET (FOR INSTRUCTOR QUESTIONS) ====================

1. Hỏi: Tại sao lại chạy BFS Solver trên thiết bị thay vì đặt API trên server?
   Đáp: Thưa cô, 70% người chơi khảo sát chơi khi không có mạng, nên nếu gọi server API thì mất mạng sẽ không dùng được Hint. Hơn nữa, lưới 6×6 chạy BFS trong Dart Isolate với ngưỡng 100,000 trạng thái mất dưới 150ms trên điện thoại, vừa bảo đảm không rớt frame 60 FPS, vừa tiết kiệm hoàn toàn chi phí compute trên server.

2. Hỏi: Làm sao ngăn người chơi sửa JSON gửi số bước giả lên leaderboard?
   Đáp: Thưa cô, client không được phép gửi một con số bước tùy ý, mà bảng xếp hạng cũng chặn hẳn quyền INSERT qua REST API. Client bắt buộc phải gửi mảng toàn bộ lịch sử các bước đi. Hàm PL/pgSQL submit_daily_score trên server sẽ tải bàn cờ gốc theo đúng ngày UTC, tự replay lại từng bước kiểm tra khóa trục, va chạm biên và xác nhận xe A chạm ô thoát, sau đó server tự tính số bước để ghi nhận.

3. Hỏi: Vì sao chọn Cubit và 5-layer Clean Architecture thay vì dùng thẳng Provider gọi SQLite trong UI?
   Đáp: Vì logic bàn cờ và bộ giải BFS cần dùng chung y hệt ở cả Campaign lẫn Daily Challenge. Nhờ đưa chúng vào tầng Domain bằng Pure Dart không phụ thuộc Flutter hay SQLite, em có thể viết unit test chạy trong vài mili-giây và đảm bảo 100% logic vật lý đồng nhất. Còn Cubit giúp giảm boilerplate nhưng vẫn giữ trạng thái bất biến rất dễ test luồng bất đồng bộ.

4. Hỏi: Khi người dùng chơi offline rồi mới bật Cloud Sync (Email OTP), xung đột dữ liệu được xử lý thế nào?
   Đáp: Khi đồng bộ 2 chiều, hệ thống đối chiếu từng màn giữa SQLite cục bộ và dữ liệu trên cloud dựa vào dấu thời gian cập nhật mới nhất và ưu tiên giữ lại số sao cao hơn (hoặc số bước tốt hơn). Các bản ghi thay đổi sẽ được chia thành từng batch 250 dòng để cập nhật an toàn lên máy chủ.
-->
