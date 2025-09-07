# 🎯 MasterMind (Swift CLI Game)

A command‑line implementation of the **Mastermind** game in Swift, powered by a remote HTTP API at [mastermind.darkube.app](https://mastermind.darkube.app).  
The game starts a new Mastermind session with the API, allows the player to input guesses, and responds with hints (`black` and `white`) until the correct combination is found.

---

## 📂 Project Structure

```
.
├── Package.swift                  # Swift Package Manager manifest
└── Sources
    ├── GameCore
    │   └── Game.swift              # Game logic and API communication
    ├── MasterMind
    │   └── main.swift              # CLI entry point
    └── Tests
        └── MasterMindTests.swift   # Placeholder for unit tests
```

---

## 🚀 Features
- **Start a new Mastermind game** via API (`POST /game`).
- **Send guesses** and get feedback (`POST /guess`).
- **Black hints** → correct number & position.
- **White hints** → correct number but wrong position.
- **Quit anytime** by typing `quit`.

---

## ⚙️ Requirements
- Swift **6.1** or later
- Internet connection (game communicates with `https://mastermind.darkube.app`)

---

## 📦 Installation

Clone the repository:

```bash
git clone https://github.com/yourusername/mastermind-swift.git
cd mastermind-swift
```

Build with Swift Package Manager:

```bash
swift build
```

---

## 🕹️ Running the Game

From the project root:

```bash
swift run MasterMind
```

You’ll see:

```
New Mastermind game started!
Enter your guesses (type 'quit' to exit):
```

Type a guess (4‑digit code):

```
1234
Black (correct position): 1, White (wrong position): 2
```

Keep guessing until:

```
You cracked it! Game won!
```

---

## 🧩 Game Rules

- The code is **4 digits** long.
- **Black** → number & position correct.
- **White** → number correct, but position wrong.
- You win when `black == 4`.

---

## 🛠 Technical Details

- **GameCore** module handles:
  - Starting a game (`Game.start()`).
  - Sending guesses (`Game.guess()`).
  - Reading API responses (`GuessResult`).
- Uses:
  - `URLSession` for networking.
  - `Codable` for JSON (de)serialization.
  - `async/await` concurrency.
- Centralized error handling with:
  - `APIError`
  - `GameError`

---

## 📌 Example Session

```
New Mastermind game started!
Enter your guesses (type 'quit' to exit):
>>> 5678
Black (correct position): 0, White (wrong position): 2
>>> 1234
Black (correct position): 2, White (wrong position): 1
>>> 4321
Black (correct position): 4, White (wrong position): 0
You cracked it! Game won!
```

---

## 🧪 Tests
Currently, tests are scaffolded in:
```
Sources/Tests/MasterMindTests.swift
```
You can extend these to:
- Validate API start.
- Check response parsing.
- Mock networking for offline play.

---

## 📄 License
MIT License — free to use, modify, and share.

---

💡 **Tip:** Since the logic is decoupled from the CLI frontend, you can easily reuse `GameCore` in a SwiftUI, Vapor, or iOS project.

---

If you want, I can also **add some nice ASCII art logo** at the top of this README so it feels like a retro terminal game.  
That would really make this stand out on GitHub.