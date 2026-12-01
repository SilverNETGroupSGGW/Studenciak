<div align="center">

[English](README.md) · **Polski**

# Studenciak

**Wirtualny zwierzak, tyle że zamiast zwierzaka jest student.**

Nakarm go, wyśpij, umyj i utrzymaj przy zdrowych zmysłach, gdy próbuje przetrwać studia.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?logo=sqlite&logoColor=white)
![Android](https://img.shields.io/badge/Android-34A853?logo=android&logoColor=white)

<img src="docs/images/readme/kitchen.jpg" width="23%" alt="Student w kuchni w akademiku">
<img src="docs/images/readme/university.jpg" width="23%" alt="Student na kampusie">
<img src="docs/images/readme/outfit.jpg" width="23%" alt="Student w stroju klauna">
<img src="docs/images/readme/sleeping.jpg" width="23%" alt="Student śpiący w ciemnej sypialni">

</div>

## Pomysł

Tamagotchi pokazało, że ludzie chętnie opiekują się stworkiem na ekranie. Studenciak korzysta z tej samej formuły, ale stworka zastępuje kimś, kogo gracze dobrze znają: studentem, który żyje energetykami, terminami i tym, co zostało w lodówce.

Z realiów studiów wynikają zasady gry:

| | Typowy wirtualny zwierzak | Studenciak |
|---|---|---|
| **Potrzeby** | Głód, zabawa, energia, higiena | Do tego stres, kofeina, piwo, waga i wiedza |
| **Świat** | Abstrakcyjny dom | Akademik, sala komputerowa i kampus |
| **Cele** | Utrzymać zwierzaka przy życiu | Zadania dzienne, poziomy, osiągnięcia i szafa pełna ubrań do odblokowania |
| **Zależności** | Każda potrzeba działa osobno | Potrzeby wpływają na siebie, więc wybory mają swoją cenę |

Przykład: energetyk od razu dodaje energii, ale nadmiar kofeiny sprawia, że stres rośnie szybciej. Piwo pomaga się odprężyć, ale po kilku student nie wejdzie na basen i zawali przygotowania do kolokwium.

Gra działa w pełni offline: bez konta i bez serwera, a wszystkie postępy zostają w telefonie. Interfejs jest po polsku.

## Jak się gra

```mermaid
flowchart LR
    A["Graj w minigry"] -->|"monety, XP, wiedza"| B["Kupuj jedzenie i ubrania"]
    B --> C["Dbaj o studenta"]
    C -->|"XP z jedzenia i zadań"| D["Awansuj"]
    D -->|"odblokowuje nowe przedmioty"| B
    C -->|"czas płynie, potrzeby wracają"| A
```

Czas płynie także przy zamkniętej aplikacji. Po powrocie gra oblicza, co działo się pod nieobecność gracza, a lokalne powiadomienia przypominają o studencie, zanim sytuacja wymknie się spod kontroli.

### Pięć pomieszczeń

| Pomieszczenie | Co można tam robić |
|---|---|
| **Kuchnia** | Kupować jedzenie i karmić studenta, przeciągając je do niego |
| **Sypialnia** | Spać, przebierać się, kupować ubrania |
| **Toaleta** | Brać prysznic, namydlając studenta, i korzystać z apteczki |
| **Gierki** | Zarabiać monety i XP, sprawdzać osiągnięcia |
| **Uczelnia** | Odebrać zadanie dnia, pójść na wykład, wykupić korki, popływać |

### Cztery minigry

| <img src="docs/images/readme/tap_game.jpg" width="180" alt="Siatka kolorowych pól i licznik czasu"> | <img src="docs/images/readme/typing_game.jpg" width="180" alt="Fraza do przepisania oraz zdobyte monety i XP"> | <img src="docs/images/readme/lecture.jpg" width="180" alt="Student pod głazem w sali wykładowej"> | <img src="docs/images/readme/pool.jpg" width="180" alt="Student pływający w basenie"> |
|:---:|:---:|:---:|:---:|
| **Klikanie** | **Pisanie na czas** | **Wykład** | **Basen** |
| Zamień całą siatkę na jeden kolor, zanim skończy się czas | Przepisz frazę szybko i bez błędów | Nie daj spaść syzyfowemu głazowi i zdobywaj wiedzę | Utrzymaj się na wodzie, schudnij i popraw sobie humor |

### Po studencie wszystko widać

| <img src="docs/images/readme/eating.jpg" width="180" alt="Student z szeroko otwartymi ustami obok burgera"> | <img src="docs/images/readme/hungry.jpg" width="180" alt="Student, któremu burczy w brzuchu"> | <img src="docs/images/readme/tired.jpg" width="180" alt="Student z workami pod oczami"> |
|:---:|:---:|:---:|
| **Karmiony** | **Głodny** | **Zmęczony** |
| <img src="docs/images/readme/dirty.jpg" width="180" alt="Student ubrudzony od stóp do głów"> | <img src="docs/images/readme/caffeinated.jpg" width="180" alt="Student z szeroko otwartymi oczami"> | <img src="docs/images/readme/drunk.jpg" width="180" alt="Student z rumieńcami na twarzy"> |
| **Brudny** | **Po kofeinie** | **Pijany** |

Stan studenta da się odczytać bez patrzenia na liczby. Głód jest animowany, silny stres sprawia, że student się trzęsie, a na widok podanego jedzenia otwiera usta. Stany nakładają się na siebie, a na wierzchu zawsze widać wybrany strój.

### Po co wracać do gry

- **Zadania dzienne:** przygotuj się do kolokwium, zarób pieniądze, zadbaj o higienę albo ciesz się dniem wolnym. Wykonane zadanie daje XP i zeruje stres, a niewykonane go zwiększa.
- **Osiągnięcia:** 10 osiągnięć w 5 kategoriach, większość z kilkoma progami i wszystkie z paskiem postępu.
- **Poziomy:** każdy kolejny wymaga więcej XP, a wyższe odblokowują nowe przedmioty.
- **Szafa:** sześć miejsc na ubrania, od czapki po buty.

| <img src="docs/images/readme/daily_task.jpg" width="330" alt="Zadanie dnia: utrzymaj poziom obkucia powyżej 60 i wypij najwyżej 2 piwa"> | <img src="docs/images/readme/achievements.jpg" width="330" alt="Osiągnięcia z kategorii Ekonomia z paskami postępu"> |
|:---:|:---:|
| Zadanie dnia: zbliża się kolokwium | Postęp osiągnięć |

## Od strony technicznej

| Obszar | Rozwiązanie |
|---|---|
| **Aplikacja** | Flutter i Dart, stan obsługiwany przez wbudowane we Fluttera `ChangeNotifier` i `ListenableBuilder` |
| **Zapis danych** | SQLite przez `sqflite`, schemat bazy w wersji 18 z migracjami istniejących zapisów |
| **Czas** | Potrzeby są wyliczane z upływu czasu, więc nie trzeba usługi działającej w tle |
| **Postać** | Przezroczyste warstwy grafik nastroju, stanu i ubrań, składane w trakcie działania |
| **Minigry z fizyką** | Własne pętle gry oparte na `Ticker` z Fluttera, bez silnika gier |
| **Powiadomienia** | Planowane na urządzeniu przez `flutter_local_notifications` |
| **Dźwięk** | Efekty dźwiękowe przez `audioplayers` |

Kod jest podzielony na warstwy, a zależności są przekazywane przez konstruktory, dzięki czemu zasady gry można testować bez urządzenia:

```mermaid
flowchart LR
    UI["Ekrany i widżety"] --> C["Kontrolery<br/>zasady gry i stan"]
    C --> R["Repozytoria"]
    R --> DB[("SQLite")]
    C --> N["Powiadomienia"]
```

### Jakość

- **Ponad 120 zaliczonych testów** obejmuje zasady gry, minigry, sklep, osiągnięcia, powiadomienia i zapis, w tym aktualizację z pierwszej wersji bazy danych. Trzy kolejne są pominięte i opisują znane błędy.
- **Ciągła integracja (CI)** sprawdza formatowanie, analizę statyczną i testy przy każdym pull requeście.
- **Automatyczne wydania** tworzą z wydania na GitHubie podpisane paczki na Androida, z możliwością publikacji w testach otwartych i produkcji w Google Play.

### Platformy

Główną platformą jest Android. Repozytorium zawiera też projekt na iOS, który nie jest jeszcze przygotowany do wydania.

## Plany rozwoju

- **Zawartość:** więcej jedzenia, ubrań, pomieszczeń i minigier, np. biblioteka
- **Cel długoterminowy:** cały semestr zakończony sesją egzaminacyjną
- **Balans:** ekonomia dopracowana na podstawie testów z graczami
- **Zasięg:** wersja angielska, a później opcjonalny zapis w chmurze i rankingi znajomych

## Uruchomienie lokalne

Zainstaluj [Fluttera](https://docs.flutter.dev/install/quick), podłącz urządzenie z Androidem lub uruchom emulator, a następnie w głównym katalogu repozytorium wpisz:

```bash
flutter pub get
flutter run
```

Pełną konfigurację, sprawdzanie pull requestów i wydania opisuje [przewodnik dla programistów](docs/DEVELOPMENT.md) (po angielsku).

## Zespół

Anna Stanisławska · Szymon Jędrzejczak · Mateusz Pszczółkowski

Projekt rozwijany od sierpnia 2026. Dźwięki i ikony innych autorów są wymienione w [informacjach o autorach](CREDITS.md).
