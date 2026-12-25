Ghostscript 10.08.0 (2026-09-08)

<!-- doc-navigation:start -->
[Documentazione](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **Italiano** · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

Copyright (C) 2026 Artifex Software, Inc. Tutti i diritti riservati.

Questo eseguibile separato è fornito secondo GNU AGPL versione 3 o successiva,
senza garanzia. Vedere Ghostscript-LICENSE.txt e AGPL-3.0.txt. L’eccezione
per incorporare caratteri della versione sorgente è conservata in Ghostscript-LICENSE.txt.
La versione sorgente corrispondente completa e non modificata e lo script di compilazione
sono inclusi nel pacchetto sorgente LumaView allegato:

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

SHA-256 dei sorgenti:
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

Fonte ufficiale:
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

Questo software si basa in parte sul lavoro dell’Independent JPEG Group.
Utilizza la libreria FreeType; vedere gli avvisi FreeType inclusi.
Le dipendenze sorgente incluse comprendono zlib, Brotli, Little CMS, JBIG2dec,
OpenJPEG, libtiff e libpng. I loro avvisi di licenza originali sono riprodotti
in questa directory. Gli avvisi di copyright e ridistribuzione di Adobe CMap sono
conservati in Adobe-CMap-Copyrights.txt; gli avvisi originali dei singoli file restano
anche nell’archivio sorgente corrispondente.

L’interprete viene avviato come processo separato. La compilazione usa risorse
ROM interne e solo libSystem del sistema; non richiede un’installazione separata
di Ghostscript, fontconfig o Homebrew. Non sono applicate patch al codice sorgente.
Tutte le opzioni di configurazione si trovano nello script di compilazione allegato.

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

LumaView esegue jbig2dec 0.20 in un processo separato. Il codice sorgente originale si trova nella directory `jbig2dec/` dello stesso archivio dei sorgenti di Ghostscript.

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

Le due estensioni autonome del Finder sono collegate direttamente a jbig2dec 0.20 e distribuite con licenza AGPL-3.0-or-later senza garanzie. Questa versione include il codice sorgente completo e gli script di compilazione.

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
