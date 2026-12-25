Ghostscript 10.08.0 ‏(2026-09-08)

<!-- doc-navigation:start -->
[فهرس الوثائق](../../../INDEX.md) · [简体中文](../../../../zh-Hans/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [繁體中文](../../../../zh-Hant/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [English](../../../../en/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [日本語](../../../../ja/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [한국어](../../../../ko/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Français](../../../../fr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Deutsch](../../../../de/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Español](../../../../es/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Italiano](../../../../it/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Português (Brasil)](../../../../pt-BR/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Русский](../../../../ru/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · **العربية** · [हिन्दी](../../../../hi/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Türkçe](../../../../tr/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Nederlands](../../../../nl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md) · [Polski](../../../../pl/Resources/ThirdPartyNotices/Ghostscript/NOTICE.txt.md)
<!-- doc-navigation:end -->

حقوق النشر (C) 2026 Artifex Software, Inc. جميع الحقوق محفوظة.

يُقدَّم هذا الملف التنفيذي المستقل بموجب GNU AGPL الإصدار 3 أو أحدث،
دون ضمان. راجع Ghostscript-LICENSE.txt وAGPL-3.0.txt. حُفظ استثناء تضمين الخطوط
الخاص بإصدار المصدر في Ghostscript-LICENSE.txt.
يتضمن مصدر LumaView المرافق إصدار المصدر المطابق الكامل غير المعدل
وبرنامج بنائه في:

  ThirdParty/sources/ghostscript-10.08.0.tar.xz
  ThirdParty/sources/SHA256SUMS-Ghostscript
  ThirdParty/README-Ghostscript.md
  tools/build-document-tools.sh

بصمة المصدر SHA-256:
c20492bc8ebb96c87fa2e52a0926e1cda8cde95d66145e018ac713fed5da38cf

المصدر الرسمي:
https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/tag/gs10080

يعتمد هذا البرنامج جزئيًا على عمل Independent JPEG Group.
يستخدم مكتبة FreeType؛ راجع إشعارات FreeType المضمّنة.
تشمل اعتماديات المصدر zlib وBrotli وLittle CMS وJBIG2dec،
وOpenJPEG وlibtiff وlibpng. أُعيد نشر إشعارات رخصها الأصلية
في هذا المجلد. تُحفظ إشعارات حقوق Adobe CMap وإعادة التوزيع
في Adobe-CMap-Copyrights.txt؛ وتبقى الإشعارات الأصلية لكل ملف أيضًا
في أرشيف المصدر المطابق.

يُستدعى المفسّر كعملية مستقلة. يستخدم البناء موارد ROM الداخلية
وlibSystem الخاصة بالنظام فقط؛ ولا يحتاج تثبيتًا منفصلًا لـ
Ghostscript أوfontconfig أوHomebrew. لا تُطبّق رقع على المصدر.
توجد خيارات التهيئة الكاملة في برنامج البناء المرافق.

**jbig2dec 0.20 (AGPL-3.0-or-later)**

Copyright (C) 2001-2023 Artifex Software, Inc.

يشغّل LumaView برنامج jbig2dec 0.20 في عملية مستقلة. توجد الشفرة المصدرية الأصلية دون تعديل في مجلد `jbig2dec/` ضمن أرشيف مصدر Ghostscript نفسه.

`tools/build-jbig2dec.sh` · `jbig2dec-LICENSE.txt` · `jbig2dec-COPYING.txt`

ترتبط إضافتا Finder المستقلتان مباشرة بمكتبة jbig2dec 0.20 وتُوزّعان بموجب ترخيص AGPL-3.0-or-later دون ضمان. يشمل هذا الإصدار الشفرة المصدرية الكاملة ونصوص البناء.

[QuickLook/](https://github.com/Uncas-X/LumaView/tree/v1.8.1/QuickLook) · `tools/quicklook-decoder.sh` · `tools/build-quicklook.sh`
