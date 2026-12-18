# Simple Todo App

A two-screen Flutter todo app that demonstrates theming, routing, animation, state management, and navigation.

## Demo

Loom video : https://www.loom.com/share/47b45c5a294a42a9bbfb49e7f63e708c

The video shows: add → mark done → delete with Undo → edit.

## Features

- **Home screen:** add, complete, edit, and delete tasks
- **Edit screen:** rename a task
- **Undo:** a snackbar action restores a deleted task in its original position
- **Light/Dark theme** toggle (Material 3, indigo seed colour)

## How each requirement is met

| Requirement | Implementation |
|---|---|
| Theme setting | Light and dark `ThemeData` (Material 3). The `themeMode` lives in `TodoStore` and is toggled from the app bar. |
| Routing | `go_router` with two routes: `/` and `/edit/:id`. |
| Animation | `AnimatedList` for insert/remove, `AnimatedDefaultTextStyle` for the strike-through, `AnimatedSwitcher` for the theme icon, and a custom slide transition for the edit page. |
| State management | `provider` with a `ChangeNotifier` (`TodoStore`). |
| Navigation | `context.push('/edit/:id')` to open the edit screen and `context.pop()` to return. |

## Project structure

```
lib/
├── main.dart          # App setup, router, themes
├── store.dart         # Todo model and TodoStore (state)
├── home_screen.dart   # Task list screen
└── edit_screen.dart   # Edit task screen
```

## Run it

```
flutter pub get
flutter run -d chrome
```

Requires Flutter 3.x. Dependencies: `go_router`, `provider`.

## AI usage

I used **Claude (Anthropic)** as a coding assistant for this project.

**Where AI helped**
- Generating the code for the screens, the `TodoStore` state class, and the router setup.
- Debugging build errors, such as missing classes and files not connecting to `main.dart`.
- Explaining Flutter tooling and concepts, such as running on Chrome, DevTools, hot reload, and Provider.
- Drafting this README.

**What I did myself**
- Chose the app idea and features to match the assignment requirements.
- Set up the project, ran it, and fixed the setup problems.
- Tested every feature, including add, mark done, delete with Undo, edit, and theme toggle.
- Recorded the demo video and prepared the submission.

**Why I used AI, and how I verified it**
I used AI to speed up boilerplate code and to get unblocked on errors, so I could spend my time understanding how routing, state management, and animation fit together. I did not just paste code. I ran the app, tested the full user flow, and read through the code to understand it. I can explain how it works, including how `notifyListeners()` updates the UI, how `go_router` passes the `:id` to the edit screen, and why `AnimatedList` needs `insertItem` and `removeItem` calls alongside the store updates.
