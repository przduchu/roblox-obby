# roblox-obby

Lobby + obby w Roblox Studio (Rojo). Motywy **Spark** (piorun) i **NeonIdol** (gwiazda) — bez znaków towarowych.

Live (do republish pod nową nazwą):  
https://www.roblox.com/games/77889791932052/Miejsce-tw-rcy-Krysztalek1902

Konto: [@Krysztalek1902](https://www.roblox.com/users/7582741020/profile)

## Stack

- Luau
- [Rojo](https://rojo.space/) 7.x
- Roblox Studio

## Uruchomienie

```bash
rojo serve
```

W Studio: plugin Rojo → Connect. Albo:

```bash
rojo build -o "roblox_game.rbxlx"
```

## Struktura

```
src/
  client/    HUD, lokalne niebo motywu, companion Spark, preload audio
  server/    lobby, TrackFactory, checkpointy, sklep, DataStore
  shared/    GameConfig, GameEvents, DifficultyStrategy
```

## Publikacja (Studio)

To trzeba zrobić ręcznie w Roblox Studio — agent nie loguje się na konto twórcy.

1. File → Publish to Roblox (nadpisz istniejące miejsce albo utwórz nowe).
2. Home → Game Settings → Basic Info: własna **nazwa**, **opis**, **ikona**, **thumbnail**.
3. Security: włącz **Enable Studio Access to API Services**, żeby DataStore działał też w Play Solo.
4. Max graczy, gatunek (Obby / Adventure).
5. Zrób 2–3 screenshoty lobby, toru i zjeżdżalni jako thumbnail.
6. Sprawdź, że experience nie używa nazw Nintendo / Netflix (kod jest już na Spark / Neon Idol).

Proponowana nazwa: **Spark Obby** albo **Neon Slide Obby**.
