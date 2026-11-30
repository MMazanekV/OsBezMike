BITS 16

;bx pocitani sloupcu
;cx a dx souradnice
;ukladat barvu na stack?
;ppushnout vzdy to co popnu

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
mov [znaky+"B"],0
mov [znaky+"D"],1
mov [znaky+"K"],2

start:

call vstup
sub si,48
shl si,1 ;stejne jako nasobit 2
jmp [tabulka+si]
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
