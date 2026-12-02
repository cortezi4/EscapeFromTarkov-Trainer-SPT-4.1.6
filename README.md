# EscapeFromTarkov Trainer — SPT 4.1.6 community port

Русское описание ниже: [README.ru.md](README.ru.md).

This is an unofficial compatibility port of [sailro/EscapeFromTarkov-Trainer](https://github.com/sailro/EscapeFromTarkov-Trainer), based on upstream commit `fe4dcb411580538c49979c1459de2f54afcb1435`.

I used sailro's trainer as the foundation because the original project was discontinued, and adapted its source to a newer SPT installation. The original trainer, its features and design belong to sailro and the upstream contributors. This repository contains my community compatibility work, it is not an official sailro release.

**[Download the ready-to-use ZIP](https://github.com/cortezi4/EscapeFromTarkov-Trainer-SPT-4.1.6/releases/latest/download/Sailro-Trainer-SPT-4.1.6.zip) · [Installation](#simple-installation--no-installer-needed)**

## Target and test status

| Component | Target |
|---|---|
| SPT | **4.1.6** |
| EFT client | **0.16.9.5.40743** |
| Runtime | SPT's BepInEx / Unity Mono |
| Build tools | .NET SDK 10; output targets .NET Standard 2.1 |

The maintainer reports successful testing in an offline raid on this installation, including aiming and ESP. The core trainer and BepInEx loader compile against the installed game libraries. This is a local user test, not a complete regression test: every feature, map, optic and combination of mods has not been validated. Other SPT/EFT versions are not confirmed.

**Offline SPT against AI only. Do not install into live Escape from Tarkov.** No anti-cheat bypass, kernel driver or Windows security changes are required.

## What changed

- Added portable SDK-style projects under `SPT41/`, using the libraries from your own SPT directory. Game DLLs are not redistributed.
- Mapped renamed item, ammunition, magazine, grenade, quest, damage, shot and resource-factory classes to the types present in this SPT build.
- Updated `ShotEffector.AimingConfiguration_0` to `AimingConfig`.
- Updated corpse identification to `CorpseItemController`; spawned loose items use `ItemController`.
- Kept the upstream aimbot and player ESP implementations. They were **not removed** to make compilation succeed.
- Preserved the upstream MIT license, history and full documentation. The historical installer publishing workflow is retained as an inactive reference in `docs/`.

## Features inherited from upstream

- Aimbot, adjustable distance, smoothing, FOV and optional silent aim.
- Enemy ESP: boxes, skeletons, information, distance and model outlines/chams.
- Radar, map, loot/container and quest-object markers.
- Free camera, teleportation and movement utilities.
- Health, stamina, ammunition, recoil, sway and weapon utilities.
- Item spawning, interaction, weather and other sandbox tools.

This is the upstream feature set, not a claim that every option has been tested in this port. For the **complete original feature and console-command tables**, see [the preserved upstream README](docs/UPSTREAM-README.md). Its old version numbers, installer links and build instructions describe upstream, not this port.

## Simple installation — no installer needed

**Do not run an EXE installer. You do not need to compile anything or install the .NET SDK to use the release. Just copy the ready-made files.**

1. **[Download Sailro-Trainer-SPT-4.1.6.zip](https://github.com/cortezi4/EscapeFromTarkov-Trainer-SPT-4.1.6/releases/latest/download/Sailro-Trainer-SPT-4.1.6.zip).** Under **Releases → Assets**, choose this ZIP. **Code → Download ZIP** and the **Source code** downloads are not the ready-to-use mod.
2. **Close the game.** Initialize a brand-new SPT installation once before installing. Disable and back up other aiming/ESP trainers such as Zielhilfe or Tarkov Override.
3. **Find your SPT game folder:** the directory containing `EscapeFromTarkov.exe`, `BepInEx` and `EscapeFromTarkov_Data`, for example `D:\Games\SPT`. Do not use your live EFT installation.
4. **Extract the ZIP into a temporary folder.** Find the `BepInEx` and `EscapeFromTarkov_Data` folders inside.
5. **Copy both folders into your SPT game root.** Merge them with the existing folders; do not delete the game's existing folders. Back up existing trainer DLLs or `outline` before overwriting.
6. **Check these exact destinations.** Do not leave an extra archive-name folder between the game root and `BepInEx`.

```text
YOUR SPT GAME FOLDER/
├── EscapeFromTarkov.exe                 (already installed)
├── BepInEx/
│   └── plugins/
│       └── SailroTrainer/
│           ├── NLog.EFT.Trainer.dll     (from the ZIP)
│           └── spt-efttrainer.dll       (from the ZIP)
└── EscapeFromTarkov_Data/
    └── outline                         (from the ZIP, no extension)
```

| File | Destination relative to the SPT game root |
|---|---|
| `NLog.EFT.Trainer.dll` | `BepInEx/plugins/SailroTrainer/` |
| `spt-efttrainer.dll` | `BepInEx/plugins/SailroTrainer/` |
| `outline` | `EscapeFromTarkov_Data/` |

Create `SailroTrainer` if it does not exist. These files do **not** go into `SPT_Runtime/user/mods`. Do not double-click DLLs: the game loads them.

7. **Start your server and game normally through your SPT launcher. Right Alt opens the menu; hold Slash `/` for the default aim control. Enable/configure ESP under Players.**

The documentation and license files do not affect loading. No game EXE, proprietary DLLs, saves, profiles or personal settings are included.

## Build from source — developers only

Install .NET SDK 10 and use an already initialized SPT 4.1.6 installation. From this repository:

```powershell
.\build-spt41.ps1 -GamePath 'D:\Games\SPT'
```

The script builds the trainer and loader, checks their exit codes and creates a ZIP under `packages/`. It **does not install into or launch the game**. Libraries are read from your supplied `GamePath`. Do not use the old upstream universal installer to fetch this port: it downloads upstream sources instead.

## Uninstall / rollback

Close SPT, remove the two DLLs listed above from `BepInEx/plugins/SailroTrainer/`, and restore any previous `EscapeFromTarkov_Data/outline` asset. Restore and re-enable your backed-up trainer and its settings if desired. Your SPT profile and saves are not part of this package.

## Troubleshooting

- Failure to load: check `BepInEx/LogOutput.log` and Unity's `Player.log` for the first exception; include the exact EFT/SPT version.
- Misaligned ESP: report resolution, upscaler/render scale, scope and whether it happens while aiming. Scope and upscaling combinations are not comprehensively tested.
- Conflicting controls or aim: verify that only one trainer is active.
- Build success alone does not establish runtime compatibility. Please report the feature, reproduction steps and relevant log lines, without sharing your profile or private information.

## Credits and license

Original trainer: **[sailro / Sebastien Lebreton](https://github.com/sailro)** and upstream contributors. See the original source headers and [MIT LICENSE](LICENSE). Original copyright notices remain unchanged. Other projects credited by upstream remain credited in its preserved documentation and source.

This port is independent of sailro, SPT and Battlestate Games.
