BITS 16

section .bss
;section .data
;bx pocitani sloupcu
;cx a dx souradnice
;ukladat barvu na stack?
;ppushnout vzdy to co popnu
barvaa resb 1
vstupp resb 1
section .text

video:
mov ah,0 ;graficky videomod
mov al,13h
int 10h

tabulka:
dw barva
dw dalsi
dw kreslit

znaky:
times 256 db 0
mov byte [znaky+"B"],0
mov byte [znaky+"D"],1
mov byte [znaky+"K"],2

start:
call vstup
mov si,vstupp
mov si,[si]
shl si,1
jmp [tabulka+si]
jmp start

kreslit:
pushad
mov si,barvaa
mov al,[si]
mov ah,0ch
;cx column
;dx
;al barva
int 10h
popad
jmp start

vstup:
pushad
mov ah,0
int 16h
mov si,vstupp
mov [si],al
popad
ret

dalsi:
inc cx
cmp cx,320
jz vynul
jmp start

vynul:
mov cx,0
inc dx
jmp start

barva:
mov si,barvaa
not byte [si]
jmp start
