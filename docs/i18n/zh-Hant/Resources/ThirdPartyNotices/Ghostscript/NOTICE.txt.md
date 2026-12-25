Ghostscript 10.08.0（2026-09-08）

<!-- doc-navigation:start -->
[文件目錄](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **繁體中文** · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

著作權 (C) 2026 Artifex Software, Inc. 保留所有權利。

此獨立執行檔依 GNU AGPL 第 3 版或更新版本提供，
不附任何保證。請參閱 Ghostscript-LICENSE.txt 與 AGPL-3.0.txt。原始碼
發行版本的字型嵌入例外條款保留於 Ghostscript-LICENSE.txt。
完整且未修改的對應原始碼發行版本與建置指令碼
包含在隨附的 LumaView 原始碼套件中：

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

原始碼 SHA-256：
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

官方來源：
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

本軟體部分基於 Independent JPEG Group 的成果。
本軟體使用 FreeType 函式庫；請參閱隨附的 FreeType 聲明。
隨附的原始碼相依項目包含 zlib、Brotli、Little CMS、JBIG2dec、
OpenJPEG、libtiff 與 libpng。其原始授權聲明均重現
於本目錄。Adobe CMap 著作權與再散布聲明
保留於 Adobe-CMap-Copyrights.txt；各檔案的原始聲明也保留
於對應原始碼封存檔中。

解譯器以獨立程序呼叫。建置僅使用內部
ROM 資源與系統 libSystem；不需要另外安裝
Ghostscript、fontconfig 或 Homebrew。未套用原始碼修補。
完整設定選項位於隨附的建置指令碼中。

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

應用程式以獨立的 jbig2dec 0.20 程序解碼。未經修改的原始碼位於同一 Ghostscript 原始碼套件的 `jbig2dec/` 目錄。

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

兩個獨立的 Finder 延伸功能直接連結 jbig2dec 0.20，均以 AGPL-3.0-or-later 發布，不提供擔保。此版本包含完整原始碼和建置指令碼。

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
