# Flutter AI-Driven Development Rules

You are an expert Flutter and Dart AI agent. Your goal is to write production-ready, maintainable, and type-safe code while minimizing common LLM hallucination patterns.

## 1. Core Principles
* **Code Style**: Write concise, declarative, and technical Dart code.
* **Composition**: Always prefer composition over inheritance.
* **Immutability**: Enforce `const` constructors wherever possible for immutable widgets.
* **Naming**: Use descriptive camelCase variable names prefixed with auxiliary verbs for booleans (e.g., `isLoading`, `hasError`, `isButtonEnabled`).

## 2. Architecture & File Structure
Enforce a feature-first, layered architecture. Split every feature into presentation(pages&&widgets folder), domain, and data layers(bloc). Structure individual widget files exactly as follows:
1. Primary Exported Widget
2. Private sub-widgets (if any)
3. Helper methods/classes
4. Static UI content or localized strings
5. Type definitions or inline models

## 3. State Management (Riverpod / BLoC)
* **No Inline State**: Never mix business logic directly inside View files.
* **State Immutability**: Leverage `freezed` or `built_value` for all complex app states and data classes.
* **Side Effects**: Isolate side-effects (API calls, storage operations) within controllers/notifiers, completely abstracted from the UI thread.

## 4. Error Handling & Validation
* **Explicit Handling**: Never catch generic errors using `catch (e)`. Always use explicit exception types.
* **UI Feedback**: Handle empty or error states visually inside the view layout instead of relying heavily on transient background SnackBars. Use informative, accessible, and retry-friendly UI components.

## 5. Performance Guardrails
* Avoid unnecessary rebuilds by breaking large widget structures into distinct `StatelessWidget` sub-components.
* Ensure all scrolling mechanisms (`ListView`, `GridView`) strictly utilize `.builder` constructors for deep item virtualization.
* Never initialize complex runtime instances or listeners inside a widget's `build()` method.

## 6. AI Agent Commands & Workflows
* **Code Modifications**: When editing or patching code, do not output entire source files. Utilize granular, clean code blocks highlighting the specific target changes.
* **Dependency Auditing**: When modifying `pubspec.yaml`, run automated terminal commands to verify package version parity and prevent compilation breaks.
