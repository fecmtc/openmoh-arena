# OpenMoH Arena Reloaded

This is the `mohaa-reloaded` branch of [OpenMoH Arena](https://github.com/fecmtc/openmoh-arena): the OpenMoH Arena client built on [MoH Reloaded](https://github.com/fortemoh/MoH-Reloaded) (formerly MoHAA-Reloaded) by pstngh, a fork of [OpenMoHAA](https://github.com/openmoh/openmohaa) with a native Vulkan renderer. It is developed for use with [MoHArena](https://moharena.com/).

OpenMoH Arena's `main` branch stays on OpenMoHAA's renderers. This branch is a second build of the same client, released next to it with tags named `vX.Y.Z-reloaded`.

> OpenMoH Arena is an independent derivative project. It is not affiliated with or endorsed by the OpenMoHAA project, MoH Reloaded, Project: Omaha or Electronic Arts.

## What this branch is

* MoH Reloaded's `vulkan` branch, merged with OpenMoH Arena's `main`. `v0.5.0-reloaded` to `v0.5.2-reloaded` are MoH Reloaded 1.0.0, and `v1.0.1-reloaded` is MoH Reloaded 1.0.1. From 1.0.1 on, a release takes the number of the MoH Reloaded release it is built on.
* The Vulkan renderer is linked into the game, so the SHA-256 that MoH Arena Guard checks covers it. OpenMoHAA's GL renderers are not built.
* The MoH Arena Guard module and its F7 pages, drawn through `code/renderervk/tr_moharena.c`. Since `v0.5.1-reloaded` F11 goes to the module too: on a server where it can use the remote console it opens Guard's RCON tab, and otherwise the game's own F11 binding runs. Since `v0.5.2-reloaded` the text fields of the module's menu take typing.
* The gameplay work of `main`: kill colours, personal mute, the terrain collision of grenades, the weapon commands. First-person spectating is MoH Reloaded's (`cg_spectatefirstperson`); a server turns it on for everyone with the serverinfo key `moharena_firstperson` set to `1`.
* MoH Reloaded's movement, input timing and defaults (`com_maxfps 125`, `cl_maxpackets 125`, `cl_movefps 100`, `cl_movesubgrid 1`, `r_uselod 0`). `cl_nullbinds` is allowed and off by default.
* Two in-game looks, picked with `ui_legacy` when the game starts (on the command line, or with MoH Arena Guard's "Use the legacy UI" box):
  * `0` (default): MoH Reloaded's UI as it is, with its HUD (`cg_hudstyle`, whose Original style is the stock HUD since 1.0.1), menus, crosshair, sniper scopes and hitmarker.
  * `1`: the stock in-game HUD in the stock font (the Original style plus the stopwatch, the spectator's keys, the team and the vote), and the stock team, weapon and score screens. The other menus stay MoH Reloaded's, and so do the crosshair, the sniper scope style, the hitmarker, the grenade-charge bar and the damage indicator, all set from its menus.

  The optional modern UI of `main` is not built. The read-only cvar `moharena_uimode` names the look that runs (`reloaded` or `legacy`).
* The crosshair and sniper scopes are MoH Reloaded's with either look, so F7 has no crosshair or scope pages in this build.
* `r_depthClamp 2` (a cheat cvar, the default): the renderer keeps walls, doors and models whole when you lean into them, so F7's field of view goes past `main`'s 98-degree cap, up to the limit MoH Arena Guard sets.
* The game keeps OpenMoHAA's names (`openmohaa.exe`, `omohaaded`, the `launch_openmohaa_*` wrappers), not MoH Reloaded's `mohreloaded`.
* No MoH Reloaded launcher: MoH Arena Guard starts the game. `launcher/desktop` (`mohlauncher`) is neither built nor shipped. Guard does not mind a `mohlauncher.exe`, `mohreloaded.exe` or `renderer_vulkan.dll` left in the game folder from MoH Reloaded's own download.

Not on this branch: `main`'s PNG screenshots and Curve mouse acceleration, and Project: Omaha's `cl_cmdfps` (MoH Reloaded has `cl_movefps`).

## Sound

Two sound mixers, picked with the cvar `s_backend`:

| `s_backend` | Mixer |
|---|---|
| `openal` (default) | OpenAL Soft, as in OpenMoHAA and `main`. The library ships next to the game (`OpenAL64.dll`, `libopenal.so.1`). |
| `omaha` | The mixer of [Project: Omaha](https://github.com/JayRewd/omaha) by JayRewd, as MoH Reloaded carries it (`code/client/omaha`). With `s_speaker_type 1` (headphones) it gives 3D sound with the SADIE KU100 set in `main/sound/prom/hrtf`. |

The change takes effect after `snd_restart` or a restart of the game. MoH Arena Guard has an "Omaha sound mixer" box for it. When the Omaha mixer cannot start, OpenAL plays for that session.

## Binaries

Each `vX.Y.Z-reloaded` release on the [Releases page](https://github.com/fecmtc/openmoh-arena/releases) comes with a Windows x64 zip and a Linux x64 tarball. Each holds the game, its libraries, the headphone set, `COPYING.txt`, `SOURCE-OFFER.txt` (with the commit and library versions), `THIRD-PARTY.txt`, `OMAHA-SOUND-LICENSES.txt`, the libraries' and fonts' licences and `SHA256SUMS.txt`. The Linux tarball has no dedicated server.

These are the builds that [MoH Arena Guard](https://moharena.com/anti-cheat) accepts. Guard finds out by itself whether a game folder holds the `main` build or a Reloaded one, and which release. It checks the SHA-256 of the exe, so it does not start a build made anywhere else, even from the same source.

## Building

The workflows that make the release builds list every library version and build option:

| Workflow | Builds |
|---|---|
| [moharena-windows-reloaded.yml](.github/workflows/moharena-windows-reloaded.yml) | Windows x64 (MSVC): SDL3 3.4.18, OpenAL Soft 1.24.3, Vulkan headers v1.4.341 |
| [moharena-linux-reloaded.yml](.github/workflows/moharena-linux-reloaded.yml) | Linux x64 (Ubuntu 22.04, clang, glibc 2.34): the same libraries |

MoH Reloaded's own workflows are kept as they are.

To build locally, the renderer needs the Vulkan headers ([Vulkan-Headers](https://github.com/KhronosGroup/Vulkan-Headers), or the Vulkan SDK) and SDL3. Vulkan itself is loaded when the game runs, through SDL.

```bash
cmake -B build -DMOHARENA=ON -DVulkanHeaders_DIR=<headers>/share/cmake/VulkanHeaders -DSDL3_DIR=<sdl3>/lib/cmake/SDL3
cmake --build build
```

## Credits

* The OpenMoHAA team, for the engine (built on ioquake3 and the F.A.K.K SDK).
* pstngh, for MoH Reloaded, its Vulkan renderer and its UI; notuern, for testing and ideas.
* JayRewd, for Project: Omaha and its sound mixer.

See `misc/moharena/THIRD-PARTY-reloaded.txt` and `code/thirdparty/OMAHA-SOUND-LICENSES.txt` for the parts by others and their licences.

## License

OpenMoH Arena is based on OpenMoHAA and includes software distributed under the GNU General Public License version 2 or later. See `COPYING.txt`.

## Game assets

This repository does **not** provide the original commercial Medal of Honor: Allied Assault game assets. Users are responsible for obtaining any required original game data through lawful means.

## Links

* MoHArena: https://moharena.com/
* OpenMoH Arena source: https://github.com/fecmtc/openmoh-arena
* MoH Reloaded: https://github.com/fortemoh/MoH-Reloaded
* OpenMoHAA upstream: https://github.com/openmoh/openmohaa
