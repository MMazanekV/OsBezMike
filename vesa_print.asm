BITS 16 

start:
mov ax,07C0h
mov ds,ax
add ax,288
mov ss,ax
mov sp,4096

mov ax,buffer
mov es,ax
mov ax,4F00h
mov di,0
pushad
int 10
popad

mov si,[buffer+0Eh]
mov ax,[buffer+10h]
mov ds,ax

xor bx,bx
xor cx,cx

tisk:
mov dx,[ds:si+bx]
cmp dx,0FFFFh
jz konec
push dx
push ax
and dx,ax
mov cl,0Fh
sub cl,ch
shr dx,cl
add dh,dl
mov ah,0Eh
mov al,dh
add al,30h
pushad
int 10h
popad
pushad
mov ah,86h
mov cx,000Fh
mov dx,4240h
int 15h
popad
pop ax
pop dx
shr ax,1
add bx,2
cmp ch,0Fh
jz linefeed
inc ch
jmp tisk

linefeed:
mov ah,0Eh
mov al,0Dh
pushad
int 10h
popad
mov al,0Ah
pushad
int 10h
popad
mov cx,0
mov ax,8000h
jmp tisk

buffer:
times 256 db 0

konec:
times 510-($-$$) db 0
dw 0xAA55
