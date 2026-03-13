;Name: Shinde Veena Vinod
;Roll No.: CO2137
;Title: Write X86/64 ALP to convert 4-digit Hex number into its equivalent BCD number.
 
section .data
    msg1 db "Enter 4-digit Hex Number: ", 0      ; Prompt message for user
    len1 equ $-msg1                              ; Length of msg1
    msg2 db 10, "Equivalent BCD Number: ", 0     ; Message before displaying BCD result
    len2 equ $-msg2                              ; Length of msg2
    newline db 10                                ; New line character

section .bss
    num resb 17        ; Buffer to store input hex number (ASCII form)
    bcd resb 10        ; Buffer to store resulting BCD digits
; -------------------------------------------------------
; Macro for system call
; scall syscall_number, fd, buffer, length
; -------------------------------------------------------
%macro scall 4
    mov rax, %1        ; System call number
    mov rdi, %2        ; File descriptor
    mov rsi, %3        ; Address of buffer
    mov rdx, %4        ; Length of data
    syscall
%endmacro

section .text
    global _start

_start:
    ; ------------------------------------------
    ; Display prompt message
    ; ------------------------------------------
    scall 1, 1, msg1, len1      ; write syscall to print msg1
    ; ------------------------------------------
    ; Accept 4-digit hexadecimal input
    ; ------------------------------------------
    scall 0, 0, num, 5          ; read syscall (4 digits + Enter)
    ; ------------------------------------------
    ; Convert ASCII hex string to actual hex
    ; Result stored in RBX
    ; ------------------------------------------
    call ascii_to_hex
    ; ------------------------------------------
    ; Convert Hex number to BCD using division
    ; ------------------------------------------
    mov rax, rbx                ; Move hex number into RAX
    mov rbx, 10                 ; Divisor = 10 (for decimal conversion)
    mov rdi, bcd                ; Pointer to BCD storage
    mov rcx, 0                  ; Counter for number of digits
; ------------------------------------------
; Divide repeatedly by 10
; Remainders give decimal digits
; ------------------------------------------
loop_bcd:
    mov rdx, 0                  ; Clear remainder register
    div rbx                     ; RAX / 10 → Quotient in RAX, Remainder in RDX
    push rdx                    ; Store remainder on stack (reverse order)
    inc rcx                     ; Increase digit count
    cmp rax, 0                  ; Check if quotient becomes 0
    jne loop_bcd                ; Continue division if not zero
; ------------------------------------------
; Pop digits from stack and convert to ASCII
; ------------------------------------------
display_bcd:
    pop rdx                     ; Get stored remainder
    add dl, 30h                 ; Convert number to ASCII character
    mov [rdi], dl               ; Store ASCII digit in BCD buffer
    inc rdi                     ; Move to next buffer position
    loop display_bcd            ; Repeat for all digits
    ; ------------------------------------------
    ; Print result message
    ; ------------------------------------------
    scall 1, 1, msg2, len2
    ; ------------------------------------------
    ; Print BCD number
    ; ------------------------------------------
    scall 1, 1, bcd, 5
    ; ------------------------------------------
    ; Exit program
    ; ------------------------------------------
    mov rax, 60                 ; Exit syscall
    xor rdi, rdi                ; Exit status = 0
    syscall
; -------------------------------------------------------
; Function: ascii_to_hex
; Converts ASCII hex digits into actual hexadecimal value
; Example: "1A2F" → 0x1A2F
; Result stored in RBX
; -------------------------------------------------------
ascii_to_hex:
    mov rsi, num                ; RSI points to input buffer
    mov rbx, 0                  ; Clear RBX to store result
    mov rcx, 4                  ; Process 4 hex digits

loop_hex:
    rol rbx, 4                  ; Shift result left by 4 bits
    mov al, [rsi]               ; Load ASCII character
    cmp al, 39h                 ; Check if character ≤ '9'
    jbe skip                    ; If yes, skip adjustment
    sub al, 07h                 ; Adjust for A–F characters

skip:
    sub al, 30h                 ; Convert ASCII → numeric value
    add bl, al                  ; Add digit to result
    inc rsi                     ; Move to next character
    loop loop_hex               ; Repeat for all digits
    ret                         ; Return to caller










