# Design: Simulation Mode + Remove CSV Export

Date: 2026-04-04

## Overview

Two changes to the Hebrew physics exam app:
1. Remove the CSV export button from the finish screen.
2. Add a "סימולציית מבחן" (exam simulation) button on the lobby screen that runs a timed quiz of 20 randomly-selected questions drawn from all topics.

## Changes

### 1. Remove CSV Export

- Remove the `<button class="btn-large btn-export" onclick="exportResults()">ייצוא CSV 📊</button>` from the finish screen's `.lobby-buttons` div.
- Remove the `.btn-export` CSS rule.
- Remove the `exportResults()` function.

### 2. New file: `exams/all_questions.json`

A flat array of all 60 questions merged from all 8 topic files. Each question keeps its existing fields: `id`, `question_text`, `options`, `correct_option_index`, `preamble`, `image_url`. No new fields needed.

This file is the single source for the simulation — no runtime merging of multiple fetches.

### 3. Lobby button: "סימולציית מבחן 🎯"

Added to the existing `.lobby-buttons` div in the lobby screen, alongside the current three buttons. Uses a new CSS class `btn-simulation` with a teal/dark-green color distinct from existing button colors.

### 4. New function: `startSimulation()`

```
async function startSimulation() {
  1. Set lobby opacity to 0.5 (loading indicator)
  2. fetch('exams/all_questions.json')
  3. shuffleArray(questions).slice(0, 20)
  4. Build currentExamData = { exam_id: 'simulation', title: 'סימולציית מבחן', questions: selected20 }
  5. Set isPracticeMode = false, isWeakMode = false, weakQuestionsMode = false
  6. Set timeRemaining from timer-setting value (same as regular exam)
  7. Reset all per-session state (userAnswers, flaggedQuestions, questionTimes, etc.)
  8. Assign originalIndex to each question (0–19, positional within this session)
  9. Shuffle options per question (existing shuffleArray logic)
  10. Show quiz screen, hide lobby
  11. Start timer, buildNavBar(), loadQuestion()
  // No questionStats update anywhere in the session — simulation is stats-free
}
```

Stats: `questionStats` is never read or written during a simulation session. The finish screen and review mode work as-is (they rely on `currentExamData` and `userAnswers`, not stats).

## What Does NOT Change

- `exams_list.json` — unchanged, simulation is not a listed topic.
- All existing exam flows (startSelectedExam, startRandomExam, startWeakQuestionsMode) — unchanged.
- Finish screen layout (except CSV button removal).
- Review mode, practice mode toggle, timer setting — all unchanged.
- Stats persistence in localStorage — unchanged; simulation simply never writes to it.
