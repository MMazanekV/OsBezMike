BITS 16

vesa_buffer:
times 256 db 0

text:
mov ah,0Eh
mov al,"A"
int 0x10
jmp konec 

start:
	
mov ax,0x4F01
mov cx,0x4105
mov di,vesa_buffer
int 0x10

cmp ax,0x004F
jz text

konec:

times 510-($-$$) db 0	; Pad remainder of boot sector with 0s
dw 0xAA55		; The standard PC boot signature
