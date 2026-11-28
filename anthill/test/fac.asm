call main
mov $0,%dx
mov $0nDD,%ax
int $0
fac:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10000
mov 10000,%ax
push %ax
mov $0,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
je _L3
mov $-1,%ax
_L3:
cmp $1, %ax
jne _L1
mov $1,%ax
mov %bp,%sp
pop %bp
ret
jmp _L2
_L1:
mov 10000,%ax
push %ax
mov 10000,%ax
push %ax
mov $1,%ax
pop %cx
xchg %cx,%ax
sub %cx,%ax
mov %ax,%di
call fac
pop %cx
mul %cx
mov %bp,%sp
pop %bp
ret
_L2:
mov %bp,%sp
pop %bp
ret
main:
push %bp
mov %sp,%bp
sub $729,%sp
mov $5,%ax
mov %ax,%di
call fac
mov %ax,%dx
mov $0nDC,%ax
int $0
mov $0,%ax
mov %ax,%dx
mov $0nDD,%ax
int $0
mov %bp,%sp
pop %bp
ret
