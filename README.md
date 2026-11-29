# Flutter Provider & Selector State Management

A practical Flutter application demonstrating efficient state management and performance optimization using the **Provider** package.

## Key Features & Concepts Covered
* **ChangeNotifier & ChangeNotifierProvider:** Managing and exposing reactive application state cleanly across the widget tree.
* **Granular UI Rebuilds with `Selector`:** Isolating widget rebuilds so only the specific `Text` widget tied to a changed property updates (e.g., updating a counter without rebuilding an unrelated message widget).
* **Action Triggering with `context.read`:** Dispatching state mutations (`increment`, `decrement`, and `changeMessage`) from button callbacks without causing unnecessary listener rebuilds.

## Tech Stack
* **Framework:** Flutter & Dart
* **State Management:** `provider`
