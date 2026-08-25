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

## Uruchomienie

```bash
rojo serve
```

Studio: plugin Rojo → Connect → Play.

## Publikacja

Ręcznie w Studio (File → Publish). Checklista: nazwa, opis, ikona, thumbnail, API Services dla DataStore.

Live (stara nazwa miejsca):  
https://www.roblox.com/games/77889791932052/Miejsce-tw-rcy-Krysztalek1902
