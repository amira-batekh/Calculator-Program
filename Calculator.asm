%include "io.inc"

section .text
global main
main:
    mov ebp, esp  ;; For correct debugging

    ;; Prints out prompt1 for the user
    PRINT_STRING prompt1
    GET_DEC 4, eax  
    PRINT_DEC 4, eax    
    mov [num1], eax  
    NEWLINE

    ;; Prints out prompt2 for the user
    PRINT_STRING prompt2
    GET_DEC 4, eax    
    PRINT_DEC 4, eax   
    mov [num2], eax   
    NEWLINE

    ;; Prints out prompt3 for the user
    PRINT_STRING prompt3
    jmp get_operation   


;; Purpose: Reads a single character from the user's input that represents the
;; arithmetic operation (+,-,*,/)
get_operation:
    GET_CHAR edx ;; Gets the user's third input which is the operation
    
    
    cmp dl, 10                  
    je get_operation             
    mov [operation], dl         
    NEWLINE

    ;; Loads num1, num2 from memory into eax and ebx register
    mov eax, [num1]    
    mov ebx, [num2]   

 
    cmp dl, '+'       
    je add_function   ;; Checks if the operation is add operation
    cmp dl, '-'       
    je sub_function   ;; Checks if the operation is sub operation
    cmp dl, '*'       
    je mul_function   ;; Checks if the operation is mul operation
    cmp dl, '/'       
    je div_function   ;; Checks if the operation is div operation
    jmp invalid_operation     ;; If it is none of the valid operations, jump to invalid_operation   


add_function:
    add eax, ebx ;; eax = eax + ebx
    jmp answer

sub_function:
    sub eax, ebx ;; eax = eax - ebx
    jmp answer


mul_function:
    mul ebx ;; eax = eax * ebx
    jmp answer


div_function:
    cmp ebx, 0  
    je div_by_zero 
    xor edx, edx 
    div ebx              
    jmp answer


;; Print out the error message if the user is trying to divide by 0
div_by_zero:
    PRINT_STRING divbyzeromsg ;; Print error message than jump to exit
    jmp exit

;; Print out the error message if the user is trying to input an invalid operation
invalid_operation:
    PRINT_STRING invalidmsg ;; Print error message than jump to exit
    jmp exit
    
;; Print out the message after applying the proper operation to [num1] and [num2]
answer:
    PRINT_STRING resultmsg       
    PRINT_DEC 4, eax          
    NEWLINE

exit:
    xor eax, eax
    ret                          

section .data
prompt1 db "Enter first integer: ", 0
prompt2 db "Enter second integer: ", 0
prompt3 db "Enter operation (+, -, *, /): ", 0
resultmsg db "Answer: ", 0
divbyzeromsg db "Error: Cannot divide by 0", 0
invalidmsg db "Error: Not a valid operation", 0
num1 dd 0
num2 dd 0
operation db 0
result dd 0