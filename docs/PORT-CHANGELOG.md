# SPT 4.1.6 port — 0.1.0

Based on upstream `fe4dcb411580538c49979c1459de2f54afcb1435`.

## Compatibility changes

| Upstream name | SPT 4.1.6 type |
|---|---|
| ItemFactoryClass | EFT.ItemFactory |
| QuestClass | EFT.Quests.Quest |
| DamageInfoStruct | EFT.Ballistics.DamageInfo |
| EftBulletClass | EFT.Ballistics.Shot |
| CylinderMagazineItemClass | EFT.InventoryLogic.CylinderMagazine |
| AmmoItemClass | EFT.InventoryLogic.Ammo |
| ThrowWeapItemClass | EFT.InventoryLogic.ThrowWeap |
| PoolManagerClass | EFT.ObjectsFactory |
| JobPriorityClass | Diz.Jobs.JobYieldPriority |
| AbstractQuestControllerClass | EFT.Quests.QuestController |
| TraderControllerClass | EFT.InventoryLogic.ItemController |

Aliases are centralized in `SPT41/Compatibility.cs`. Corpse detection separately uses `EFT.InventoryLogic.CorpseItemController` rather than the loose-item owner.

`NoSway` now accesses `ShotEffector.AimingConfig`. The source and build resource layout otherwise preserve upstream features; aiming and ESP were not disabled.

## Build and verification

- Both components built against the initialized EFT 0.16.9.5.40743 / SPT 4.1.6 libraries.
- Portable build/package script completed with zero compiler warnings and errors.
- Maintainer reported successful offline raid testing with aiming and ESP.
- No full regression test across all features, maps, mods or rendering settings. Inherited behavior and bugs can remain.

This port does not redistribute proprietary game DLLs or personal configurations. It does not update the original universal installer.
