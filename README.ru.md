# Sailro Trainer — SPT 4.1.6

**Готовый комплект для установки. EXE запускать не нужно, собирать ничего не нужно.**

**[Скачать ZIP для установки](https://github.com/cortezi4/EscapeFromTarkov-Trainer-SPT-4.1.6/releases/latest/download/Sailro-Trainer-SPT-4.1.6.zip)**

Версия: **SPT 4.1.6 / EFT 0.16.9.5.40743**. Проверено автором адаптации в офлайн-рейде: аим и ВХ работают. Другие версии не подтверждены. Только для SPT, не для сетевого Escape from Tarkov.

## Установка

1. **Закрой игру.** Отключи другие трейнеры с аимом/ВХ, например Zielhilfe или Tarkov Override. Сохрани их копию для отката.
2. **Скачай ZIP по кнопке выше** и распакуй его в отдельную папку. Это уже готовые файлы, без установщика.
3. **Найди корень своей SPT** — папку, где лежит `EscapeFromTarkov.exe`. В ней уже есть `BepInEx` и `EscapeFromTarkov_Data`.
4. **Скопируй папки `BepInEx` и `EscapeFromTarkov_Data` из архива в корень SPT.** Windows объединит папки. Если уже есть одноимённые файлы трейнера, сначала сохрани их копию. Не удаляй существующие папки игры.
5. Проверь итоговое расположение:

```text
ТВОЯ ПАПКА SPT/
├── EscapeFromTarkov.exe                 ← уже есть в игре
├── BepInEx/
│   └── plugins/
│       └── SailroTrainer/
│           ├── NLog.EFT.Trainer.dll     ← из архива
│           └── spt-efttrainer.dll       ← из архива
└── EscapeFromTarkov_Data/
    └── outline                         ← из архива, без расширения
```

| Файл | Куда положить относительно корня SPT |
|---|---|
| `NLog.EFT.Trainer.dll` | `BepInEx/plugins/SailroTrainer/` |
| `spt-efttrainer.dll` | `BepInEx/plugins/SailroTrainer/` |
| `outline` | `EscapeFromTarkov_Data/` |

Папку `SailroTrainer` можно создать вручную. В `SPT_Runtime/user/mods` эти файлы класть не нужно. Не оставляй лишнюю папку с названием архива между корнем SPT и `BepInEx`. DLL запускать двойным щелчком не нужно — игра загрузит их сама.

6. **Запускай сервер и игру через свой SPT Launcher как обычно.**

## Управление

- **Правый Alt** — меню трейнера.
- **Удерживать `/`** — аим по умолчанию.
- **Players** в меню — включение и настройка ВХ.

## Удаление / откат

На закрытой игре убери две DLL из `BepInEx/plugins/SailroTrainer/` и файл `EscapeFromTarkov_Data/outline`. Если заменял старые файлы, восстанови их из резервной копии. Затем можно вернуть предыдущий трейнер и его настройки. Сохранения не затрагиваются.

## Авторство

За основу взят [sailro/EscapeFromTarkov-Trainer](https://github.com/sailro/EscapeFromTarkov-Trainer), разработка которого прекращена. Я адаптировал его под указанную выше новую версию SPT. Автор оригинала — **sailro / Sebastien Lebreton** и участники исходного проекта. Это независимая адаптация. [MIT-лицензия](LICENSE) и история авторства сохранены.

[Исходники адаптации и инструкции сборки](https://github.com/cortezi4/EscapeFromTarkov-Trainer-SPT-4.1.6/tree/source-v0.1.0-spt4.1.6) · [English](README.md)
