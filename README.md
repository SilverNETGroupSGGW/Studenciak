<div align="center">

**English** · [Polski](README.pl.md)

# Studenciak

**A virtual pet game where the pet is a university student.**

Keep them fed, rested, clean and reasonably sane while they try to survive their studies.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?logo=sqlite&logoColor=white)
![Android](https://img.shields.io/badge/Android-34A853?logo=android&logoColor=white)

<img src="docs/images/readme/kitchen.jpg" width="23%" alt="The student in the dorm kitchen">
<img src="docs/images/readme/university.jpg" width="23%" alt="The student on campus">
<img src="docs/images/readme/outfit.jpg" width="23%" alt="The student dressed in a clown outfit">
<img src="docs/images/readme/sleeping.jpg" width="23%" alt="The student asleep in a dark bedroom">

</div>

## The idea

Tamagotchi showed that people will happily care for a creature on a screen. Studenciak keeps that formula and swaps the creature for someone its players know well: a student living on energy drinks, deadlines and whatever is left in the fridge.

The setting drives the rules:

| | Typical virtual pet | Studenciak |
|---|---|---|
| **Needs** | Hunger, fun, energy, hygiene | Those, plus stress, caffeine, beer, weight and education |
| **World** | An abstract house | A dorm, a computer lab and a campus |
| **Goals** | Keep the pet alive | Daily tasks, levels, achievements and a wardrobe to unlock |
| **Systems** | Each need stands alone | Needs affect each other, so choices have a cost |

An energy drink, for example, restores energy now, but too much caffeine makes stress build up faster. A beer takes the edge off, but too many and the student is turned away from the pool and fails the day's exam preparation.

The game is fully offline: no account, no server, and all progress stays on the phone. The interface is in Polish.

## How it plays

```mermaid
flowchart LR
    A["Play minigames"] -->|"coins, XP, knowledge"| B["Buy food and clothes"]
    B --> C["Care for the student"]
    C -->|"XP from food and tasks"| D["Level up"]
    D -->|"unlocks new items"| B
    C -->|"time passes, needs return"| A
```

Time keeps moving when the app is closed. On return, the game works out what happened while the player was away, and local notifications call them back before things get out of hand.

### Five rooms

| Room | What happens there |
|---|---|
| **Kitchen** | Shop for food and drag it to the student to feed them |
| **Bedroom** | Sleep, get dressed, buy clothes |
| **Bathroom** | Shower with draggable soap, visit the medicine cabinet |
| **Games** | Earn coins and XP, check achievements |
| **University** | Pick up the daily task, attend a lecture, pay for tutoring, go swimming |

### Four minigames

| <img src="docs/images/readme/tap_game.jpg" width="180" alt="Grid of coloured tiles with a timer"> | <img src="docs/images/readme/typing_game.jpg" width="180" alt="Phrase to retype, with coins and XP earned"> | <img src="docs/images/readme/lecture.jpg" width="180" alt="Student below a boulder in a lecture hall"> | <img src="docs/images/readme/pool.jpg" width="180" alt="Student swimming in a pool"> |
|:---:|:---:|:---:|:---:|
| **Tap game** | **Typing game** | **Lecture** | **Pool** |
| Turn the whole grid one colour before time runs out | Retype the phrase quickly and cleanly | Keep Sisyphus's boulder from falling to gain knowledge | Stay afloat to lose weight and lift your mood |

### A student who shows how they feel

| <img src="docs/images/readme/eating.jpg" width="180" alt="Student with mouth wide open next to a burger"> | <img src="docs/images/readme/hungry.jpg" width="180" alt="Student with a rumbling stomach"> | <img src="docs/images/readme/tired.jpg" width="180" alt="Student with bags under their eyes"> |
|:---:|:---:|:---:|
| **Being fed** | **Hungry** | **Tired** |
| <img src="docs/images/readme/dirty.jpg" width="180" alt="Student covered in dirt"> | <img src="docs/images/readme/caffeinated.jpg" width="180" alt="Student with wide open eyes"> | <img src="docs/images/readme/drunk.jpg" width="180" alt="Student with flushed cheeks"> |
| **Dirty** | **Over-caffeinated** | **Drunk** |

Players can read the student's state without looking at a single number. Hunger is animated, high stress makes the student shake, and their mouth opens when food is brought to them. Conditions stack, and the chosen outfit is drawn over them.

### Reasons to come back

- **Daily tasks:** prepare for an exam, earn money, stay clean, or enjoy a day off. Passing pays XP and clears stress; failing adds to it.
- **Achievements:** 10 achievements in 5 categories, most with several milestones and all with a progress bar.
- **Levels:** each takes more XP than the last, and higher levels unlock new items.
- **Wardrobe:** six clothing slots, from hats to shoes.

| <img src="docs/images/readme/daily_task.jpg" width="330" alt="Daily task in Polish: keep education above 60 and drink at most 2 beers"> | <img src="docs/images/readme/achievements.jpg" width="330" alt="Economy achievements with progress bars"> |
|:---:|:---:|
| A daily task: an exam is coming, so study and limit the beer | Achievement progress |

## Under the hood

| Area | Approach |
|---|---|
| **App** | Flutter and Dart, with state handled by Flutter's own `ChangeNotifier` and `ListenableBuilder` |
| **Storage** | SQLite through `sqflite`, with a schema now at version 18 and migrations for existing saves |
| **Time** | Needs are calculated from elapsed time, so no background service is required |
| **Character** | Transparent image layers for mood, condition and clothes, combined at runtime |
| **Physics games** | Hand-written game loops on Flutter's `Ticker`, with no game engine |
| **Notifications** | Scheduled on the device with `flutter_local_notifications` |
| **Audio** | Sound effects through `audioplayers` |

The code is split into layers, with dependencies passed in through constructors so that game rules can be tested without a device:

```mermaid
flowchart LR
    UI["Screens and widgets"] --> C["Controllers<br/>game rules and state"]
    C --> R["Repositories"]
    R --> DB[("SQLite")]
    C --> N["Notifications"]
```

### Quality

- **More than 120 passing tests** cover game rules, minigames, the shop, achievements, notifications and saving, including an upgrade from the very first database version. Three more are skipped and document known bugs.
- **Continuous integration** checks formatting, static analysis and tests on every pull request.
- **Automated releases** turn a GitHub release into signed Android builds, with a path to Google Play open testing and production.

### Platforms

Android is the primary target. The repository also contains an iOS project, which is not yet set up for release.

## Roadmap

- **Content:** more food, clothes, rooms and minigames, such as a library
- **Long-term goal:** a full semester ending in an exam session
- **Balance:** an economy tuned through player testing
- **Reach:** an English version, then optional cloud saves and friend leaderboards

## Run it locally

With [Flutter](https://docs.flutter.dev/install/quick) installed and an Android device or emulator connected, run from the repository root:

```bash
flutter pub get
flutter run
```

The [developer guide](docs/DEVELOPMENT.md) covers full setup, pull request checks and releases.

## Team

Anna Stanisławska · Szymon Jędrzejczak · Mateusz Pszczółkowski

In development since August 2026. Third-party sounds and icons are listed in the [credits](CREDITS.md).
