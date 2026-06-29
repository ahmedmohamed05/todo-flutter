# Todo App Review and Improvement Report

## Summary
The todo app was partially built and did not yet support the core flows that a todo experience needs: creating tasks, toggling completion, deleting tasks, and switching categories. The UI also had some structural issues that made it brittle under real interaction.

## What was wrong
1. The task model was not connected to the UI in a reliable way.
   - Tasks could not be toggled or deleted from the screen because the data layer and the widgets were using disconnected logic.
   - The previous implementation used methods like `check()` and `uncheck()` that were not aligned with the actual widget state.

2. The form page did not submit anything.
   - The new task screen rendered a form but had no real save action, so adding tasks was effectively non-functional.
   - It also did not let the user choose a category, which prevented the app from supporting the main product flow.

3. The home screen was not managing shared state properly.
   - Category selection and task updates were not reflected back into the main screen in a clean, maintainable way.
   - The previous implementation rendered a list of categories directly without a single source of truth for the active selection.

4. The UI structure could be improved for maintainability.
   - Some widgets used `StatefulWidget` where the state was not really necessary.
   - The previous progress summary could overflow on smaller screens, which made the app feel less polished.

## What changed
- Implemented real task management in the shared data model:
  - Added proper task creation, completion toggling, and deletion support.
  - Fixed the category assignment bug so tasks are stored under the correct category.

- Wired the home screen to the data model:
  - Category chips now update the active category view.
  - Task completion and deletion now update the screen immediately.
  - Summary statistics now recalculate from the current tasks.

- Made the new task screen fully functional:
  - Added a working form submission flow.
  - Added category selection so a new task can be created in the desired category.
  - Added due date support through the date picker.

- Improved the UI widgets:
  - Switched to more appropriate widgets such as `ChoiceChip` and `ListTile` for the task experience.
  - Replaced fragile layout patterns with a more responsive structure.
  - Made the progress summary wrap and fit better on smaller screens.

## Why the new solution is better
- It follows a cleaner architecture by keeping task state in one place and letting the UI react to it.
- It is easier to maintain because the responsibilities are clearer: the model owns task behavior, and the screen owns display and user interaction.
- The UI is more robust because the widgets are more semantic and better suited to the task list use case.
- The app now behaves like a real todo app instead of a static demo.

## Verification
A regression widget test was added and executed successfully with:

```bash
flutter test
```

Result: all tests passed.
