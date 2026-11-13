# roblox-obby

Lobby + obby (Rojo / Roblox Studio). Motywy **Spark** i **NeonIdol**.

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

⛔ **Testów automatycznych w tym repo nie ma** — jedyna weryfikacja to przebieg w Studio (Rojo →
Connect → Play). Przy dodawaniu wariantu (motyw, trudność, towarzysz) dowodem poprawności jest
rejestracja w katalogu i uruchomienie, nie zielony przebieg, bo nie ma czego uruchomić.

## Uruchomienie

```bash
rojo serve
```

Studio: plugin Rojo → Connect → Play.

## Publikacja

Ręcznie w Studio (File → Publish). Checklista: nazwa, opis, ikona, thumbnail, API Services dla DataStore.

Live (stara nazwa miejsca):  
https://www.roblox.com/games/77889791932052/Miejsce-tw-rcy-Krysztalek1902
