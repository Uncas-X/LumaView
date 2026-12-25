Ghostscript 10.08.0 (2026-09-08)

<!-- doc-navigation:start -->
[Dokumentation](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **Deutsch** · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

Copyright (C) 2026 Artifex Software, Inc. Alle Rechte vorbehalten.

Diese separate ausführbare Datei wird unter GNU AGPL Version 3 oder höher
und ohne Gewährleistung bereitgestellt. Siehe Ghostscript-LICENSE.txt und AGPL-3.0.txt.
Die Ausnahme zur Schrifteinbettung der Quellversion bleibt in Ghostscript-LICENSE.txt erhalten.
Die vollständige, unveränderte entsprechende Quellversion und das Build-Skript
sind im beiliegenden LumaView-Quellpaket enthalten:

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

SHA-256 des Quellarchivs:
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

Offizielle Quelle:
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

Diese Software basiert teilweise auf der Arbeit der Independent JPEG Group.
Sie verwendet die FreeType-Bibliothek; siehe die beiliegenden FreeType-Hinweise.
Die eingebundenen Quellabhängigkeiten umfassen zlib, Brotli, Little CMS, JBIG2dec,
OpenJPEG, libtiff und libpng. Ihre ursprünglichen Lizenzhinweise sind
in diesem Verzeichnis wiedergegeben. Adobe-CMap-Urheberrechts- und Weitergabehinweise
bleiben in Adobe-CMap-Copyrights.txt erhalten; ursprüngliche Hinweise pro Datei
verbleiben außerdem im entsprechenden Quellarchiv.

Der Interpreter wird als separater Prozess aufgerufen. Der Build verwendet interne
ROM-Ressourcen und ausschließlich die Systembibliothek libSystem; eine separate
Installation von Ghostscript, fontconfig oder Homebrew ist nicht nötig. Quellcode-Patches
werden nicht angewendet. Alle Konfigurationsoptionen stehen im beiliegenden Build-Skript.

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

LumaView startet jbig2dec 0.20 als separaten Prozess. Der unveränderte Quellcode liegt im Verzeichnis `jbig2dec/` desselben Ghostscript-Quellarchivs.

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

Beide eigenständigen Finder-Erweiterungen binden jbig2dec 0.20 direkt ein und werden unter AGPL-3.0-or-later ohne Gewährleistung vertrieben. Der vollständige Quellcode und die Build-Skripte sind in dieser Version enthalten.

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
