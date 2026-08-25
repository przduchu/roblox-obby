# roblox-obby

Pierwsza gra Roblox (lobby + obby) zrobiona w Roblox Studio z Antigravity.

Motyw: **Pikachu** i **K-Pop Demon Hunters**. Lobby z wyborem trudności (łatwy / średni / trudny), sklepem RUCH, kuponami i zjeżdżalnią do basenu.

Live (jeszcze pod domyślną nazwą miejsca twórcy):  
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

W Studio: plugin Rojo → Connect.

Albo zbuduj plik place:

```bash
rojo build -o "roblox_game.rbxlx"
```

## Struktura

```
src/
  client/    HUD, motyw nieba, towarzysz, muzyka
  server/    lobby, generator obby, checkpointy, sklep, DataStore
  shared/    GameConfig, eventy, strategie trudności
```

## Status

To snapshot prototypu z Antigravity. Część systemów (sklep, companion, drugi generator toru) nie jest w pełni spięta. Następny krok: naprawa crashy klienta, podpięcie sklepu i republish pod własną nazwą.
