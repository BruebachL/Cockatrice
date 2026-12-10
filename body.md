## Proposal

Pick a single open-source UI font for the client, judged inside the real interface instead of on a specimen sheet.

Candidates are drawn from the [usable-fonts](https://github.com/menozero/usable-fonts) list and restricted to libre sans-serifs that could carry the whole interface. Monospace and serif families were skipped (not UI body candidates), and Cooper Hewitt is absent because its repository publishes UFO sources only, with no compiled TTF.

## Method

- Debug client, 1920×1080, offscreen Qt playback with the same playback scripts for every family.
- The active theme's `fonts.toml` set all four roles to the candidate at 10 pt:
  `InterfaceDefault`, `ChatLog`, `CardText`, `DeckList`.
- Captured: home, visual deck storage, lobby/room on the public Rooster Ranges test server (game selector visible), a local two-player game with two Mountains on the board, and Settings → Appearance.
- Window sizes, deck contents and navigation are identical across families; only the font family changes.

## Families (13)

| Family | Upstream | License |
|---|---|---|
| Alegreya Sans | Huerta Tipográfica | OFL |
| Fira Sans | Mozilla | OFL |
| Geist | Vercel | OFL |
| IBM Plex Sans | IBM | OFL |
| Inter | Rasmus Andersson | OFL |
| Noto Sans | Google | OFL |
| Overpass | Red Hat | OFL |
| Public Sans | USWDS | OFL |
| Recursive Sans | Arrow Type | OFL |
| Roboto | Google | Apache-2.0 |
| Source Sans 3 | Adobe | OFL |
| Ubuntu Sans | Canonical | UFL |
| Work Sans | Wei Huang | OFL |

## Side-by-sides

<details>
<summary><strong>Home</strong></summary>

![Home across all 13 families](https://raw.githubusercontent.com/BruebachL/Cockatrice/font-comparison-assets/font-comparison/sheets/home.jpg)

</details>

<details>
<summary><strong>Visual deck storage</strong></summary>

![Visual deck storage across all 13 families](https://raw.githubusercontent.com/BruebachL/Cockatrice/font-comparison-assets/font-comparison/sheets/visual-deck-storage.jpg)

</details>

<details>
<summary><strong>Lobby / room, game selector visible</strong></summary>

![Lobby/room across all 13 families](https://raw.githubusercontent.com/BruebachL/Cockatrice/font-comparison-assets/font-comparison/sheets/lobby-room.jpg)

</details>

<details>
<summary><strong>In-game</strong></summary>

![In-game across all 13 families](https://raw.githubusercontent.com/BruebachL/Cockatrice/font-comparison-assets/font-comparison/sheets/in-game.jpg)

</details>

<details>
<summary><strong>Settings</strong></summary>

![Settings across all 13 families](https://raw.githubusercontent.com/BruebachL/Cockatrice/font-comparison-assets/font-comparison/sheets/settings.jpg)

</details>

<details>
<summary><strong>Settings — Appearance</strong></summary>

![Settings appearance across all 13 families](https://raw.githubusercontent.com/BruebachL/Cockatrice/font-comparison-assets/font-comparison/sheets/settings-appearance.jpg)

</details>

<details>
<summary><strong>In-game — play area</strong></summary>

![In-game play area across all 13 families](https://raw.githubusercontent.com/BruebachL/Cockatrice/font-comparison-assets/font-comparison/sheets/in-game-board.jpg)

</details>

## Notes

- Noto Sans, Overpass and Ubuntu Sans are variable fonts here; Qt renders their default Regular instance.
- Recursive uses the Linear static build; its family name is `Recursive Sans Linear Static`.
- Roboto is Apache-2.0; the rest are OFL or UFL.
- Each family also has its five individual screenshots in a comment below, one comment per family.
- Image files live on the `font-comparison-assets` branch of `BruebachL/Cockatrice`; the issue references them by raw URL because the API cannot attach uploads.
