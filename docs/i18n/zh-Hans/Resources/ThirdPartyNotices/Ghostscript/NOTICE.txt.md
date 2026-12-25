Ghostscript 10.08.0（2026-09-08）

<!-- doc-navigation:start -->
[文档目录](../../../INDEX.md) · **简体中文** · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

版权所有 (C) 2026 Artifex Software, Inc. 保留所有权利。

此独立可执行文件按 GNU AGPL 第 3 版或更新版本提供，
不附带保证。见 Ghostscript-LICENSE.txt 与 AGPL-3.0.txt。
源码发行版中的字体嵌入例外保留在 Ghostscript-LICENSE.txt。
完整、未经修改的对应源码发行版及构建脚本
随附在 LumaView 源码包中：

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

源码 SHA-256：
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

官方来源：
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

本软件的一部分基于 Independent JPEG Group 的成果。
本软件使用 FreeType 库；见随附的 FreeType 声明。
随附源码依赖包括 zlib、Brotli、Little CMS、JBIG2dec、
OpenJPEG、libtiff 和 libpng。它们原有的许可证声明在本目录中重现。
Adobe CMap 版权和再分发声明保留于 Adobe-CMap-Copyrights.txt；
各源文件原有声明也仍在对应源码归档中。

解释器作为独立进程调用。构建使用内置 ROM 资源，
只依赖系统 libSystem；无需另装 Ghostscript、fontconfig 或 Homebrew。
没有对源码应用补丁。完整配置选项见随附的构建脚本。

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

应用使用独立的 jbig2dec 0.20 进程解码。未经修改的源码位于同一 Ghostscript 源码包的 `jbig2dec/` 目录。

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

两个独立的 Finder 扩展直接链接 jbig2dec 0.20，均以 AGPL-3.0-or-later 发布，不提供担保。完整源码和构建脚本随本版提供。

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
