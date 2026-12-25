Ghostscript 10.08.0 (2026-09-08)

<!-- doc-navigation:start -->
[Dokumentacja](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **Polski**
<!-- doc-navigation:end -->

Copyright (C) 2026 Artifex Software, Inc. Wszelkie prawa zastrzeżone.

Ten osobny program dostarczany jest na GNU AGPL wersja 3 lub nowsza,
bez gwarancji. Patrz Ghostscript-LICENSE.txt i AGPL-3.0.txt. Wyjątek osadzania
fontów ze źródłowego wydania zachowano w Ghostscript-LICENSE.txt.
Pełne, niezmienione odpowiadające źródła i skrypt kompilacji
są w dołączonym pakiecie źródłowym LumaView:

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

SHA-256 źródła:
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

Oficjalne źródło:
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

Oprogramowanie opiera się częściowo na pracy Independent JPEG Group.
Używa biblioteki FreeType; patrz dołączone informacje FreeType.
Dołączone zależności źródłowe obejmują zlib, Brotli, Little CMS, JBIG2dec,
OpenJPEG, libtiff i libpng. Oryginalne informacje licencyjne odtworzono
w tym katalogu. Prawa i warunki redystrybucji Adobe CMap
zachowano w Adobe-CMap-Copyrights.txt; oryginalne informacje per plik również pozostają
w odpowiadającym archiwum źródeł.

Interpreter jest uruchamiany osobno. Kompilacja używa wewnętrznych
zasobów ROM i tylko systemowej libSystem; osobna instalacja
Ghostscript, fontconfig ani Homebrew nie jest potrzebna. Nie zastosowano łat
kodu źródłowego. Pełne opcje są w dołączonym skrypcie kompilacji.

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

LumaView uruchamia jbig2dec 0.20 jako oddzielny proces. Niezmieniony kod źródłowy znajduje się w katalogu `jbig2dec/` tego samego archiwum źródeł Ghostscript.

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

Oba niezależne rozszerzenia Findera są bezpośrednio połączone z biblioteką jbig2dec 0.20 i rozpowszechniane na licencji AGPL-3.0-or-later bez gwarancji. To wydanie zawiera pełny kod źródłowy i skrypty kompilacji.

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
