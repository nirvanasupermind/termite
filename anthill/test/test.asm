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
fputi:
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
puti:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10003
mov 10003,%ax
mov %ax,%di
call fputi
ldt $10
mov %ax,%di
call putc
mov %bp,%sp
pop %bp
ret
putf:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10005
mov 10005,%ax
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
mov %ax,10008
mov $0,%ax
sub $2,%sp
mov %ax,10010
jmp _L2
_L1:
mov 10008,%ax
push %ax
mov 10010,%ax
pop %cx
add %cx,%ax
ldt 0(%ax)
mov %ax,%di
call putc
mov 10010,%ax
push %ax
mov $1,%ax
pop %cx
add %cx,%ax
mov %ax,10010
_L2:
mov 10008,%ax
push %ax
mov 10010,%ax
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
cmp $0, %ax
jg _L1
mov %bp,%sp
pop %bp
ret
puts:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10012
mov 10012,%ax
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
mov %ax,10014
mov $1,%ax
sub $2,%sp
mov %ax,10016
mov $1,%ax
sub $2,%sp
mov %ax,10018
jmp _L5
_L4:
mov 10018,%ax
push %ax
mov 10016,%ax
pop %cx
mul %cx
mov %ax,10018
mov 10016,%ax
push %ax
mov $1,%ax
pop %cx
add %cx,%ax
mov %ax,10016
_L5:
mov 10016,%ax
push %ax
mov 10014,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
jle _L6
mov $-1,%ax
_L6:
cmp $0, %ax
jg _L4
mov 10018,%ax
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
sqrt:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10020
mov 10020,%ax
fld %ax
fsqrt
fstp %ax
mov %bp,%sp
pop %bp
ret
sin:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10023
mov 10023,%ax
fld %ax
fsin
fstp %ax
mov %bp,%sp
pop %bp
ret
cos:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10026
mov 10026,%ax
fld %ax
fcos
fstp %ax
mov %bp,%sp
pop %bp
ret
tan:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10029
mov 10029,%ax
fld %ax
ftan
fstp %ax
mov %bp,%sp
pop %bp
ret
atan2:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10032
mov %si,%ax
mov %ax,10035
mov 10032,%ax
fld %ax
mov 10035,%ax
fld %ax
fatan
fstp %ax
mov %bp,%sp
pop %bp
ret
atan:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10038
mov 10038,%ax
mov %ax,%di
push %cx
mov $10041,%cx
mov $4782969,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10041,%ax
mov %ax,%si
call atan2
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
asin:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10044
mov 10044,%ax
mov %ax,%di
push %cx
mov $10047,%cx
mov $4782969,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10047,%ax
fld %ax
mov 10044,%ax
fld %ax
mov 10044,%ax
fld %ax
fmul
fstp %ax
fld %ax
fsub
fstp %ax
mov %ax,%di
call sqrt
mov %ax,%si
call atan2
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
acos:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10050
push %cx
mov $10053,%cx
mov $7513070,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10053,%ax
fld %ax
mov 10050,%ax
mov %ax,%di
call asin
fld %ax
fsub
fstp %ax
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
exp:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10056
mov 10056,%ax
fld %ax
fexp
fstp %ax
mov %bp,%sp
pop %bp
ret
log:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10059
mov 10059,%ax
fld %ax
flog
fstp %ax
mov %bp,%sp
pop %bp
ret
log3:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10062
mov 10062,%ax
mov %ax,%di
call log
fld %ax
push %cx
mov $10065,%cx
mov $4782969,0(%cx)
mov $1,%ax
stt 2(%cx)
pop %cx
mov $10065,%ax
mov %ax,%di
call log
fld %ax
fdiv
fstp %ax
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
log10:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10068
mov 10068,%ax
mov %ax,%di
call log
fld %ax
push %cx
mov $10071,%cx
mov $5314410,0(%cx)
mov $2,%ax
stt 2(%cx)
pop %cx
mov $10071,%ax
mov %ax,%di
call log
fld %ax
fdiv
fstp %ax
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
pow:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10074
mov %si,%ax
mov %ax,10077
mov 10077,%ax
fld %ax
mov 10074,%ax
mov %ax,%di
call log
fld %ax
fmul
fstp %ax
mov %ax,%di
call exp
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
floor:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10080
mov 10080,%ax
fld %ax
ffloor
fstp %ax
mov %bp,%sp
pop %bp
ret
ceil:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10083
mov 10083,%ax
fld %ax
fneg
fstp %ax
mov %ax,%di
call floor
fld %ax
fneg
fstp %ax
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
round:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10086
mov 10086,%ax
fld %ax
push %cx
mov $10089,%cx
mov $7174454,0(%cx)
mov $-1,%ax
stt 2(%cx)
pop %cx
mov $10089,%ax
fld %ax
fadd
fstp %ax
mov %ax,%di
call floor
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
trunc:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10092
mov 10092,%ax
fld %ax
push %cx
mov $10095,%cx
mov $0,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10095,%ax
fld %ax
fcmp
jl _L9
mov $1,%ax
_L9:
mov $-1,%ax
_L10:
cmp $0, %ax
jle _L7
mov 10092,%ax
fld %ax
fneg
fstp %ax
mov %ax,%di
call floor
fld %ax
fneg
fstp %ax
mov %bp,%sp
pop %bp
ret
jmp _L8
_L7:
mov 10092,%ax
mov %ax,%di
call floor
mov %bp,%sp
pop %bp
ret
_L8:
mov %bp,%sp
pop %bp
ret
hypot:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10098
mov %si,%ax
mov %ax,10101
mov 10098,%ax
fld %ax
mov 10098,%ax
fld %ax
fmul
fstp %ax
fld %ax
mov 10101,%ax
fld %ax
mov 10101,%ax
fld %ax
fmul
fstp %ax
fld %ax
fadd
fstp %ax
mov %ax,%di
call sqrt
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
f_abs:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10104
mov 10104,%ax
fld %ax
fabs
fstp %ax
mov %bp,%sp
pop %bp
ret
fmin:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10107
mov %si,%ax
mov %ax,10110
mov 10107,%ax
fld %ax
mov 10110,%ax
fld %ax
fcmp
jl _L13
mov $1,%ax
_L13:
mov $-1,%ax
_L14:
cmp $0, %ax
jle _L11
mov 10107,%ax
mov %bp,%sp
pop %bp
ret
jmp _L12
_L11:
mov 10110,%ax
mov %bp,%sp
pop %bp
ret
_L12:
mov %bp,%sp
pop %bp
ret
fmax:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10113
mov %si,%ax
mov %ax,10116
mov 10113,%ax
fld %ax
mov 10116,%ax
fld %ax
fcmp
mov $1,%ax
jg _L17
mov $-1,%ax
_L17:
cmp $0, %ax
jle _L15
mov 10113,%ax
mov %bp,%sp
pop %bp
ret
jmp _L16
_L15:
mov 10116,%ax
mov %bp,%sp
pop %bp
ret
_L16:
mov %bp,%sp
pop %bp
ret
isfinite:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10119
mov 10119,%ax
fld %ax
push %cx
mov $10122,%cx
mov $4782969,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10122,%ax
fld %ax
push %cx
mov $10125,%cx
mov $0,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10125,%ax
fld %ax
fdiv
fstp %ax
fld %ax
fcmp
jne _L18
mov $-1,%ax
_L18:
cst $0,%ax
jl _L19
push %ax
mov 10119,%ax
fld %ax
push %cx
mov $10128,%cx
mov $4782969,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10128,%ax
fld %ax
push %cx
mov $10131,%cx
mov $0,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10131,%ax
fld %ax
fdiv
fstp %ax
fld %ax
fneg
fstp %ax
fld %ax
fcmp
jne _L20
mov $-1,%ax
_L20:
cst $0,%ax
pop %cx
and %cx,%ax
_L19:
cst $0,%ax
jl _L21
push %ax
mov 10119,%ax
fld %ax
push %cx
mov $10134,%cx
mov $0,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10134,%ax
fld %ax
push %cx
mov $10137,%cx
mov $0,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10137,%ax
fld %ax
fdiv
fstp %ax
fld %ax
fcmp
jne _L22
mov $-1,%ax
_L22:
cst $0,%ax
pop %cx
and %cx,%ax
_L21:
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
isinf:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10140
mov 10140,%ax
fld %ax
push %cx
mov $10143,%cx
mov $4782969,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10143,%ax
fld %ax
push %cx
mov $10146,%cx
mov $0,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10146,%ax
fld %ax
fdiv
fstp %ax
fld %ax
fcmp
mov $1,%ax
je _L23
mov $-1,%ax
_L23:
cst $0,%ax
jg _L24
push %ax
mov 10140,%ax
fld %ax
push %cx
mov $10149,%cx
mov $4782969,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10149,%ax
fld %ax
push %cx
mov $10152,%cx
mov $0,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10152,%ax
fld %ax
fdiv
fstp %ax
fld %ax
fneg
fstp %ax
fld %ax
fcmp
mov $1,%ax
je _L25
mov $-1,%ax
_L25:
cst $0,%ax
pop %cx
or %cx,%ax
_L24:
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
isnan:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10155
mov 10155,%ax
sub $2,%sp
mov %ax,10158
mov 10158,%ax
push %ax
mov $2,%ax
pop %cx
add %cx,%ax
mov 0(%ax),%ax
sub $2,%sp
mov %ax,10160
mov 10160,%ax
push %ax
mov $21523360,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
je _L26
mov $-1,%ax
_L26:
cst $0,%ax
jl _L27
push %ax
mov 10155,%ax
mov %ax,%di
call isinf
neg %ax
cst $0,%ax
pop %cx
and %cx,%ax
_L27:
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
main:
push %bp
mov %sp,%bp
sub $729,%sp
push %cx
mov $10162,%cx
mov $9565938,0(%cx)
mov $0,%ax
stt 2(%cx)
pop %cx
mov $10162,%ax
mov %ax,%di
call sqrt
mov %ax,%di
call putf
mov $0,%ax
mov %ax,%dx
mov $0nDD,%ax
int $0
mov %bp,%sp
pop %bp
ret
