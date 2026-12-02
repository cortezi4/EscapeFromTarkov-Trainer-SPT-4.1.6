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

## Скриншоты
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
Этот трейнер интегрируется в систему команд, поэтому вы можете легко настраивать функции с помощью встроенной консоли:
<img width="1404" height="1294" alt="image" src="https://github.com/user-attachments/assets/002c4077-28b3-49ac-ad16-e1302e5133d5" />


## Удаление / откат

На закрытой игре убери две DLL из `BepInEx/plugins/SailroTrainer/` и файл `EscapeFromTarkov_Data/outline`. Если заменял старые файлы, восстанови их из резервной копии. Затем можно вернуть предыдущий трейнер и его настройки. Сохранения не затрагиваются.

## Авторство

За основу взят [sailro/EscapeFromTarkov-Trainer](https://github.com/sailro/EscapeFromTarkov-Trainer), разработка которого прекращена. Я адаптировал его под указанную выше новую версию SPT. Автор оригинала — **sailro / Sebastien Lebreton** и участники исходного проекта. Это независимая адаптация. [MIT-лицензия](LICENSE) и история авторства сохранены.

[Исходники адаптации и инструкции сборки](https://github.com/cortezi4/EscapeFromTarkov-Trainer-SPT-4.1.6/tree/source-v0.1.0-spt4.1.6) · [English](README.md)
