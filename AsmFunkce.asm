SECTION .bss
input: resb 1

tisk:
pushad
mov edx,1
lea ecx,[ecx]
mov ebx,1
mov eax,4
int 80h
popad
ret

vstup:
pushad
mov edx,1
mov edx,1
mov ecx,input
mov ebx,0
mov eax,3
int 80h
popad
ret

pixel:
w:mov eax,2



video:

konec:


