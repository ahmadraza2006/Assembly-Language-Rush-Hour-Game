include irvine32.inc
.data
data db 1,2,3,4,5,6,7,8,9

.code
main proc
mov esi, offset data
mov ecx, lengthof data
mov ebx, 0
L1:
movzx eax, byte ptr [esi]
call WriteDec
mov eax, " "
call WriteChar
inc esi
inc ebx
cmp ebx, 3
jne Next 
call crlf
mov ebx, 0
Next:
loop L1
exit
main endp
end main