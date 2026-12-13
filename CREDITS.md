# Credits

Sunport is a modified version of other people's work, released under the
GNU General Public License, version 3 or (at your option) any later version.
See [LICENSE](LICENSE). It is not endorsed by any of the projects or people
named here.

## Where the code comes from

- **[LarpCity](https://github.com/larpcity/larp)** (`GPL-3.0-or-later`):
  Sunport started from LarpCity's `main` branch in December 2026, with its full
  git history kept. Every commit before Sunport's own is LarpCity's or its
  contributors'. Earlier links to LarpCity's issues and pull requests were
  removed from Sunport's docs; that discussion is in LarpCity's own tracker.
- LarpCity in turn builds on the projects and people below.

### Upstream foundations
- **CNF (`larp` commit `1c2a608`, `GPL-3.0-or-later`)** — original `larp` base preserved untouched on the [`stock-original`](https://github.com/larpcity/larp/tree/stock-original) branch.
- **VIctory** by Marvisak and contributors (`GPL-3.0-or-later`); the upstream repository currently answers with a DMCA takedown notice (HTTP 451).
- **[Darner](https://github.com/tyr0nsur/Darner)** and contributors (`GPL-3.0-or-later`) for DualSense HID, button prompts, `nv-profile`, HDR10, exposure, AMD `amdxc64` fixes, phone audio, direct mouse camera, and Z-ROX controller hold.
- **XCL** by ivall and contributors (`GPL-2.0-only`) as behavioral reference; the upstream repository currently answers with a DMCA takedown notice (HTTP 451).

### Community forks whose changes are in the code
- **larp-amd** by `@iceboerg00` and `@Bov3rs`: AMD RDNA fixes, among them
  replacement-shader handling, byte-view and wave-size fixes and the pixel-shader
  hang workaround.
- **VIda-LARP** by `@Zelbrad`: even frame pacing (`SUNPORT_EVEN_PACING`).
- **CNF-Larp** and **CNF-Larp-linux-amd** (`blueoutpost`): copy-destination
  checks and Linux AMD shader fixes.
- **larp-amd-linux** by `@StormicK` and `@MrStuffnStuff`.

### Community Contributors & Maintainers
Huge thanks to everyone whose PRs, debugging, DRED/RGD captures, and hardware testing made this code possible:
- **Core Reviewers, GPU, Shaders, Memory & Stability:** `@vanya890`, `@ZerefDragnee1l`, `@Kal0s-design`, `@weidana678-star`, `@snakeed`, `@erdtreefaithful`, `@yyc160`, `@kadiratesdev`, `@ambrosia-works`, `@Lakanya`, `@smacket-dev`, `@prikhi`, `@SteamEngineAmur`, `@ExzoTikStyle`, `@unluckiestly`, `@mikakod`, `@az1111mb`, `@HolyRoses`, `@DriifterSelf`, `@Logan1h`, `@iws322112`, `@rtho782`, `@kirksw`, `@talfour`, `@Sans0001010`, `@owsware`, `@Bud-Open`, **Mitto** (`drawn-pipelines.txt` hot-PSO residency design).
- **AMD RDNA Debugging, Live-Quads Breakthrough & Community Forks:** `@Dyll-Dot`, `@Skilletz-ttv`, `@Spo7ty`, `@iceboerg00` (`larp-amd`), `@Bov3rs` (`larp-amd`), `@Zelbrad` (`VIda-LARP`), `@StormicK` (`larp-amd-linux`), `@MrStuffnStuff` (`larp-amd-linux`, repository unavailable (HTTP 404)).
- **Linux / SteamOS / Proton:** `@cadae`, `@r32601366`.
- **Controls, Input, Ultrawide, UI & Localisation:** `@greedtv92`, `@IndianStalker`, `@Kassadd`, `@860776819`, `@Logard0`, `@Lynat1k`, `@Wraithstalker90`, `@H-Bole`, `@Magn-coder`, `@SheppardX`, `@Omnicrash`, `@compl3xity1337`.
- **Fluxer Community Moderators:** **Xinsys** (`Xinsys#6772`) and **NotPecunia** (`9soqko#7988`).

## What Sunport changed

Every change Sunport makes is recorded in this repository's git history after
the point where it started from LarpCity.

## Not included

This repository contains no game files, dumps, keys or other copyrighted game
content, and no prebuilt binaries. Sunport is not affiliated with or endorsed by
the game's developer or publisher, or by the LarpCity maintainers.
