# LumaView 1.8.2

<!-- language-navigation:start -->
**简体中文** · [English](docs/readme/README.en.md) · [繁體中文](docs/readme/README.zh-Hant.md) · [日本語](docs/readme/README.ja.md) · [한국어](docs/readme/README.ko.md) · [Français](docs/readme/README.fr.md) · [Deutsch](docs/readme/README.de.md) · [Español](docs/readme/README.es.md) · [Italiano](docs/readme/README.it.md) · [Português (Brasil)](docs/readme/README.pt-BR.md) · [Русский](docs/readme/README.ru.md) · [العربية](docs/readme/README.ar.md) · [हिन्दी](docs/readme/README.hi.md) · [Türkçe](docs/readme/README.tr.md) · [Nederlands](docs/readme/README.nl.md) · [Polski](docs/readme/README.pl.md)
<!-- language-navigation:end -->

**[下载 macOS 应用](https://github.com/Uncas-X/LumaView/releases/latest/download/LumaView-macOS.zip)** · [版本与更新说明](https://github.com/Uncas-X/LumaView/releases) · [完整文档目录](docs/i18n/zh-Hans/INDEX.md)

支持 macOS Monterey 12.0+，同一个安装包兼容 Intel 与 Apple Silicon。下载 ZIP 后解压，将 `LumaView.app` 拖入“应用程序”即可安装。

一款 macOS 原生媒体查看器，以 Picasa Photo Viewer 的快捷看图习惯为参考，支持同文件夹浏览、缩放、拖动、旋转、胶片带、全屏和幻灯片。1.5 加入音频封面与真实波形、多页文档导航、随缩放绘制的矢量画布，以及默认跟随系统的多语言设置。采用独立名称与原创图标，不宣称与历史版 Picasa 的全部功能和交互完全一致。

1.8.2 将最低系统版本降至 macOS Monterey 12.0。主程序、内置解码工具和 Finder 扩展均提供 Intel 与 Apple Silicon 版本。视频缩略图和复制当前帧改用 Monterey 支持的异步取帧接口。

1.8.1 为 Finder 增加了 JBIG2 首页缩略图。选中文件按空格键即可快速查看，多页文件还能翻页。若安装后仍显示旧图标，请退出登录后重新登录。依赖外部字典的 `.jb2e` 请用 LumaView 打开。

1.8.0 支持单页和多页 JBIG2（`.jbig2`、`.jb2`），可查看缩略图、缩放、旋转、翻页和复制当前页。打开从 PDF 导出的 `.jb2e` 时，如果有同名 `.jb2g` 字典，请把它放在同一文件夹。 [1.8.0 · 验证记录](Tests/JBIG2-1.8.0-results.txt)

1.7.2 统一图片透明区域的显示：PNG、GIF、PSD / PSB 等栅格图片直接露出当前查看背景，阴影随实际图像轮廓和透明度变化，不再显示灰白格或整张透明画布的矩形阴影。PDF 等文档仍按白色纸面显示。

1.7.1 的 PSD / PSB 预览优化继续保留：胶片带优先读取有效的内嵌 JPEG，主图仍解码真正的兼容合成图；RLE 使用分块读取，并修复部分带 ICC 配置的小尺寸合成图无法生成缩略图的问题。

## 使用与安装

需要 macOS Monterey 12.0 或更新系统，支持 Intel 与 Apple Silicon。

1. 从 [Releases](https://github.com/Uncas-X/LumaView/releases) 下载 `LumaView-macOS.zip`，解压后将 `LumaView.app` 拖入“应用程序”文件夹并打开。
2. 拖入图片、视频、音频或文件夹，也可以按 `⌘O` 选择文件。单独打开一个文件时会列出同文件夹的媒体，多选时浏览所选文件。文件夹只扫描当前层，不递归扫描子文件夹。
3. 在 Finder 中也可以右键文件，选择“打开方式 → LumaView”。

本地构建使用临时签名，未进行 Apple 公证。如果其他 Mac 的 Gatekeeper 拦截下载的副本，可在确认来源后使用系统“隐私与安全性”中的允许打开选项。

## 默认打开方式

选择 **LumaView → 默认打开方式…**，按 `⌘,`，或从“更多”菜单打开设置。格式按图片、矢量 / 文档、视频、音频分组，可搜索并勾选，再点击“设为所选格式的默认应用”。弹窗每次打开、应用重新激活及设置完成后，读取系统实际关联：勾选表示该组已全部由当前 LumaView 打开，横线表示部分类型已关联或仍指向另一个副本。系统关联跨重启保留；尚未应用的临时勾选不会冒充已成功设置。顶部“全选所有格式”覆盖所有图片、矢量文档、视频和音频，不受搜索条件影响；分类内仍可单独全选。清空仅清除本次选择，不取消已经存在的系统默认关联。

设置会显示进度，并逐项回读系统结果。取消会停止后续设置，已经完成的更改仍会保留。格式列表表示可选择的文件关联，不代表每种内部编码或每个文件都经过实测；具体范围见 [格式与预览说明](FORMATS.md)。

## 查看与播放

首次打开文件会展开到当前屏幕可用区域，按 `F` 进入全屏。底部胶片带可直接切换文件；操作栏在鼠标停留于画面区域一段时间后隐藏，移动鼠标即可显示。

1.5.2 修复连续浏览大文件夹时缩略图空白或反复闪烁的问题：当前可见缩略图独立保留，离屏加载及时取消；更换文件夹后旧结果不会写入新列表。无法解码的文件显示稳定占位图，重新进入该范围时可再次尝试。

图片和视频都可以缩放、拖动、旋转和全屏。窗口、切图、缩放与旋转采用短暂平滑过渡，连续操作可以打断过渡。开启系统“减少动态效果”后会停用这些自定义过渡，动图仍正常播放。默认使用半透明毛玻璃背景；按空格切换毛玻璃、深色和浅色。

栅格图片的透明区域使用统一规则：显示当前背景，阴影只跟随有内容的像素，半透明边缘保留其透明度；GIF / APNG 播放时阴影随每帧变化。复制图片仍保留原图透明像素，不包含查看器背景或阴影。

音视频的播放、停止、进度和音量控件位于胶片带上方。打开后自动播放，播放结束停留在结尾，按 `P` 可以重播；`S` 停止并回到开头。下方的幻灯片按钮与音视频播放按钮独立：`⌘4` 开启连续播放后，图片按设定间隔切换，音视频等待播放完毕再切换。单独播放音视频不会自动跳到下一项。

优先使用 macOS 原生播放。系统无法直接播放时，应用使用内置的通用版 FFmpeg 9.0.2 和 dav1d 1.5.3，在本机准备兼容文件；符合条件时先尝试更换容器，再尝试转码。无需另装播放器、Homebrew 或解码包，也不访问网络。兼容播放需等待整个文件准备完成，期间显示进度；切换文件或关闭窗口可取消准备。长视频的首次准备可能需要较长时间和额外磁盘空间。

`C` 或“更多”菜单可设置循环浏览、滚轮行为、背景关闭、胶片带、排序及幻灯片间隔（2、3、5、8、10 秒）。滚轮默认缩放，按住 `Ctrl` 临时切换为浏览文件；如果将滚轮默认设为浏览，`Ctrl` 则临时缩放。“点击画面外背景关闭”默认开启。这些偏好保存在本机。

## 右键菜单与复制

在主画面右键单击（或 Ctrl 单击），可选择“打开方式 → 应用 / 其他应用…”或“在 Finder 中显示”。打开方式只针对这次打开，不改动默认关联；无法解码的文件也可以用这两个选项处理。

- 图片：选择“复制图片”。保留当前视图的旋转方向与透明像素，复制整张当前解码图，不截取工具栏或缩放后的屏幕区域。
- 视频：选择“复制当前帧”。复制打开右键菜单时的对应视频帧，保留视频方向及视图旋转，不改变播放位置和播放状态。
- PDF / PDF 兼容 AI：在页面中的位图上右键可“复制此图片”，也可“复制当前页”。缩放、拖动及旋转后仍按实际点击位置识别。普通文字和矢量区域不当作图片；复杂蒙版或颜色空间会复制该图片区域的可见效果，可能包含该区域的叠加文字。扫描为一张图片的页面会按整张扫描图复制。
- `⌘C` 复制当前图片、当前视频帧或当前文档页；音频不提供图片复制。剪贴板提供 PNG 和 TIFF，切换文件 / 页面或关闭后，旧复制结果不会覆盖剪贴板。

复制文档和内嵌图片生成最长边至多 8192 像素、约 3200 万像素的位图，不会把 PDF/SVG 矢量指令写入剪贴板。大图片若正在显示有界预览，复制的是该预览。PDF 图片扫描有复杂度限制；图案填充中的图片等特殊结构可能不能单独选取，仍可复制当前页。

标准 SVG 1.0/1.1 文件头可离线解析，不加载外部 DTD。1.7 内置 Ghostscript 10.08.0，将 EPS / PostScript 和旧版 PostScript AI 转为保留路径、文本及嵌入图片的 PDF，主画面随缩放重新绘制矢量；多页 PS 沿用现有内页导航。无需安装额外软件。转换失败但存在有效内嵌 TIFF 的 EPS 仍可回退预览，并明确标为 TIFF。原文件中的位图不会变成矢量。

## 音频、文档与语言

音频有内嵌封面时，主画面优先显示封面；没有可用封面时，异步分析实际采样并显示整段音频的波形。分析期间先显示占位图，播放无需等待波形完成。音频和视频的胶片带右下角统一显示 `▶ 时长`，使用相同的字体、底色和位置；尚未读出时显示 `▶ –:––`。封面来自文件内嵌元数据，不从网络或同目录搜索图片。

PDF、PDF 兼容 AI 和多页 TIFF / JBIG2 支持内页浏览。较小的内页缩略图、页码进度条及当前页 / 总页数位于文件胶片带上方。按 `↑` 聚焦内页，按 `↓` 聚焦文件；当前层选中缩略图的橙色边框标出焦点，另一层以灰色边框保留选中状态；不额外显示“内页 / 文件”标签。`←` / `→`、`J` / `K` 和 `Home` / `End` 操作当前焦点。点击某一层也会聚焦该层。内页到达首尾会停住，不会意外跳到其他文件。下方上一 / 下一文件按钮始终切换文件。隐藏文件胶片带时，内页导航仍保留。

PDF、SVG 以及 PDF 兼容 AI 使用原始矢量指令按当前缩放绘制可见区域，不再放大固定预览图。透明文档区域显示纯白纸面，没有棋盘格。切换内页时，完整新页准备好后再做整页淡入过渡，后台矢量细节绘制不会留下逐块出现的空白。文件内部嵌入的照片等位图仍受其原始分辨率限制。

选择 **LumaView → 语言…**，也可从“更多”菜单打开。默认跟随系统，支持简体中文、繁体中文、英语、日语、韩语、法语、德语、西班牙语、意大利语、葡萄牙语、俄语、阿拉伯语、印地语、土耳其语、荷兰语和波兰语。应用菜单、工具提示、分页和设置界面即时更新，所选语言保存在本机。不支持的系统语言回退到英语；少见解码错误也可能以英语显示。文件名、路径和文件内原有文字保持原样。

## 快捷键与鼠标

| 操作 | 快捷键 / 手势 |
| --- | --- |
| 上一项 / 下一项（按当前焦点） | `←` / `→`，或 `J` / `K` |
| 内页焦点 / 文件焦点 | `↑` / `↓`（多页文档） |
| 第一项 / 最后一项 | `Home` / `End` |
| 打开文件或文件夹 | `⌘O` |
| 默认打开方式 | `⌘,` |
| 缩放 | 滚轮、触控板捏合、`+` / `−`、`Page Up` / `Page Down` |
| 临时切换滚轮行为 | 按住 `Ctrl` 滚动 |
| 100% / 适合窗口 | 单击画面，或 `1` |
| 适合窗口 | `0` |
| 平移放大的图片或视频 | 拖动画面 |
| 顺时针旋转视图 | `⌘R` / `Ctrl+R`，加 `Shift` 为逆时针 |
| 切换背景 | 空格 |
| 进入 / 退出全屏 | `F` / `⌃⌘F` / `F11`（未被系统占用时） |
| 播放 / 暂停音视频 | `P` |
| 停止音视频并回到开头 | `S` |
| 开始 / 停止幻灯片及连续播放 | `⌘4` |
| 音视频后退 / 前进 5 秒 | `Option + ←` / `Option + →` |
| 静音 / 恢复声音 | `M` |
| 文件信息 | `I` / `⌘I` |
| 显示 / 隐藏胶片带 | `T` / `⌘T` |
| 更多选项 | `C` |
| 在 Finder 中显示当前文件 | `⌘Return` |
| 暂停播放、关闭信息、退出全屏、关闭窗口 | `Esc`，按当前状态依次处理 |
| 最小化 / 关闭 / 退出 | `⌘M` / `⌘W` / `⌘Q` |

`P` 只控制当前音视频，不控制图片幻灯片。应用“帮助 → 键盘与鼠标操作”也提供内置说明。

## 支持范围与限制

- 图片通过系统 ImageIO 解码，JPEG、PNG、GIF、HEIC、TIFF、BMP、WebP、RAW 等的实际支持取决于系统版本和文件内容。
- 超大图片不再因超过 1.5 亿像素而直接拒绝。为限制内存，必要时下采样预览，同时保留原始尺寸和方向信息；100% 缩放仍按原始尺寸计算，但不能恢复预览中未解码的像素细节。
- 支持 SVG、PDF、PDF 兼容 AI，以及内置解释器处理的 EPS / PS / 旧版 AI 的矢量显示。多页 PDF / AI / PS 可翻页；SVG 拒绝脚本与外部资源。矢量中的位图仍受源分辨率限制，缺失的未嵌入字体可能替换。
- PostScript 在独立进程中开启 SAFER 并使用系统沙箱：只允许当前暂存输入与输出，禁止网络；快速切文件可取消，缩略图和主图共享完成缓存。单次解释限时 90 秒，输出最多 1 GB，缓存清理目标为 2 GB。
- Photoshop PSD / PSB 显示保存时的合成图；不提供图层编辑。超大画布按内存预算生成预览并保留原始尺寸，具体颜色模式、位深和压缩支持见 FORMATS.md。
- 内置兼容解码扩大了音视频范围，但 DRM、损坏文件、缺少可用解码器的专有编码仍可能无法播放。格式后缀不保证内部编码可解码，未对所有格式、设备和系统版本逐项实测。
- 兼容缓存以 2 GB 为清理目标，当前使用的文件可能使缓存暂时超过该目标；单个准备文件最多 8 GB，并保留至少 512 MB 磁盘余量。空间不足时会停止准备并提示。
- TIFF 支持多页浏览，其他未实现分页的复合图片格式仍显示首幅；查看旋转不写回原文件。不提供编辑、删除、图库数据库、分享或云同步，也不提供外挂字幕管理。
- 只读取用户打开的本地媒体和所在文件夹；兼容播放写入本机缓存，不上传媒体，不修改原始文件。

更多格式示例、缓存与预览边界见 [FORMATS.md](FORMATS.md)。

## 从源码构建

需要 Xcode 或包含 Swift 编译器的 Command Line Tools。仓库与源码包已附带 Intel / Apple Silicon 通用版媒体工具，正常构建无需另外安装或下载第三方依赖。克隆或下载后，进入含有 `build.sh` 的仓库根目录即可构建，不需要原开发工作区的目录结构。

```bash
cd /path/to/LumaView
./build.sh
open ../LumaView.app
```

默认生成通用应用，`./build.sh --host` 只构建当前 Mac 架构。应用默认位于源码目录旁的 `LumaView.app`，可以通过 `LUMAVIEW_APP_PATH` 指定其他位置。构建和测试工作目录默认是仓库内的 `.build/`，可通过 `LUMAVIEW_WORK_ROOT` 覆盖；这些生成文件已由 `.gitignore` 排除。

测试构建使用 `LUMAVIEW_TEST_BUILD=1 ./build.sh --host`：生成独立的 `LumaView Tests` 应用，不声明文件打开方式，避免测试副本抢占正式安装版。界面测试脚本默认使用该模式；可以用 `LUMAVIEW_SKIP_TEST_BUILD=1` 和 `LUMAVIEW_TEST_APP_PATH` 指定已构建的应用。

FFmpeg 按 LGPL 2.1 或更新版本构建，静态链接的 dav1d 使用 BSD 2-Clause 许可证。对应源码归档、校验值和许可证随源码包提供。若要重建媒体工具，需要 Xcode Command Line Tools、Python 3、Meson 1.12.1 和 Ninja 1.13.2；可在 Python 虚拟环境中安装后运行 `./tools/build-media-tools.sh`。具体步骤和构建配置见 [ThirdParty/README.md](ThirdParty/README.md)。PostScript 使用独立的 Ghostscript 10.08.0（AGPL-3.0-or-later），随包附带许可证、完整对应源码和构建脚本；正常应用构建使用已附带的双架构组件，重建方法见 [Ghostscript 说明](ThirdParty/README-Ghostscript.md)。

## 源码与验证

- `Sources/`：AppKit 界面、媒体画布、图片与矢量加载、音视频生命周期、兼容准备和默认应用设置。
- `Resources/Localizations/`：语言文案及核心翻译键清单。
- `Resources/MediaFormats.json`：格式目录；`Resources/MediaTools/`：捆绑的 FFmpeg / ffprobe。
- `ThirdParty/sources/`、`Resources/ThirdPartyNotices/`：媒体工具的对应源码和许可证。
- `build.sh`：通用应用编译、打包与本地签名；`tools/build-media-tools.sh`：媒体工具重建。

```bash
./Tests/run-core-tests.sh
./Tests/run-thumbnail-tests.sh
./Tests/run-thumbnail-request-tests.sh
./Tests/run-canvas-tests.sh
./Tests/run-ui-tests.sh
./Tests/run-video-tests.sh
./Tests/run-default-application-tests.sh
./Tests/run-default-preferences-tests.sh
./Tests/run-media-declaration-tests.sh
./Tests/run-document-tests.sh
./Tests/run-jbig2-tests.sh
./Tests/run-quicklook-tests.sh
./Tests/run-vector-compatibility-tests.sh
./Tests/run-postscript-tests.sh
./Tests/run-photoshop-tests.sh
./Tests/run-pdf-image-copy-tests.sh
./Tests/run-media-copy-tests.sh
./Tests/run-context-menu-tests.sh
./Tests/run-large-document-tests.sh
./Tests/run-audio-waveform-tests.sh
./Tests/run-audio-visual-tests.sh
./Tests/run-localization-tests.sh
```

音频解码单测为构造 MP3 / FLAC / Opus 样本，需要支持相应编码器的开发版 FFmpeg，可通过 `LUMAVIEW_TEST_FFMPEG` 指定路径；应用运行及音频界面测试只使用随包组件。

界面集成检查需要登录 macOS 图形桌面，会打开应用并使用自动生成的媒体检查交互。构建文件和保存的测试报告默认位于 `.build/`，部分运行素材使用系统临时目录；测试默认不会读取个人照片。右键复制测试使用独立命名剪贴板，不覆盖用户当前复制内容；打开方式 / Finder / 默认应用测试使用模拟接口，不改动文件关联。交付版本的验证记录见 [TEST-RESULTS.md](TEST-RESULTS.md)。

`Tests/` 中的已保存报告是对应版本的历史验证记录，不代表克隆后的当前环境已自动通过测试；其中个人样本文件名已匿名化，原始媒体未纳入仓库。历史报告中的 `work/` 路径用于记录当时的测试来源，不是当前构建的必需目录。仓库保留第三方工具的对应源码归档、校验值和许可证，因此首次克隆体积较大。
