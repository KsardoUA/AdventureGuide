# AdventureGuide — Changelog

**Latest version:** v0.57 · **Game client:** World of Warcraft 3.3.5a · **Languages:** English / Russian

[Download latest release](https://github.com/KsardoUA/AdventureGuide/releases/latest)

## v0.57 — Suggested Content Update (since v0.49)

### Изменения

- Новая вкладка «Рекомендуемый контент» с персональными карточками заданий, рейдов, подземелий, PvP, событий, профессий, репутаций, достижений и других активностей.
- Подбор направлений по уровню персонажа и экипировки. Возможная добыча учитывает специализацию, надетые предметы, сумки, список желаний и доступные сведения о сохранениях рейдов.
- Интерактивные сундуки наград с игровыми подсказками и переходом к источнику добычи.
- Поддержка ежедневных и еженедельных заданий с учётом данных клиента и открытого диалога НПС.
- Метки квестодателей на карте и необязательная интеграция TomTom.
- Настройки в «Интерфейс → Модификации»: размер окна, категории рекомендаций отдельно для каждого персонажа, сведения об аддоне.
- Увеличены маркеры боссов на картах, обновлены иконки активностей, исправлены пустые карточки и изменение высоты окна.
- Новый порядок вкладок; «Рекомендуемый контент» открывается по умолчанию.

### English release notes

- Added personalized Suggested Content cards for quests, raids, dungeons, PvP, events, professions, reputation, achievements and other activities.
- Character-aware loot recommendations with inventory checks, wishlist integration and interactive reward tooltips.
- NPC quest integration, world map waypoints and optional TomTom navigation.
- Native addon settings with adjustable window scale and per-character category preferences.
- Enlarged boss map markers, refreshed activity icons, fixed blank cards and preserved window size.
- Reordered bottom tabs and made Suggested Content the default opening page.

**Verification:** Automated Lua tests passed for enUS and ruRU; ZIP integrity verified.

---

## v0.49 — Equipment Set Localization Fix

### Изменения

- Исправлены русские названия T10 рыцаря смерти: «Латы повелителя Плети» для танка и «Броня повелителя Плети» для ДД.
- Для всех 387 вариантов названия комплектов теперь определяются непосредственно из игрового тултипа, если данные предмета доступны.
- При отсутствии данных клиента используется резервное название; заголовки обновляются после загрузки предметов.
- ID предметов, специализации, сортировка, источники и внешний вид вкладки сохранены.

### English release notes

- Corrected Russian Death Knight Tier 10 tank and DPS set names.
- Equipment set titles now prioritize the actual localized in-game item-set tooltip.
- Set names refresh as item data loads, with a fallback when tooltip data is unavailable.
- Preserved item IDs, specialization selection, sorting, sources and layout.

**Verification:** Lua logic tested for all 387 variants in both locales using simulated tooltips; ZIP integrity verified. Full in-game validation remains pending.

---

## v0.48 — Localized Equipment Set Names

### Изменения

- Добавлены русские и английские названия всех 387 вариантов классовых комплектов.
- Заголовки отображают тир, название комплекта и сокращённый уровень предметов: «ур. предм.» / «ilvl».
- Сохранены внешний вид вкладки, фильтры, тултипы и источники получения.

### English release notes

- Localized names for all 387 class set variants.
- Set headings now display tier, set name and compact item level.
- Existing layout, filters, item tooltips and acquisition sources remain unchanged.

---

## v0.47 — Class Equipment Sets

### Изменения

- Добавлена отдельная вкладка «Комплекты» для классовых PvE-наборов всех трёх дополнений.
- 387 вариантов комплектов и 2072 уникальных предмета на основе AtlasLoot.
- Classic: T0, T0.5, T1, T2, T2.5, T3, ZG и AQ20; TBC: D3 и T4–T6; WotLK: T7–T10, включая все варианты уровня предметов и фракционные варианты T9.
- Выбор дополнения, класса и специализации, с автоматическим выбором класса и специализации персонажа.
- Предметы отображаются горизонтально, комплекты отсортированы от новых к старым; показаны источники и уровни предметов.
- Игровые тултипы и ссылки в чат через Shift + Click.
- Для рыцарей смерти «Кровь» показывает танковый комплект, «Лёд» и «Нечестивость» — комплект ДД. В Classic и TBC комплекты ДК отсутствуют.
- Поддерживаются enUS и ruRU. PvP и универсальные неклассовые комплекты не включены.

### English release notes

- Added a dedicated Equipment Sets tab for PvE class sets across Classic, TBC and WotLK.
- 387 set variants and 2,072 distinct item IDs sourced from AtlasLoot.
- Expansion, class and specialization selectors with character defaults; faction-aware Tier 9.
- Newest sets first, horizontal item icons, native tooltips, item levels, sources and Shift + Click links.
- Death Knight Blood uses tank sets; Frost and Unholy use DPS sets. No Death Knight sets in Classic or TBC.
- English and Russian localization. PvP and generic non-class sets are not included.

**Verification:** Lua loading, set selection, title formatting in both locales, and archive integrity checked. Full client-side testing has not been performed by the assistant.

Подробнее / More details: [Coverage_Sets_RU.md](Coverage_Sets_RU.md).

---

## v0.46 — Classic Expansion Update

### Изменения

- Обновлены главные изображения и круглые иконки 17 разделов подземелий Classic на основе 14 исходных иллюстраций.
- Уточнены лоровые описания этих подземелий на русском и английском языках с учётом версии 3.3.5a.
- Добавлены четыре недостающих портрета: Командир Спрингвейл, Чарлга Остробок, Мастер-канонир Вилли и Архивариус Галфорд.
- Сохранён существующий функционал карт, фильтров добычи, поиска, моделей и способностей для всех трёх дополнений.

### English release notes

- Refreshed instance artwork and circular icons for 17 Classic dungeon sections using 14 source illustrations.
- Refined English and Russian dungeon lore to match the 3.3.5a era.
- Added four missing boss portraits: Commander Springvale, Charlga Razorflank, Cannon Master Willey and Archivist Galford.
- Preserved existing maps, loot filters, search, boss models and ability data across all three expansions.

### Classic coverage / Покрытие Classic

| Content / Контент | Total / Всего |
| --- | ---: |
| Raids / Рейды | 5 |
| World Bosses category / Раздел мировых боссов | 1 |
| Dungeon sections / Разделы подземелий | 26 |
| Boss and rare enemy entries / Боссы и редкие противники | 274 |
| Static boss models / Статичные модели | 267 |
| Boss portraits / Портреты | 272 |
| Encounters with ability data / Встречи со способностями | 266 |
| Encounters with role tips / Встречи с советами по ролям | 216 |
| Unique loot items / Уникальные предметы | 2,173 |

**Known limitations / Известные ограничения:** 2 недостающих портрета, 7 полноразмерных моделей и 8 встреч без подтверждённых способностей. Некоторые тактические заметки и координаты требуют уточнения. Lua-данные проверены для обеих локализаций; полноценное тестирование в игровом клиенте не проводилось.

Two boss portraits, seven full-size models and eight encounters without verified ability data remain incomplete. Some role tips and map coordinates require further verification. Lua data loading was checked in both locales; a full in-game test was not performed.

Подробнее / More details: [Coverage_Classic_RU.md](Coverage_Classic_RU.md).

---

## v0.45 — Classic Content Integration

### Изменения

- Добавлена поддержка Classic: Огненные Недра, Логово Крыла Тьмы, Руины Ан'Киража, Храм Ан'Киража, Зул'Гуруб, мировые боссы и 26 разделов подземелий.
- Добавлены 274 записи боссов, редких противников и составных событий.
- Наполнены вкладки способностей и обзора, добавлены лоровые описания и локализация.
- Добавлены карты, переключение зон и кликабельные маркеры боссов.
- Интегрированы добыча, рецепты и добыча с других противников с поддержкой существующего фильтра по классам, специализациям и слотам.
- Добавлены 267 статичных моделей, 268 портретов, тематические фоны и обложки локаций.
- Сохранена совместимость с клиентом 3.3.5a: Ониксия и Наксрамас остаются в разделе Wrath of the Lich King.

### English release notes

- Introduced Classic support: Molten Core, Blackwing Lair, Ruins of Ahn'Qiraj, Temple of Ahn'Qiraj, Zul'Gurub, World Bosses and 26 dungeon sections.
- Added 274 boss, rare enemy and multi-creature encounter entries.
- Added ability data, role-based tips, lore and localization.
- Integrated instance maps, area selection and clickable boss markers.
- Added loot tables, recipes and trash loot with existing class, specialization and slot filters.
- Added 267 static models, 268 boss portraits, themed backgrounds and instance artwork.
- Retained 3.3.5a encounter structure: Onyxia and Naxxramas remain in the Wrath of the Lich King category.

---

# AdventureGuide 0.44 — обновление с 0.35

Стабильная сборка для World of Warcraft 3.3.5a. Крупное обновление добавляет поддержку The Burning Crusade и расширяет возможности путеводителя для Wrath of the Lich King.

## Новые возможности

- **0.36** — ссылки на боссов и способности путеводителя в игровом чате. По клику открывается нужный босс, сложность и способность.
- **0.37** — добавлена поддержка The Burning Crusade: 9 рейдов, мировые боссы, 16 подземелий, 113 записей боссов и боевых событий. Добавлены способности, механики, заметки по ролям, добыча и выбор доступных сложностей.
- **0.38** — добавлены карты БК, изображения рейдов и фоны вкладки моделей.
- **0.39** — усовершенствована фильтрация добычи БК по классам и специализациям. Добавлены лоровые описания подземелий и боссов БК и ЛК, портреты рейдовых боссов БК и вкладка «Об аддоне» с версией, автором и ссылкой на GitHub.
- **0.40** — обновлён лор рейдов БК и 55 рейдовых боссов, оформлены 16 подземелий БК и новые фоны рейдов. Добавлены тактические заметки по ролям для 65 боссов и событий подземелий ЛК. Доработаны портреты Каражана и Халаззи.
- **0.41** — добавлены 148 статичных моделей и круглых портретов БК, включая 13 составных встреч с переключением между участниками.
- **0.42** — обновлены модели Коралона, Джараксуса, трёх принцев крови и Короля-лича. Добавлен Вилфред Непопамс. Добавлены 32 раздела рецептов и добычи других противников в 19 локациях БК (175 уникальных предметов из предоставленного AtlasLoot), с поддержкой фильтрации и поиска.
- **0.43** — новые портреты Каззака и Судьболома, оригинальный тематический арт для раздела мировых боссов БК.
- **0.44** — добавлены 58 портретов боссов всех 16 подземелий БК, подготовленных из существующих статичных моделей с прозрачным фоном и индивидуальным кадрированием.

Поддерживаются русская и английская локализации. Существующий функционал ЛК, список желаемой добычи, карты, фильтры экипировки и поиск сохранены.

## English release notes

AdventureGuide 0.44 is a cumulative update from 0.35 for World of Warcraft 3.3.5a.

- Share clickable boss and ability references in chat.
- Burning Crusade support: 9 raids, a World Bosses category, 16 dungeons, and 113 boss encounters and events, with difficulty-aware abilities, role notes and loot.
- Burning Crusade maps, instance artwork, model backgrounds, and lore descriptions.
- Improved class and specialization loot filters for Burning Crusade equipment.
- About tab with addon version, author and GitHub link.
- Role-based combat tips for all 65 Wrath dungeon encounters and events.
- 148 Burning Crusade static creature models and matching ring portraits, with selectable participants in 13 multi-creature encounters.
- Refreshed Wrath models for Koralon, Jaraxxus, the Blood Prince Council and the Lich King; added Wilfred Fizzlebang.
- 32 additional recipe and trash-loot sections across 19 Burning Crusade instances, containing 175 distinct items.
- New World Bosses artwork and portraits for Doom Lord Kazzak and Doomwalker.
- 58 custom boss-list portraits across all 16 Burning Crusade dungeons.

Russian and English localization are supported.

**Build verification:** Lua data loading and archive integrity were checked. The latest build has been marked stable by the project author; a full client-side test has not been performed by the assistant.

**Author:** Ksardo — Tarren Mill
