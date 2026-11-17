call main
mov $0,%dx
mov $0nDD,%ax
int $0
putc:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10000
mov 10000,%ax
mov %ax,%dx
mov $0nD0,%ax
int $0
mov %dx,%ax
mov %bp,%sp
pop %bp
ret
puti:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10001
mov 10001,%ax
mov %ax,%dx
mov $0nDC,%ax
int $0
mov %dx,%ax
mov %bp,%sp
pop %bp
ret
putf:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10003
mov 10003,%ax
fld %ax
mov $0nCA,%ax
int $0
fstp %ax
mov %bp,%sp
pop %bp
ret
fputs:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10007
mov $0,%ax
sub $2,%sp
mov %ax,10009
jmp _L2
_L1:
mov 10007,%ax
push %ax
mov 10009,%ax
pop %cx
add %cx,%ax
ldt 0(%ax)
mov %ax,%di
call putc
mov 10009,%ax
push %ax
mov $1,%ax
pop %cx
add %cx,%ax
mov %ax,10009
_L2:
mov 10007,%ax
push %ax
mov 10009,%ax
pop %cx
add %cx,%ax
ldt 0(%ax)
push %ax
ldt $0
pop %cx
cmp %ax,%cx
mov $1,%ax
jne _L3
mov $-1,%ax
_L3:
cmp $1, %ax
je _L1
mov %bp,%sp
pop %bp
ret
puts:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10011
mov 10011,%ax
mov %ax,%di
call fputs
ldt $10
mov %ax,%di
call putc
mov %bp,%sp
pop %bp
ret
fact:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10013
mov $1,%ax
sub $2,%sp
mov %ax,10015
mov $1,%ax
sub $2,%sp
mov %ax,10017
jmp _L5
_L4:
mov 10017,%ax
push %ax
mov 10015,%ax
pop %cx
mul %cx
mov %ax,10017
mov 10015,%ax
push %ax
mov $1,%ax
pop %cx
add %cx,%ax
mov %ax,10015
_L5:
mov 10015,%ax
push %ax
mov 10013,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
jle _L6
mov $-1,%ax
_L6:
cmp $1, %ax
je _L4
mov 10017,%ax
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
getc:
push %bp
mov %sp,%bp
sub $729,%sp
mov $0,%dx
mov $0nCC,%ax
int $0
mov %dx,%ax
mov %bp,%sp
mov %bp,%sp
pop %bp
ret
geti:
push %bp
mov %sp,%bp
sub $729,%sp
mov $0nD3,%ax
int $0
mov %dx,%ax
mov %bp,%sp
mov %bp,%sp
pop %bp
ret
assert:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10019
mov 10019,%ax
neg %ax
cmp $1, %ax
jne _L7
mov $65,%ax
mov %ax,10021
mov $83,%ax
mov %ax,10022
mov $83,%ax
mov %ax,10023
mov $69,%ax
mov %ax,10024
mov $82,%ax
mov %ax,10025
mov $84,%ax
mov %ax,10026
mov $73,%ax
mov %ax,10027
mov $79,%ax
mov %ax,10028
mov $78,%ax
mov %ax,10029
mov $32,%ax
mov %ax,10030
mov $70,%ax
mov %ax,10031
mov $65,%ax
mov %ax,10032
mov $73,%ax
mov %ax,10033
mov $76,%ax
mov %ax,10034
mov $69,%ax
mov %ax,10035
mov $68,%ax
mov %ax,10036
mov $0,%ax
mov %ax,10037
mov $10021,%ax
mov %ax,%di
call puts
mov $0n01,%dx
mov $0nDD,%ax
int $0
jmp _L8
_L7:
_L8:
mov %bp,%sp
pop %bp
ret
main:
push %bp
mov %sp,%bp
sub $729,%sp
mov $10038,%ax
mov $9565938,0(%ax)
mov $0,2(%ax)
fld %ax
mov $10042,%ax
mov $9565938,0(%ax)
mov $0,2(%ax)
fld %ax
fadd
fstp %ax
fld %ax
mov $10046,%ax
mov $6377292,0(%ax)
mov $1,2(%ax)
fld %ax
fcmp
mov $1,%ax
je _L9
mov $-1,%ax
_L9:
mov %ax,%di
call assert
ldt $10
mov %ax,%di
call putc
mov $0,%ax
mov %ax,%dx
mov $0nDD,%ax
int $0
mov %bp,%sp
pop %bp
ret
