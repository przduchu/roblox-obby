# roblox-obby

Lobby + obby (Rojo / Roblox Studio). Motywy **Spark** i **NeonIdol**.

## Słowa kluczowe

Roblox, Roblox Studio, Rojo, Luau, obby, obstacle course, parkour, lobby, gra Roblox, Roblox game, Pikachu, K-Pop Demon Hunters, K-Pop, Demon Hunters, Spark, NeonIdol, selene, DataStore, multiplayer, HUD, theme, difficulty, katalog trudności, motyw, towarzysz, companion, gang of four, GoF.

Architektura: **GoF, zero flip-flagów**. Nowy wariant = nowy plik + `catalog:register`, bez `if theme ==` / `switch difficulty` w rdzeniu.

## Wzorce

| Wzorzec | Gdzie |
|---|---|
| Strategy | `shared/difficulties/*`, `shared/themes/*`, `client/companions/*` |
| Abstract Factory | `DifficultyCatalog`, `ThemeCatalog` (rodzina produktów) |
| Factory Method | `Catalog`, `shop/items/*`, `track/pieces/*`, `persistence/PersistenceFactory` |
| Chain of Responsibility | `track/PieceSelector`, `services/ObstacleService` |
| Command | `commands/PurchaseCommand`, `ChangeDifficultyCommand`, `SelectThemeCommand` |
| Observer | `GameEvents` (DifficultyChanged, ThemeChanged, Purchase*) |
| Template Method | `lobby/LobbyBuilder.build` |
| Bridge | DataStore vs Session (`persistence/*`) |
| Null Object | `client/companions/Null` |
| Composition root | `Bootstrap.server.luau`, `ClientBootstrap.client.luau` |

Liczby (nagrody, rozmiary, audio) zostają w `GameConfig.luau` — to dane, nie wybór algorytmu.

## Struktura (70 plików `.luau`)

Mapowanie na drzewo Roblox robi [`default.project.json`](default.project.json) (Rojo):

| Katalog | Trafia do | Zawiera |
|---|---|---|
| `src/shared` | `ReplicatedStorage.Shared` | `Catalog`, `DifficultyCatalog`, `ThemeCatalog`, `GameEvents`, `GameConfig` (dane), `difficulties/`, `themes/`, `FigureKit`, `BodyAttach`, `ThemeDecal` |
| `src/server` | `ServerScriptService.Server` | `Bootstrap.server.luau` (composition root), `services/`, `commands/`, `factories/`, `lobby/`, `track/`, `shop/`, `persistence/`, `PlayerStats` |
| `src/client` | `StarterPlayer.StarterPlayerScripts.Client` | `ClientBootstrap.client.luau`, `HUD`, `CompanionCatalog` + `companions/`, `CompanionBinder`, `MonsterBinder`, `ThemeSky` |

CI ([`.github/workflows/ci.yml`](.github/workflows/ci.yml)) odpala **selene 0.32.0** na `src/`:
błąd parsowania albo `error` czerwieni job, ostrzeżenia tylko się wypisują (`--allow-warnings`).
To nie jest przebieg gry. Jedyna weryfikacja działania to Studio (Rojo → Connect → Play).
Przy dodawaniu wariantu (motyw, trudność, towarzysz) dowodem poprawności jest rejestracja w katalogu
i uruchomienie. W `src/` jest 70 plików `.luau` (pomiar `master`, 2026-12-14).

## Uruchomienie

```bash
rojo serve
```

Studio: plugin Rojo → Connect → Play.

## Publikacja

Ręcznie w Studio (File → Publish). Checklista: nazwa, opis, ikona, thumbnail, API Services dla DataStore.

Live (stara nazwa miejsca):  
https://www.roblox.com/games/77889791932052/Miejsce-tw-rcy-Krysztalek1902
