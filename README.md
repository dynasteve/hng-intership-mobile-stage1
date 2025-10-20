# hngi_mobile_stage1_app

A project for the HNG Internship Mobile Bootcamp for Stage 1. Made in Flutter.
Users can take random 10-question quizzes, review their answers, and view their quiz history — all with support for **light and dark themes** 🌙☀️.

---

## ✨ Features

- 🎯 **10-question quizzes** randomly selected from a pool of 100 questions  
- 📱 **Responsive UI** built with Flutter and Material 3  
- 🔄 **Navigate** between previous and next questions  
- ✅ **View results** instantly after submitting a quiz  
- 🧾 **Quiz history** saved locally using `SharedPreferences`  
- 👀 **Review past quizzes** with both your answers and correct answers  
- 🌙 **Dark mode toggle** (remembers your preference)  
- 🎨 **Polished UI** with Material Design cards and buttons


## ⚙️ Setup Instructions

### 1. Clone the repository
```bash
git clone https://github.com/yourusername/tech_quiz_app.git
cd tech_quiz_app
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Run the app
```bash
flutter run
```

---

## 🧩 How It Works
### Home Screen
Start a new quiz or view your quiz history.
Toggle between light and dark themes.

### Quiz Screen
Displays one question at a time.
Navigate using “Next” and “Previous” buttons.
Submit after the 10th question.

### History Screen
Lists all previous quizzes with score and date.
Tap any quiz to open the Review Screen.

### Review Screen
See all questions, your selected answers, and the correct answers.

---
## 🗂️ Data Example
questions.json
```json
[
  {
    "question": "What does HTTP stand for?",
    "type": "multiple_choice",
    "answers": ["HyperText Transfer Protocol", "Hyper Transfer Text Protocol", "HighText Transfer Protocol", "HyperText Transmission Program"],
    "correct": 0
  },
  {
    "question": "Which language is used to style web pages?",
    "type": "multiple_choice",
    "answers": ["HTML", "JQuery", "CSS", "XML"],
    "correct": 2
  }
]
```
---

## About Me
### Stephen Tosisiye Akande
- 📧 Email: tosisiyesteve@gmail.com
- 🔗 LinkedIn: www.linkedin.com/in/stephen-akande-tos
- 🔗 GitHub: www.github.com/dynasteve