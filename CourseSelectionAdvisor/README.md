# Course Selection Advisor - Documentation

## Overview

This project is an interactive academic career advisor that collects a student's KCSE subject marks and preferences, then uses an LLM (Large Language Model) to provide career guidance, aggregate points, and suggest suitable courses and universities in Kenya.

---

## File Structure

- **gradecheck.jac**: Defines the main objects, methods, and LLM integration.
- **gradecheck.impl.jac**: Implements the logic for collecting marks, preferences, and interacting with the LLM.

---

## How It Works

### 1. gradecheck.jac

- **Imports LLM Model**: Uses a Gemini model for generating guidance.
- **Defines Objects**:
  - `Exam`: Base object with `student_data` and a method `checkMarks`.
  - `GetYourMarks`: Inherits from `Exam`, adds initialization, overrides `checkMarks`, and defines `process_data`.
- **LLM Function**:
  - `give_grade_response(student_data: dict) -> str by llm()`: Sends student data to the LLM for processing.
- **Entry Point**:
  - Instantiates `GetYourMarks` and calls `checkMarks()` to start the process.

### 2. gradecheck.impl.jac

- **Exam.checkMarks**: Raises a `NotImplementedError` (to be overridden).
- **GetYourMarks.init**: Initializes an empty `student_data` dictionary.
- **GetYourMarks.checkMarks**:
  - Prompts the user to enter marks for key KCSE subjects.
  - Asks a series of preference questions (sciences, arts, teaching, business, study abroad, community service).
  - Stores marks and preferences in `student_data`.
  - Calls `process_data` to send the data to the LLM.
- **GetYourMarks.process_data**:
  - Notifies the user that data is being sent to the LLM.
  - Calls `give_grade_response` and prints the LLM's response.

---

## Usage Instructions

1. **Run the Application**: The entry point will prompt you to enter your KCSE marks and answer preference questions.
2. **Review Guidance**: The LLM will compute aggregate points, suggest career paths, and list possible Kenyan universities and courses based on your input.

---

## Customization

- **Subjects**: You can modify the `subjects` list in `GetYourMarks.checkMarks` to match your curriculum.
- **Preference Questions**: Add or edit questions in the `preferences` dictionary as needed.
- **LLM Model**: Change the model in `gradecheck.jac` if you want to use a different LLM.

---



## Implementation Notes

- All user input is collected via the console.
- The LLM handles aggregation and guidance logic.
- The system is modular and can be extended with more features or questions.

---
