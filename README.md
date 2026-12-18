# Simple Todo App

A two-screen Flutter todo app that demonstrates theming, routing, animation, state management, and navigation.

## Demo

Loom video (1 min):https://www.loom.com/share/50201b580e8d4f768b3623fdeadc7b53

The video shows: add → mark done → delete with Undo → edit.

## Screens

### 1. Todo List (`/`)
- Shows all todos with a title, a checkbox, and the due date (if set)
- Tapping the checkbox marks a todo done or not done (done todos are struck through)
- Tapping a todo opens its detail screen
- A delete icon removes a todo, with an **Undo** snackbar
- A **+** button opens the detail screen for a new todo
- Empty state: a short message and an "Add your first todo" button

### 2. Todo Detail (`/todo/:id` and `/todo/new`)
- Fields: title (required), note (optional), due date (optional, uses `showDatePicker`)
- **Save** returns to the list and is disabled while the title is empty
- Existing todos have a **Delete** button
- An id that doesn't exist shows "Todo not found"

## How each requirement is met

| Requirement | Implementation |
|---|---|
| Theme setting | Light and dark Material 3 `ThemeData`. `themeMode` lives in `TodoStore` and is toggled from the app bar. |
| Routing | `go_router` with `/`, `/todo/new`, and `/todo/:id`. |
| Animation | Fade/slide-in of list items, `AnimatedDefaultTextStyle` for the strike-through, `AnimatedSwitcher` for the theme icon, and a custom slide transition between screens. |
| State management | `provider` with a `ChangeNotifier` (`TodoStore`). |
| Navigation | `context.push()` to open the detail screen and `context.pop()` to return. |

## Project structure

```
lib/
├── main.dart            # App setup, router, themes
├── store.dart           # Todo model and TodoStore (state)
├── home_screen.dart     # Todo list screen
└── detail_screen.dart   # Add / edit / delete screen
```

## Run it

```
flutter pub get
flutter run -d chrome
```

Dependencies: `go_router`, `provider`.

## AI usage

I used **Claude (Anthropic)** as a coding assistant for this project.

**Where AI helped**
- Generating the code for the screens, the `TodoStore` state class, and the router setup.
- Debugging build errors, such as missing classes and old files not matching the new code.
- Explaining Flutter tooling and concepts such as hot reload, DevTools, and Provider.
- Drafting this README.

**What I did myself**
- Set up the Flutter project and ran it on Chrome.
- Worked through the setup and build errors until the app ran.
- Tested every feature: add, mark done, open detail, due date, delete with Undo, edit, empty state, theme toggle, and an invalid id.
- Recorded the demo video and prepared the submission.

**Why I used AI, and how I verified it**
I used AI to speed up boilerplate and to get unblocked on errors, so I could focus on understanding how routing, state management, and animation fit together. I did not just paste code. I ran the app, tested the full user flow against the spec, and read through the code. I can explain how it works, including how `notifyListeners()` updates the UI, how `go_router` passes the `:id` to the detail screen, and why `/todo/new` is declared before `/todo/:id`.
