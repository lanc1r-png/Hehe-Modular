<div align="center">

# Yume (Hehe Modular)

**Аниме, манга и ранобэ в одном нативном приложении для iPhone**

Модульная версия клиента сети Lib (AnimeLib / MangaLib / RanobeLib / HentaiLib).

</div>

## О проекте

Это рефакторинг оригинального монолита `App.swift` (~16 500 строк) в модульную структуру.

Весь функционал сохранён.

## Сборка

Проект описан в `project.yml` и собирается через [XcodeGen](https://github.com/yonaskolb/XcodeGen).

```bash
brew install xcodegen
xcodegen generate
open Hehe.xcodeproj
```

Сборку на GitHub запускает любой push: [`.github/workflows/build-ipa.yml`](.github/workflows/build-ipa.yml) собирает неподписанный IPA.

## Структура

```
Hehe/
├── App/
├── Core/
├── Models/
├── Services/
├── SharedUI/
└── Features/
```

Оригинальный репозиторий: [hehe-ios](https://github.com/lanc1r-png/hehe-ios)
