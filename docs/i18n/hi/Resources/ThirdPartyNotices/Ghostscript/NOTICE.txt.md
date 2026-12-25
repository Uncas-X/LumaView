Ghostscript 10.08.0 (2026-09-08)

<!-- doc-navigation:start -->
[दस्तावेज़ सूची](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [العربية](../../../../ar/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **हिन्दी** · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

कॉपीराइट (C) 2026 Artifex Software, Inc. सर्वाधिकार सुरक्षित।

यह अलग निष्पादन योग्य प्रोग्राम GNU AGPL संस्करण 3 या बाद के संस्करण के अंतर्गत,
बिना किसी वारंटी के, दिया जाता है। Ghostscript-LICENSE.txt और AGPL-3.0.txt देखें।
स्रोत रिलीज़ का फ़ॉन्ट एम्बेडिंग अपवाद Ghostscript-LICENSE.txt में सुरक्षित रखा गया है।
पूरा, अपरिवर्तित संबंधित स्रोत रिलीज़ और बिल्ड स्क्रिप्ट
साथ दिए गए LumaView स्रोत पैकेज में शामिल हैं:

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

स्रोत का SHA-256:
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

आधिकारिक स्रोत:
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

इस सॉफ़्टवेयर का एक भाग Independent JPEG Group के कार्य पर आधारित है।
यह FreeType लाइब्रेरी का उपयोग करता है; साथ दिए गए FreeType नोटिस देखें।
साथ दिए गए स्रोत की निर्भरताओं में zlib, Brotli, Little CMS, JBIG2dec,
OpenJPEG, libtiff और libpng शामिल हैं। इनके मूल लाइसेंस नोटिस इस निर्देशिका में हैं।
Adobe CMap के कॉपीराइट और पुनर्वितरण नोटिस Adobe-CMap-Copyrights.txt में सुरक्षित हैं;
प्रत्येक मूल फ़ाइल के नोटिस भी संबंधित स्रोत संग्रह में मौजूद हैं।

इंटरप्रेटर अलग प्रक्रिया में चलता है। इस बिल्ड में आंतरिक ROM संसाधन और
केवल सिस्टम का libSystem इस्तेमाल होता है; अलग से Ghostscript,
fontconfig या Homebrew स्थापित करने की आवश्यकता नहीं है। स्रोत कोड में कोई पैच नहीं लगाया गया है।
सभी कॉन्फ़िगरेशन विकल्प साथ दी गई बिल्ड स्क्रिप्ट में हैं।

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

LumaView अलग प्रक्रिया में jbig2dec 0.20 चलाता है। मूल सोर्स कोड बिना बदलाव के उसी Ghostscript सोर्स आर्काइव की `jbig2dec/` डायरेक्टरी में है।

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

दोनों स्वतंत्र Finder एक्सटेंशन सीधे jbig2dec 0.20 से जुड़े हैं और AGPL-3.0-or-later के अंतर्गत बिना वारंटी के वितरित किए जाते हैं। इस रिलीज़ में पूरा सोर्स कोड और बिल्ड स्क्रिप्ट शामिल हैं।

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
