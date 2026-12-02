# Sailro Trainer — SPT 4.1.6

**Ready-to-use package. No EXE installer, compilation or SDK required.**

**[Download the installation ZIP](https://github.com/cortezi4/EscapeFromTarkov-Trainer-SPT-4.1.6/releases/latest/download/Sailro-Trainer-SPT-4.1.6.zip)** · **[Русская инструкция](README.ru.md)**

Target: **SPT 4.1.6 / EFT 0.16.9.5.40743**. The port maintainer reports successful offline raid testing with aiming and ESP. Other versions are not confirmed. Offline SPT only; do not use with live EFT.

## Install

1. **Close the game.** Disable and back up any other aim/ESP trainers such as Zielhilfe or Tarkov Override.
2. **Download the ZIP above** and extract it into a temporary folder. It contains ready-made files, not an installer.
3. **Find your SPT game root**, containing `EscapeFromTarkov.exe`, `BepInEx` and `EscapeFromTarkov_Data`.
4. **Copy `BepInEx` and `EscapeFromTarkov_Data` from the ZIP into that game root**, merging folders. Back up any existing trainer files before overwriting them. Do not delete the existing game folders.
5. Check these destinations:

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

Create `SailroTrainer` if needed. These files do **not** go into `SPT_Runtime/user/mods`. Do not leave an extra ZIP-name folder between the game root and `BepInEx`. Do not double-click the DLLs: the game loads them.

6. **Start your server and game normally using your SPT launcher.**

## Controls

- **Right Alt** — trainer menu.
- **Hold Slash `/`** — default aim control.
- **Players** in the menu — enable/configure enemy ESP.

## Uninstall / rollback

Close the game, remove the two trainer DLLs and `EscapeFromTarkov_Data/outline`, then restore any files you backed up before installation. You can re-enable your previous trainer and restore its settings. Saves are not included or modified by the installation package.

## Credits

Based on the discontinued [sailro/EscapeFromTarkov-Trainer](https://github.com/sailro/EscapeFromTarkov-Trainer). I adapted the source to the newer SPT version listed above. Original author: **sailro / Sebastien Lebreton** and upstream contributors. This is an independent community port. The [MIT license](LICENSE) and original history are preserved.

[Port source code and build instructions](https://github.com/cortezi4/EscapeFromTarkov-Trainer-SPT-4.1.6/tree/source-v0.1.0-spt4.1.6)
