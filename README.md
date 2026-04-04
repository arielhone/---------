# האם החתול חי או מת? — מערכת תרגול לבחינות פיזיקה

אפליקציית Single-Page לתרגול שאלות בחינה בקורס פיזיקה מודרנית. כתובה בעברית, פועלת ב-RTL, ללא תלויות חיצוניות.

## הפעלה

פתח את `index.html` ישירות בדפדפן.

> לטעינה נכונה של קבצי JSON (דרך `fetch()`), מומלץ להפעיל דרך שרת סטטי מקומי — לדוגמה, תוסף **Live Server** של VS Code.

## נושאי הקורס

| קובץ | נושא |
|------|------|
| `topic_01_classical.json` | פיזיקה קלאסית ומבוא |
| `topic_02a_blackbody.json` | קרינת גוף שחור |
| `topic_02b_photoelectric.json` | אפקט פוטו-אלקטרי ודואליות |
| `topic_03a_qm.json` | מכניקת הקוונטים — חלק א' |
| `topic_03b_qm.json` | מכניקת הקוונטים — חלק ב' |
| `topic_04a_special_rel.json` | יחסות פרטית — חלק א' |
| `topic_04b_special_rel.json` | יחסות פרטית — חלק ב' |
| `topic_05_general_rel.json` | יחסות כללית וקוסמולוגיה |

## מבנה הפרויקט

```
index.html          # כל הלוגיקה, הסגנון, והתצוגה — ללא build system
exams_list.json     # קטלוג הבחינות
exams/              # קבצי שאלות לפי נושא (JSON)
docs/               # תיעוד נוסף
```

כל הלוגיקה נמצאת ב-`index.html` כ-inline `<style>` ו-`<script>`. הקבצים `style.css` ו-`script.js` הם stubs ריקים.

## זרימת המסכים

**לובי** ← בחירת בחינה ← **חידון** ← **סיום** ← (אופציונלי) **מצב סקירה**

## פורמט שאלה

```json
{
  "id": "q1",
  "preamble": "",
  "question_text": "...",
  "options": ["תשובה א", "תשובה ב", "תשובה ג", "תשובה ד"],
  "correct_option_index": 0,
  "image_url": null
}
```

## הוספת בחינה חדשה

1. צור `exams/questions_N.json` לפי הפורמט לעיל.
2. הוסף רשומה ל-`exams_list.json`:
   ```json
   { "id": "topicN", "title": "שם הנושא", "file_path": "exams/questions_N.json" }
   ```

## מאפיינים

- **מצב תרגול** — משוב מיידי לאחר כל תשובה
- **מצב סימולציה** — ממשק בחינה מלאה ללא רמזים
- **מצב סקירה** — עיון בתשובות לאחר סיום
- **סטטיסטיקות** — מעקב שגיאות ל-localStorage לפי שאלה
- **נוסחאות LaTeX** — רינדור אוטומטי דרך MathJax 3
- **ערכת צבעים** — תמיכה ב-Light/Dark mode
- **RTL מלא** — ממשק עברי

## טכנולוגיות

Vanilla HTML/CSS/JS · MathJax 3 (CDN) · localStorage · ללא framework · ללא package manager
