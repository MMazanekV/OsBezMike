[BITS 16]
[ORG 0x7C00]

start:
    xor ax, ax
    mov ds, ax
    mov es, ax

    ; Cíl v paměti: 0000:8000
    mov bx, 0x8000

    ; počet sektorů
    mov al, 10          ; přečti 10 sektorů

    ; CHS adresa
    mov ch, 0           ; cylinder
    mov cl, 2           ; sektor (1 = boot sector)
    mov dh, 0           ; head

    ; DL = disk drive (BIOS nastaví před skokem do bootloaderu)

    mov ah, 0x02        ; BIOS – Read Sectors
    int 0x13

    ; pokud dojde k chybě, prostě zastav
    jc halt

    ; úspěch → skoč do načteného kódu (kernel)
    jmp 0x0000:0x8000

halt:
    cli
    hlt

; Boot signature
times 510-($-$$) db 0
dw 0xAA55
