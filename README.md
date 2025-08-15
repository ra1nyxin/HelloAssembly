# HelloAssembly

## 简介 (Introduction)

这是一个使用 x64 汇编语言编写的简单 "Hello, World" 程序，用于演示基本的 Windows API 调用，例如显示消息框。

This is a simple "Hello, World" program written in x64 assembly language, demonstrating basic Windows API calls such as displaying a message box.

## 编译与链接 (Build and Link)

本项目使用 Microsoft Macro Assembler (MASM) 进行编译和链接。请确保您已安装 Visual Studio 并配置了 x64 Native Tools Command Prompt。

This project uses Microsoft Macro Assembler (MASM) for compilation and linking. Please ensure you have Visual Studio installed and the x64 Native Tools Command Prompt configured.

1.  **编译 (Compile):**
    使用 `ml64.exe` 将汇编源文件编译为目标文件。
    Use `ml64.exe` to compile the assembly source file into an object file.

    ```bash
    ml64.exe /c /Fo HelloWorld.obj HelloWorld.asm
    ```

2.  **链接 (Link):**
    使用 `link.exe` 将目标文件链接为可执行文件。
    Use `link.exe` to link the object file into an executable.

    ```bash
    link.exe /subsystem:windows /entry:WinMain HelloWorld.obj kernel32.lib user32.lib
    ```

## 运行 (Execution)

编译和链接成功后，您将获得一个名为 `HelloWorld.exe` 的可执行文件。直接运行此文件即可。

After successful compilation and linking, you will get an executable file named `HelloWorld.exe`. Simply run this file.

```bash
.\HelloWorld.exe
```

## 贡献 (Contributing)

我们非常欢迎对本项目进行贡献、代码改进或功能开发。如果您有任何建议或发现问题，请随时提交 Pull Request 或创建 Issue。

We highly welcome contributions, code improvements, or feature development for this project. If you have any suggestions or find issues, feel free to submit a Pull Request or create an Issue.