; 工具: x64 Native Tools Command Prompt for VS 2022
; 编译: ml64.exe /c /Fo HelloWorld.obj HelloWorld.asm
; 链接: link.exe /subsystem:windows /entry:WinMain HelloWorld.obj kernel32.lib user32.lib

EXTERN MessageBoxA: PROC
EXTERN ExitProcess: PROC

.code
WinMain PROC
    ; x64 调用约定 (RCX, RDX, R8, R9 用于前四个参数)
    mov rcx, 0
    mov rdx, OFFSET message_text
    mov r8, OFFSET caption_text
    mov r9, 0

    sub rsp, 28h
    call MessageBoxA
    add rsp, 28h

    mov rcx, 0
    sub rsp, 28h ; 再次为 ExitProcess 分配影空间
    call ExitProcess
    ; add rsp, 28h ; ExitProcess 不会返回，所以不需要恢复栈

WinMain ENDP

.data
message_text BYTE "Hello, World from x64 Assembly!", 0
caption_text BYTE "Pure Assembly", 0

END
