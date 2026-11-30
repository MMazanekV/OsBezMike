BITS 16

;bx pocitani sloupcu
;cx a dx souradnice
;ukladat barvu na stack?
;ppushnout vzdy to co popnu

video:
mov ah,0 ;graficky videomod
mov al,13h
int 10h

start:

call vstup

cmp si,66 ;B, zatim netreba skakat na adresy v tabulce
jz barva
cmp si,68
jz dalsi




jmp start

kreslit:
pushad
mov ah,0ch
;cx column
;dx
;al barva
mov al,bl
int 10h
popad
ret

vstup:
pushad
mov ah,0
int 16h
mov si,al 
popad
ret

dalsi:
inc cx
cmp cx,320
call vynul
jmp start

vynul:
mov cx,0
inc dx
ret
