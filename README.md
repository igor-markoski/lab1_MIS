# Распоред за испити - 233003

Лабораториска вежба 1 - Flutter апликација за распоред на испити.

## Функционалности

- Листа од 12 испити подредени хронолошки по датум
- Секој испит е прикажан во Card со име на предмет, датум, време и простории
- Поминатите испити се сиви, а идните се зелени
- Беџ најдолу со вкупниот број на испити
- При клик на картичка се отвора детален преглед со преостанато време до испитот ("X дена, Y часа")

## Структура

```
lib/
  main.dart
  models/
    exam.dart
  screens/
    exam_list_screen.dart
    exam_detail_screen.dart
  widgets/
    exam_card.dart
```

## Screenshots

### Android

| Листа на испити | Детали за испит |
|---|---|
| ![](screenshots/android_list.png) | ![](screenshots/android_details.png) |

### Web

| Листа на испити | Листа на испити (крај) |
|---|---|
| ![](screenshots/list1.png) | ![](screenshots/list2.png) |

| Детали - иден испит | Детали - поминат испит |
|---|---|
| ![](screenshots/details_upcoming.png) | ![](screenshots/details_passed.png) |
