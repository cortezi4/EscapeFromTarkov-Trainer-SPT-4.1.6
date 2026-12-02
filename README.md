<img width="1430" height="453" alt="image" src="https://github.com/user-attachments/assets/8720bcec-09ec-4c29-b031-3d60ea4186c3" /># Sailro Trainer — SPT 4.1.6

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

## Screenshots

<img width="1430" height="453" alt="image" src="https://github.com/user-attachments/assets/21572320-2d9b-4492-b0fc-2bcde674781f" />
<img width="2044" height="421" alt="image" src="https://github.com/user-attachments/assets/6fcb82aa-a4d5-4d5a-83c8-276191070306" />
<img width="2548" height="1324" alt="image" src="https://github.com/user-attachments/assets/d5cdfff7-b375-416b-a9f4-a65231647145" />
<img width="2274" height="699" alt="image" src="https://github.com/user-attachments/assets/73df73df-f61a-46ee-b513-3ee4845e6957" />
<img width="2233" height="1059" alt="image" src="https://github.com/user-attachments/assets/aa1b8746-5fdd-4d25-9156-980e7035e2d3" />
<img width="2560" height="1440" alt="image" src="https://github.com/user-attachments/assets/b5872a4c-146a-4d5c-afd0-8418096d6d38" />
<img width="1696" height="994" alt="image" src="https://github.com/user-attachments/assets/47a8968b-a91a-4715-be60-25c079a81b5f" />
<img width="2261" height="1316" alt="image" src="https://github.com/user-attachments/assets/820ff5aa-5ac6-4383-b539-03c678d6c627" />
<img width="2284" height="1218" alt="image" src="https://github.com/user-attachments/assets/3641c85e-c34e-4628-b867-f66c314706e0" />
<img width="1889" height="819" alt="image" src="https://github.com/user-attachments/assets/46f7b2f3-53b1-4aa0-b561-6026349ac3b4" />

## Configuration
<img width="1404" height="1294" alt="image" src="https://github.com/user-attachments/assets/002c4077-28b3-49ac-ad16-e1302e5133d5" />

This trainer hooks into the command system, so you can easily setup features using the built-in console:

Command	Values	Default	Description
ammo	on or off	off	Enable/Disable unlimited ammo
autogun	on or off	off	Enable/Disable automatic gun mode
crosshair	on or off	off	Show/Hide crosshair
dump			Dump game state for analysis
durability	on or off	off	Enable/Disable maximum durability
examine	on or off	off	Enable/Disable all item examined
exfil	on or off	on	Show/Hide exfiltration points
fovchanger	on or off	off	Change FOV value
ghost	on or off	off	Enable/Disable ghost mode
grenade	on or off	off	Show/Hide grenades
health	on or off	off	Enable/Disable full health
hits	on or off	off	Show/Hide hit markers
hud	on or off	on	Show/Hide hud
interact	on or off	off	Enable/Disable interaction changes
list	[name] or *		List lootable items
listr	[name] or *		List only rare lootable items
listsr	[name] or *		List only super rare lootable items
load			Load settings from trainer.ini
loadtl	[filename]		Load current tracklist from file
loot	on or off		Show/Hide tracked items
night	on or off	off	Enable/Disable night vision
nocoll	on or off	off	Disable/Enable physical collisions
noflash	on or off	off	Disable/Enable flash/eyeburn effects
nomal	on or off	off	Disable/Enable weapon malfunctions
norecoil	on or off	off	Disable/Enable recoil
nosway	on or off	off	Disable/Enable sway
novisor	on or off	off	Disable/Enable visor
players	on or off	on	Show/hide players
quest	on or off	off	Show/Hide quest POI
radar	on or off	off	Show/Hide radar
save			Save settings to trainer.ini
savetl	[filename]		Save current tracklist to file
spawn	[name]		Spawn object in front of player
spawnbot	[name] or *		Spawn a bot, ex spawnbot bossKilla
spawnhi			Spawn required hideout items
spawnqi			Spawn items-to-find in active quests
stamina	on or off	off	Enable/Disable unlimited stamina
stash	on or off	off	Show/Hide stashes
status			Show status of all features
template	[name]		Search for templates by short/name
thermal	on or off	off	Enable/Disable thermal vision
track	[name] or *		Track all items matching name
track	[name] <color>		Ex: track roler red
track	[name] <rgba>		Ex: track roler [1,1,1,0.5]
trackr	same as track		Track rare items only
tracksr	same as track		Track super rare items only
tracklist			Show tracked items
untrack	[name] or *		Untrack a name or * for all
wallshoot	on or off	on	Enable/Disable shoot through walls

## Credits

Based on the discontinued [sailro/EscapeFromTarkov-Trainer](https://github.com/sailro/EscapeFromTarkov-Trainer). I adapted the source to the newer SPT version listed above. Original author: **sailro / Sebastien Lebreton** and upstream contributors. This is an independent community port. The [MIT license](LICENSE) and original history are preserved.

[Port source code and build instructions](https://github.com/cortezi4/EscapeFromTarkov-Trainer-SPT-4.1.6/tree/source-v0.1.0-spt4.1.6)
