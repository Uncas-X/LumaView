Ghostscript 10.08.0 (2026-09-08)

<!-- doc-navigation:start -->
[Документация](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **Русский** · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

Copyright (C) 2026 Artifex Software, Inc. Все права защищены.

Этот отдельный исполняемый файл поставляется по GNU AGPL версии 3 или новее,
без гарантий. См. Ghostscript-LICENSE.txt и AGPL-3.0.txt. Исключение исходного
выпуска для встраивания шрифтов сохранено в Ghostscript-LICENSE.txt.
Полный неизменённый соответствующий выпуск исходников и скрипт сборки
включены в сопутствующий пакет исходников LumaView:

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

SHA-256 исходников:
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

Официальный источник:
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

Это ПО частично основано на работе Independent JPEG Group.
Оно использует библиотеку FreeType; см. приложенные уведомления FreeType.
Встроенные исходные зависимости включают zlib, Brotli, Little CMS, JBIG2dec,
OpenJPEG, libtiff и libpng. Их оригинальные лицензионные уведомления воспроизведены
в этом каталоге. Авторские права и условия распространения Adobe CMap
сохранены в Adobe-CMap-Copyrights.txt; исходные уведомления отдельных файлов также остаются
в соответствующем исходном архиве.

Интерпретатор запускается отдельным процессом. Сборка использует внутренние
ROM-ресурсы и только системную libSystem; отдельная установка
Ghostscript, fontconfig или Homebrew не требуется. Патчи исходников
не применяются. Все параметры настройки есть в прилагаемом скрипте сборки.

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

LumaView запускает jbig2dec 0.20 в отдельном процессе. Неизменённый исходный код находится в каталоге `jbig2dec/` того же архива исходников Ghostscript.

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

Оба автономных расширения Finder напрямую используют библиотеку jbig2dec 0.20 и распространяются по лицензии AGPL-3.0-or-later без гарантий. Полный исходный код и сценарии сборки включены в этот выпуск.

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
