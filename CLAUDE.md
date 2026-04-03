# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Running the App

No build system or dependencies. Open `index.html` directly in a browser, or use a local static file server (e.g. VS Code Live Server extension) for proper `fetch()` behavior when loading exam JSON files.

## Project Overview

A Hebrew-language interactive exam practice system for "האם החתול חי או מת" (Random Signals and Noise). Single-page application using vanilla HTML/CSS/JS — no frameworks, no transpilation, no package manager.

## Architecture

All application logic lives in `index.html` as inline `<style>` and `<script>` tags. The `style.css` and `script.js` files are empty stubs.

**Screen flow**: Lobby → Quiz → Finish → (optional) Review mode. Screens are toggled via `display: none/block` on three top-level divs: `#lobby-screen`, `#quiz-screen`, `#finish-screen`.

**Exam data**:
- `exams_list.json` — catalog with `{id, title, file_path}` entries
- `exams/questions_N.json` — question arrays with fields: `id`, `question_text`, `options[]`, `correct_option_index`, `preamble`, `image_url`

**Key global state** (all in `index.html` script):
- `currentExamData`, `currentQuestionIndex` — active quiz state
- `userAnswers` (object), `flaggedQuestions` (Set) — per-session answer tracking
- `questionTimes` — time spent per question index
- `questionStats` — persisted per-exam question stats (wrong/correct counts)
- `isPracticeMode`, `isReviewMode` — mode flags

**localStorage keys**: `theme`, `soundEnabled`, `examsScores`, `questionStats`

## Adding New Exams

1. Create `exams/questions_N.json` following the existing format (see any existing file).
2. Add an entry to `exams_list.json`.

## Math Rendering

MathJax 3 is loaded from CDN. LaTeX in question text and options is rendered automatically. After dynamically updating question content, call `MathJax.typesetPromise()` if needed.

## RTL / Hebrew Notes

The app is fully RTL (`dir="rtl"`). CSS uses `text-align: right` throughout. Keep this in mind when adding UI elements or layout changes.
