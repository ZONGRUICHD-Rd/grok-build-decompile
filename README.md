# Grok Build 逆向分析工具

对 `Grok Build`（`co.anysphere.cursor`，v1.24.1，arm64）解密后的 Mach-O 做定点反编译的 Ghidra headless 工具与示例输出。

## 背景

- 主程序 `cursor-ios` 约 342 MB，`__text` 约 71 MB。
- `LC_FUNCTION_STARTS` 含 **715,460** 个函数，符号表约 **450 万**条。
- 全量反编译到可读伪代码不现实（Ghidra 工程本身约 2 GB，逐函数反编译会产出数十 GB 文本，且仍是不可编译的 C 伪代码）。
- 因此本仓库只保留工具和少量示例输出。

## 文件

| 路径 | 说明 |
| --- | --- |
| `ghidra/DecompileTargets.java` | Ghidra headless 脚本：按符号名查找函数并反编译为 C 伪代码 |
| `ghidra/targets.txt` | 示例目标符号列表 |
| `ghidra/pseudocode_sample.c` | 示例输出（`_main`、`GrokBuildBrandSync.start()`、`AppBootstrap`、`AnalyticsFactory`、`AppDeepLinkRouter`） |

## 使用

环境：Ghidra 12.2+、JDK 25+（Ghidra 12.2 要求 JDK 25）、Windows。

1. 从解密后的 IPA 取出主程序：

   ```text
   Payload/Grok Build.app/cursor-ios
   ```

2. 首次导入（不做全量自动分析）：

   ```bat
   set JAVA_HOME=D:\Tools\jdk25\jdk-25.0.5.1+2
   set MAXMEM=16288M
   D:\Tools\ghidra_12.2_PUBLIC\support\analyzeHeadless.bat D:\wsm-grok\ghidra_proj GrokBuild ^
     -import D:\wsm-grok\decrypted\cursor-ios -noanalysis ^
     -scriptPath %CD%\ghidra ^
     -postScript DecompileTargets.java %CD%\ghidra\targets.txt %CD%\ghidra\pseudocode.c
   ```

3. 复用已导入的工程（约 1 分钟）：

   ```bat
   D:\Tools\ghidra_12.2_PUBLIC\support\analyzeHeadless.bat D:\wsm-grok\ghidra_proj GrokBuild ^
     -process cursor-ios -noanalysis -readOnly ^
     -scriptPath %CD%\ghidra ^
     -postScript DecompileTargets.java %CD%\ghidra\targets.txt %CD%\ghidra\pseudocode.c
   ```

4. 修改 `ghidra/targets.txt`，每行一个 mangled 符号名即可批量导出。

## 输出说明

- 输出是 Ghidra 的 C 风格伪代码，不是 Swift 源码，不能直接放进 Xcode 编译。
- `undefined8` 等是 Ghidra 的未知类型；`func_0x...` 是未解析的间接调用；Swift 运行时调用以 mangled 名出现。
- 若需要更完整的函数名/调用关系，可对局部区域做额外分析，但整包分析成本极高。

## 不包含的内容

- 加密或解密后的 IPA、`.app`、Mach-O 二进制、`symbols_main.txt` / `symbols_all.txt` 符号导出。
- 原因：单个文件超过 GitHub 100 MB 硬限制，同时避免分发受版权保护的内容。

## 法律声明

仅用于对**自己拥有授权/许可**的 App 做安全研究、互操作性分析或个人学习。请勿分发反编译产物或原始 App。
