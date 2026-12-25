Ghostscript 10.08.0 (2026-09-08)

<!-- doc-navigation:start -->
[Documentación](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **Español** · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

Copyright (C) 2026 Artifex Software, Inc. Todos los derechos reservados.

Este ejecutable independiente se proporciona bajo GNU AGPL versión 3 o posterior,
sin garantía. Véanse Ghostscript-LICENSE.txt y AGPL-3.0.txt. La excepción
para incrustar fuentes de esta versión se conserva en Ghostscript-LICENSE.txt.
La versión fuente correspondiente, completa y sin modificaciones, y el script de compilación
se incluyen en el paquete fuente de LumaView adjunto:

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

SHA-256 del código fuente:
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

Fuente oficial:
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

Este software se basa en parte en el trabajo del Independent JPEG Group.
Utiliza la biblioteca FreeType; véanse los avisos de FreeType incluidos.
Las dependencias fuente incluidas comprenden zlib, Brotli, Little CMS, JBIG2dec,
OpenJPEG, libtiff y libpng. Sus avisos de licencia originales se reproducen
en este directorio. Los avisos de copyright y redistribución de Adobe CMap se
conservan en Adobe-CMap-Copyrights.txt; los avisos originales de cada archivo también
permanecen en el archivo fuente correspondiente.

El intérprete se ejecuta como un proceso independiente. La compilación usa recursos
ROM internos y únicamente libSystem del sistema; no requiere una instalación aparte
de Ghostscript, fontconfig ni Homebrew. No se aplican parches al código fuente.
Todas las opciones de configuración figuran en el script de compilación adjunto.

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

LumaView ejecuta jbig2dec 0.20 en un proceso independiente. El código fuente sin modificar está en el directorio `jbig2dec/` del mismo archivo de fuentes de Ghostscript.

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

Las dos extensiones independientes del Finder se enlazan directamente con jbig2dec 0.20 y se distribuyen bajo AGPL-3.0-or-later sin garantía. Esta versión incluye todo su código fuente y los scripts de compilación.

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
