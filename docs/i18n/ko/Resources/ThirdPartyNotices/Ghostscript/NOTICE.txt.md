Ghostscript 10.08.0 (2026-09-08)

<!-- doc-navigation:start -->
[문서 목록](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **한국어** · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

Copyright (C) 2026 Artifex Software, Inc. 모든 권리 보유.

이 독립 실행 파일은 GNU AGPL 버전 3 이상으로 제공하며
보증하지 않습니다. Ghostscript-LICENSE.txt와 AGPL-3.0.txt를 보세요. 소스
배포본의 글꼴 포함 예외는 Ghostscript-LICENSE.txt에 유지됩니다.
변경하지 않은 전체 대응 소스 배포본과 빌드 스크립트는
함께 제공하는 LumaView 소스 패키지에 있습니다:

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

소스 SHA-256:
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

공식 소스:
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

이 소프트웨어는 일부 Independent JPEG Group의 작업에 기반합니다.
FreeType 라이브러리를 사용합니다. 동봉한 FreeType 고지를 참고하세요.
동봉 소스 의존성은 zlib, Brotli, Little CMS, JBIG2dec,
OpenJPEG, libtiff, libpng를 포함하며 원래 라이선스 고지는
이 폴더에 재현했습니다. Adobe CMap 저작권·재배포 고지는
Adobe-CMap-Copyrights.txt에 보존하며 원래 파일별 고지도
대응 소스 압축 파일에 남아 있습니다.

해석기는 독립 프로세스로 호출합니다. 빌드는 내부
ROM 리소스와 시스템 libSystem만 사용하므로 별도
Ghostscript, fontconfig, Homebrew 설치가 필요 없습니다. 소스 패치는
적용하지 않았으며 전체 구성 옵션은 동봉 빌드 스크립트에 있습니다.

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

LumaView는 jbig2dec 0.20을 별도 프로세스로 실행합니다. 수정하지 않은 소스는 동일한 Ghostscript 소스 압축 파일의 `jbig2dec/` 디렉터리에 있습니다.

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

두 독립 Finder 확장은 jbig2dec 0.20을 직접 링크하며 AGPL-3.0-or-later에 따라 보증 없이 배포됩니다. 이 릴리스에는 전체 소스와 빌드 스크립트가 포함되어 있습니다.

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
