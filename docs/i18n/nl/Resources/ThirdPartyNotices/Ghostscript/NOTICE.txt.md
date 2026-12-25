Ghostscript 10.08.0 (2026-09-08)

<!-- doc-navigation:start -->
[Documentatie](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **Nederlands** · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

Copyright (C) 2026 Artifex Software, Inc. Alle rechten voorbehouden.

Deze aparte executable wordt geleverd onder GNU AGPL versie 3 of later,
zonder garantie. Zie Ghostscript-LICENSE.txt en AGPL-3.0.txt. De fontinsluitings-
uitzondering uit de bronrelease staat ongewijzigd in Ghostscript-LICENSE.txt.
De volledige ongewijzigde bijbehorende bronrelease en het bouwscript
zitten in het bijgevoegde LumaView-bronpakket:

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

Bron-SHA-256:
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

Officiële bron:
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

Deze software is deels gebaseerd op werk van de Independent JPEG Group.
Deze software gebruikt FreeType; zie de bijgevoegde FreeType-meldingen.
Gebundelde bronafhankelijkheden omvatten zlib, Brotli, Little CMS, JBIG2dec,
OpenJPEG, libtiff en libpng. Hun oorspronkelijke licentiemeldingen staan
in deze map. Adobe CMap-copyright- en distributiemeldingen zijn
bewaard in Adobe-CMap-Copyrights.txt; oorspronkelijke meldingen per bestand blijven ook
in het bijbehorende bronarchief.

De interpreter wordt als apart proces aangeroepen. De build gebruikt interne
ROM-resources en alleen systeem-libSystem; een aparte installatie van
Ghostscript, fontconfig of Homebrew is niet nodig. Er worden geen broncodepatches
toegepast. Alle configuratieopties staan in het bijgevoegde bouwscript.

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

LumaView voert jbig2dec 0.20 uit als een afzonderlijk proces. De ongewijzigde broncode staat in de map `jbig2dec/` in hetzelfde Ghostscript-bronarchief.

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

Beide zelfstandige Finder-extensies zijn rechtstreeks gekoppeld aan jbig2dec 0.20 en worden zonder garantie verspreid onder AGPL-3.0-or-later. Deze versie bevat de volledige broncode en bouwscripts.

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
