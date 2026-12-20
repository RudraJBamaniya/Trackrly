# Trackrly

A single-file gamified study planner, task manager, weekly timetable, exam preparation tracker, and Pomodoro focus workspace that runs directly in the browser with local persistence.

## Features

- **Overview Dashboard**
  - Highlighted top study note banner with rotating quotes
  - Key metrics: Open tasks, Completed today, Current streak, Total XP
  - Quick view of today's and upcoming tasks with inline completion
  - Nearest exam countdown and syllabus mastery snapshot
  - Built-in Pomodoro focus chronometer synced with the Exam Prep view

- **Gamified Task Management**
  - Full CRUD (add, edit, delete, mark complete/incomplete)
  - Categories (`Study`, `Assignment`, `Exam Prep`, `Personal`), priorities (`Low`, `Medium`, `High`), due dates/times, and notes
  - **Daily recurring tasks:** toggle **Repeat daily** on any task to automatically reset it each new calendar day
  - Filters by category, priority, `Daily`, search, and sorting (due date, priority, newest)
  - XP rewards by priority (`Low` = +10 XP, `Medium` = +25 XP, `High` = +50 XP), Levels 1–50, daily streak counter, and optional confetti & Web Audio chimes

- **Weekly Timetable**
  - Monday–Sunday time-block grid (`6:00 AM` to `11:00 PM`) in 30-minute slots
  - Color-coded block types: `Lecture`, `Deep Work`, `Revision`, `Assignment`, and `Rest/Break`
  - Click any empty slot to add a block, or click an existing block to edit/delete it

- **Exam Preparation Hub**
  - Exam cards with automatic days-left countdown badges
  - Per-exam syllabus checklists with inline add/remove topics and mastery progress bars (`+15 XP` per topic checked)
  - Synced sprint Pomodoro timer

- **Progress Analytics**
  - Daily, Weekly, and Monthly views
  - Animated SVG completion rate ring
  - Combo chart (tasks completed bars + XP earned line) via Chart.js
  - Category breakdown table with progress bars

- **Themes & Settings**
  - Balanced **Dusk** (soft slate dark), **Linen** (low-glare warm stone light), and **System** themes
  - Four customizable accent palettes: `Copper`, `Sage`, `Cobalt`, and `Terracotta`
  - Editable display name and avatar initials
  - Configurable Pomodoro intervals (Focus / Short break / Long break)
  - Toggles for sound effects, celebrations, compact density, and reduced motion
  - Local data backup: **Export JSON**, **Import JSON**, **Load sample data**, and **Start fresh**

- **New User Onboarding**
  - First-time visitors get a setup modal to enter their name and either **Start fresh** (empty workspace at Level 1) or **Use sample data** (pre-loaded demo tasks, schedule, and exams).

## Getting Started

### Option 1: Double-click launcher (Windows)
Run **`start.cmd`**.
- If **Node.js** is installed, it starts a local server at `http://127.0.0.1:4173/index.html` and opens it in your default browser.
- If Node.js is not available on `PATH`, it falls back to opening `index.html` directly.
- Press `Ctrl+C` in the terminal window to stop the local server.

### Option 2: Open directly
Open **`index.html`** in any modern browser. No build step or installation is required.

> Note: Trackrly loads Tailwind CSS, Lucide Icons, Chart.js, canvas-confetti, and Google Fonts (`DM Sans`, `JetBrains Mono`) from CDNs, so an internet connection is recommended on first load.

## Data Storage & Privacy

All tasks, schedules, exams, XP, streaks, and settings are stored locally in your browser's `localStorage` — no account or backend server is required. You can export/import JSON backups anytime in **Settings → Local data**.

## Keyboard Shortcuts

- `N` — Open the **New task** modal (when not typing in an input)
- `Esc` — Close any open modal

## Tech Stack

- Single-file HTML / CSS / vanilla JavaScript (`index.html`)
- Tailwind CSS (CDN)
- Lucide Icons (CDN)
- Chart.js (CDN)
- canvas-confetti (CDN)
- Web Audio API for chimes
- Browser `localStorage`
