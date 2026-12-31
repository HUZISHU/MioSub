# 听幕 MioSub 2.1.2

[下载 Android 安装包](https://github.com/HUZISHU/MioSub/releases/download/v2.1.2/MioSub-2.1.2.apk) · [发行说明](https://github.com/HUZISHU/MioSub/releases/tag/v2.1.2)

**升级提示**　2.1.0 和 2.1.1 体验版可直接覆盖安装。2.0.0 用户请先停止旧版听译，新版会独立安装，需重新授权并配置。旧版记录不会自动迁移。

Android 10+、ARM64 的日语视频悬浮中文字幕。独立应用 ID 为 io.github.huzishu.miosub.glass。基于 [KorenKrita/simul-subtitle v1.0.9](https://github.com/KorenKrita/simul-subtitle/tree/v1.0.9) 的 Android 衍生版本，沿用 MIT，保留原作者版权。更换图标及主界面，内置日语识别模型，预设两套翻译配置，默认仅显示定稿中文。与上游无官方关联。

允许悬浮窗、录音和系统音频捕获后开启字幕，再播放视频。播放器可能禁止录音。语音在设备端识别。默认云端 Index 35B 会将识别文本与上下文发往哔哩哔哩，服务受网络及第三方可用性影响。请勿用于敏感内容。断句、识别和翻译均会产生延迟。

## 2.1.2 导航和记录

桌面名称为「听幕」，采用蓝色渐变自适应图标。底栏图标与文字作为一组居中。记录页按定稿句子的编号去重，显示最近三句原文和译文。停止后保留统计和预览，直到开始下一次听译或应用进程退出。需要完整记录时，请提前开启「保存字幕文本」。

## 2.1.1 界面修订

可直接覆盖 2.1.0 体验版。四个栏目使用同一套 Panel 卡片。浅色模式使用白色卡面和中性灰底，深色模式使用统一深色卡面。卡片圆角 28dp，内容左右内边距 16dp，卡片间距 12dp。阴影在卡片自身预留的空间绘制。悬浮导航保留独立空间，避免挡住文字及开关。恢复默认入口已移至字幕页标题栏。

## 使用方式

本版使用独立签名，可与 2.0 并存，权限与配置需单独设置。请先停止旧版听译。在控制台点右上方电源键，按提示授权。底部胶囊栏支持点按和拖动，正文左右滑动切换栏目。Android 12 及以上硬件加速时启用背景模糊，旧版使用半透明渐变。字幕配色、文字及背景透明度、位置和尺寸可在字幕页调节。翻译页的断句静音时长在下一次启动听译时生效。滚动到记录页下方查看使用说明和上游许可信息。

控制台延迟取自最近的定稿字幕，不含排队和等待断句。停止后，最近三句会在内存中保留到下次启动听译或进程退出。完整记录需提前开启「保存字幕文本」。自定义接口的密钥和地址需要点击保存。

## Windows 本地翻译

1. 从 [llama.cpp](https://github.com/ggml-org/llama.cpp/releases) 下载适合电脑的 Windows 版本，解压后把 start-local.cmd 放进 llama-server.exe 所在目录运行。首次会下载并校验约 1.31 GB 的 [Index 2B Q4_K_M](https://huggingface.co/IndexTeam/Index-Translate-2B-GGUF)，等待模型加载。若显存不足，将脚本中的 -ngl 99 换为 -ngl 0。
2. 安装 [Android Platform Tools](https://developer.android.com/tools/releases/platform-tools)，在手机开启 USB 调试，用数据线连接，仅授权信任的电脑。在 platform-tools 目录打开 PowerShell，运行 `./adb.exe reverse tcp:8000 tcp:8000`。电脑服务只监听回环地址，保持窗口开启。
3. 在开启字幕前进入翻译 → 翻译引擎，切换到“本机 · Index 2B”，测试连接。地址 http://127.0.0.1:8000/v1 ，模型 Index-Translate-2B，无需密钥。用完执行 `./adb.exe reverse --remove tcp:8000` 并关闭 USB 调试。手机若独立运行兼容同一地址的模型服务，可跳过电脑和 USB。APK 未内置翻译权重或推理服务。

## 构建

如下载的是源码压缩包，先解压。在包含 gradlew 的目录使用 JDK 17、Android SDK 35、Build Tools 35.0.0、Python 3.8+ 和 curl，执行 `python3 setup.py` 获取及校验依赖，再执行 `sh gradlew :app:assembleDebug`。发布版需自行签名。请勿提交签名密钥。

[ReazonSpeech](https://huggingface.co/reazon-research/reazonspeech-k2-v2)、[Silero VAD](https://github.com/snakers4/silero-vad)、[sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) 和翻译模型按各自许可使用。识别模型与 VAD 的许可在 app/src/main/assets/models 下。
