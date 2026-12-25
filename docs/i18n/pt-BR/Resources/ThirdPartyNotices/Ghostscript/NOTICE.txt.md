Ghostscript 10.08.0 (2026-09-08)

<!-- doc-navigation:start -->
[Documentação](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **Português (Brasil)** · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

Copyright (C) 2026 Artifex Software, Inc. Todos os direitos reservados.

Este executável separado é fornecido sob GNU AGPL versão 3 ou posterior,
sem garantia. Consulte Ghostscript-LICENSE.txt e AGPL-3.0.txt. A exceção de
incorporação de fontes da versão original é mantida em Ghostscript-LICENSE.txt.
A versão completa e não modificada do código-fonte correspondente e o script de compilação
estão incluídos no pacote de código-fonte do LumaView que acompanha o aplicativo:

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

SHA-256 do código-fonte:
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

Fonte oficial:
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

Este software se baseia em parte no trabalho do Independent JPEG Group.
Ele usa a biblioteca FreeType; consulte os avisos FreeType incluídos.
As dependências de código-fonte incluídas contêm zlib, Brotli, Little CMS, JBIG2dec,
OpenJPEG, libtiff e libpng. Seus avisos de licença originais são reproduzidos
neste diretório. Os avisos de direitos autorais e redistribuição do Adobe CMap são
preservados em Adobe-CMap-Copyrights.txt; os avisos originais de cada arquivo também
permanecem no arquivo de código-fonte correspondente.

O interpretador é chamado como um processo separado. A compilação usa recursos
ROM internos e apenas a libSystem do sistema; não exige uma instalação separada
de Ghostscript, fontconfig ou Homebrew. Nenhum patch é aplicado ao código-fonte.
Todas as opções de configuração constam no script de compilação que o acompanha.

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

O LumaView executa o jbig2dec 0.20 em um processo separado. O código-fonte sem alterações está no diretório `jbig2dec/` do mesmo pacote de código-fonte do Ghostscript.

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

As duas extensões independentes do Finder são vinculadas diretamente ao jbig2dec 0.20 e distribuídas sob a licença AGPL-3.0-or-later sem garantia. Esta versão inclui o código-fonte completo e os scripts de compilação.

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
