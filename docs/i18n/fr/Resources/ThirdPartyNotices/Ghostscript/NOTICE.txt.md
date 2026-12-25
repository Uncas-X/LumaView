Ghostscript 10.08.0 (2026-09-08)

<!-- doc-navigation:start -->
[Documentation](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **Français** · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

Copyright (C) 2026 Artifex Software, Inc. Tous droits réservés.

Cet exécutable distinct est fourni sous GNU AGPL version 3 ou ultérieure,
sans garantie. Voir Ghostscript-LICENSE.txt et AGPL-3.0.txt. L’exception
d’incorporation de polices de cette version est conservée dans Ghostscript-LICENSE.txt.
La version source correspondante complète et non modifiée et le script sont
inclus dans le paquet source de LumaView qui l’accompagne :

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

SHA-256 des sources :
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

Source officielle :
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

Ce logiciel repose en partie sur les travaux de l’Independent JPEG Group.
Il utilise la bibliothèque FreeType ; voir les mentions FreeType fournies.
Les dépendances sources incluent zlib, Brotli, Little CMS, JBIG2dec,
OpenJPEG, libtiff et libpng. Leurs mentions de licence originales sont reproduites
dans ce dossier. Le copyright Adobe CMap et les mentions de redistribution sont
conservés dans Adobe-CMap-Copyrights.txt ; les mentions originales de chaque fichier
restent également dans l’archive source correspondante.

L’interpréteur s’exécute comme processus distinct. La compilation utilise les ressources
ROM internes et seulement libSystem du système ; aucune installation distincte de
Ghostscript, fontconfig ou Homebrew n’est nécessaire. Aucun correctif du code source
n’est appliqué. Toutes les options de configuration figurent dans le script fourni.

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

LumaView exécute jbig2dec 0.20 dans un processus distinct. Le code source inchangé se trouve dans le dossier `jbig2dec/` de la même archive source de Ghostscript.

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

Les deux extensions autonomes du Finder sont liées directement à jbig2dec 0.20 et distribuées sous licence AGPL-3.0-or-later sans garantie. Cette version inclut leur code source complet et les scripts de compilation.

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
