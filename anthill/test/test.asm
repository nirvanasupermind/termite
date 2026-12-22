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
push %ax
pop %di
call fputi
ldt $10
push %ax
pop %di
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
push %ax
pop %di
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
push %ax
pop %di
call fputs
ldt $10
push %ax
pop %di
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
mov $0,10023
ldt $0
stt 10025
mov $10023,%ax
fld %ax
fadd
mov $10026,%ax
fstp %ax
sub $3,%sp
mov %ax,10029
mov 10029,%ax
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
mov %ax,10032
mov 10032,%ax
fld %ax
mov $0,10035
ldt $0
stt 10037
mov $10035,%ax
fld %ax
fadd
mov $10038,%ax
fstp %ax
sub $3,%sp
mov %ax,10041
mov 10041,%ax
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
mov %ax,10044
mov 10044,%ax
fld %ax
mov $0,10047
ldt $0
stt 10049
mov $10047,%ax
fld %ax
fadd
mov $10050,%ax
fstp %ax
sub $3,%sp
mov %ax,10053
mov 10053,%ax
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
mov %ax,10056
mov 10056,%ax
fld %ax
mov $0,10059
ldt $0
stt 10061
mov $10059,%ax
fld %ax
fadd
mov $10062,%ax
fstp %ax
sub $3,%sp
mov %ax,10065
mov 10065,%ax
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
mov %ax,10068
mov %si,%ax
mov %ax,10071
mov 10071,%ax
fld %ax
mov $0,10074
ldt $0
stt 10076
mov $10074,%ax
fld %ax
fadd
mov $10077,%ax
fstp %ax
sub $3,%sp
mov %ax,10080
mov 10068,%ax
fld %ax
mov 10080,%ax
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
mov %ax,10083
mov 10083,%ax
push %ax
mov $4782969,10086
ldt $0
stt 10088
mov $10086,%ax
push %ax
pop %si
pop %di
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
mov %ax,10089
mov 10089,%ax
push %ax
mov $4782969,10092
ldt $0
stt 10094
mov $10092,%ax
fld %ax
mov 10089,%ax
fld %ax
mov 10089,%ax
fld %ax
fmul
mov $10095,%ax
fstp %ax
fld %ax
fsub
mov $10098,%ax
fstp %ax
push %ax
pop %di
call sqrt
push %ax
pop %si
pop %di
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
mov %ax,10101
mov $7513070,10104
ldt $0
stt 10106
mov $10104,%ax
fld %ax
mov 10101,%ax
push %ax
pop %di
call asin
fld %ax
fsub
mov $10107,%ax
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
mov %ax,10110
mov 10110,%ax
fld %ax
mov $0,10113
ldt $0
stt 10115
mov $10113,%ax
fld %ax
fadd
mov $10116,%ax
fstp %ax
sub $3,%sp
mov %ax,10119
mov 10119,%ax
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
mov %ax,10122
mov 10122,%ax
fld %ax
mov $0,10125
ldt $0
stt 10127
mov $10125,%ax
fld %ax
fadd
mov $10128,%ax
fstp %ax
sub $3,%sp
mov %ax,10131
mov 10131,%ax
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
mov %ax,10134
mov 10134,%ax
push %ax
pop %di
call log
fld %ax
mov $5254629,10137
ldt $0
stt 10139
mov $10137,%ax
fld %ax
fdiv
mov $10140,%ax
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
mov %ax,10143
mov 10143,%ax
push %ax
pop %di
call log
fld %ax
mov $11013193,10146
ldt $0
stt 10148
mov $10146,%ax
fld %ax
fdiv
mov $10149,%ax
fstp %ax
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
mov %ax,10152
mov 10152,%ax
fld %ax
mov $0,10155
ldt $0
stt 10157
mov $10155,%ax
fld %ax
fadd
mov $10158,%ax
fstp %ax
sub $3,%sp
mov %ax,10161
mov 10161,%ax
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
mov %ax,10164
mov 10164,%ax
fld %ax
fneg
fstp %ax
push %ax
pop %di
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
mov %ax,10167
mov 10167,%ax
fld %ax
mov $7174453,10170
ldt $-1
stt 10172
mov $10170,%ax
fld %ax
fadd
mov $10173,%ax
fstp %ax
push %ax
pop %di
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
mov %ax,10176
mov 10176,%ax
fld %ax
mov $0,10179
ldt $0
stt 10181
mov $10179,%ax
fld %ax
fcmp
mov $1,%ax
jl _L9
mov $-1,%ax
_L9:
cmp $0, %ax
jle _L7
mov 10176,%ax
fld %ax
fneg
fstp %ax
push %ax
pop %di
call floor
fld %ax
fneg
fstp %ax
mov %bp,%sp
pop %bp
ret
jmp _L8
_L7:
mov 10176,%ax
push %ax
pop %di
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
mov %ax,10182
mov %si,%ax
mov %ax,10185
mov 10182,%ax
fld %ax
mov 10182,%ax
fld %ax
fmul
mov $10188,%ax
fstp %ax
fld %ax
mov 10185,%ax
fld %ax
mov 10185,%ax
fld %ax
fmul
mov $10191,%ax
fstp %ax
fld %ax
fadd
mov $10194,%ax
fstp %ax
push %ax
pop %di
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
mov %ax,10197
mov 10197,%ax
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
mov %ax,10200
mov %si,%ax
mov %ax,10203
mov 10200,%ax
fld %ax
mov 10203,%ax
fld %ax
fcmp
mov $1,%ax
jl _L12
mov $-1,%ax
_L12:
cmp $0, %ax
jle _L10
mov 10200,%ax
mov %bp,%sp
pop %bp
ret
jmp _L11
_L10:
mov 10203,%ax
mov %bp,%sp
pop %bp
ret
_L11:
mov %bp,%sp
pop %bp
ret
fmax:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10206
mov %si,%ax
mov %ax,10209
mov 10206,%ax
fld %ax
mov 10209,%ax
fld %ax
fcmp
mov $1,%ax
jg _L15
mov $-1,%ax
_L15:
cmp $0, %ax
jle _L13
mov 10206,%ax
mov %bp,%sp
pop %bp
ret
jmp _L14
_L13:
mov 10209,%ax
mov %bp,%sp
pop %bp
ret
_L14:
mov %bp,%sp
pop %bp
ret
isfinite:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10212
mov 10212,%ax
fld %ax
mov $4782969,10215
ldt $0
stt 10217
mov $10215,%ax
fld %ax
mov $0,10218
ldt $0
stt 10220
mov $10218,%ax
fld %ax
fdiv
mov $10221,%ax
fstp %ax
fld %ax
fcmp
mov $1,%ax
jne _L16
mov $-1,%ax
_L16:
cst $0,%ax
jl _L17
push %ax
mov 10212,%ax
fld %ax
mov $4782969,10224
ldt $0
stt 10226
mov $10224,%ax
fld %ax
mov $0,10227
ldt $0
stt 10229
mov $10227,%ax
fld %ax
fdiv
mov $10230,%ax
fstp %ax
fld %ax
fneg
fstp %ax
fld %ax
fcmp
mov $1,%ax
jne _L18
mov $-1,%ax
_L18:
cst $0,%ax
pop %cx
and %cx,%ax
_L17:
cst $0,%ax
jl _L19
push %ax
mov 10212,%ax
fld %ax
mov $0,10233
ldt $0
stt 10235
mov $10233,%ax
fld %ax
mov $0,10236
ldt $0
stt 10238
mov $10236,%ax
fld %ax
fdiv
mov $10239,%ax
fstp %ax
fld %ax
fcmp
mov $1,%ax
jne _L20
mov $-1,%ax
_L20:
cst $0,%ax
pop %cx
and %cx,%ax
_L19:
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
mov %ax,10242
mov 10242,%ax
fld %ax
mov $4782969,10245
ldt $0
stt 10247
mov $10245,%ax
fld %ax
mov $0,10248
ldt $0
stt 10250
mov $10248,%ax
fld %ax
fdiv
mov $10251,%ax
fstp %ax
fld %ax
fcmp
mov $1,%ax
je _L21
mov $-1,%ax
_L21:
cst $0,%ax
jg _L22
push %ax
mov 10242,%ax
fld %ax
mov $4782969,10254
ldt $0
stt 10256
mov $10254,%ax
fld %ax
mov $0,10257
ldt $0
stt 10259
mov $10257,%ax
fld %ax
fdiv
mov $10260,%ax
fstp %ax
fld %ax
fneg
fstp %ax
fld %ax
fcmp
mov $1,%ax
je _L23
mov $-1,%ax
_L23:
cst $0,%ax
pop %cx
or %cx,%ax
_L22:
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
mov %ax,10263
mov 10263,%ax
sub $2,%sp
mov %ax,10266
mov 10266,%ax
push %ax
mov $2,%ax
pop %cx
add %cx,%ax
mov 0(%ax),%ax
sub $2,%sp
mov %ax,10268
mov 10268,%ax
push %ax
mov $21523360,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
je _L24
mov $-1,%ax
_L24:
cst $0,%ax
jl _L25
push %ax
mov 10263,%ax
push %ax
pop %di
call isinf
neg %ax
cst $0,%ax
pop %cx
and %cx,%ax
_L25:
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
fmod:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10270
mov %si,%ax
mov %ax,10273
mov 10270,%ax
fld %ax
mov 10270,%ax
fld %ax
mov 10273,%ax
fld %ax
fdiv
mov $10276,%ax
fstp %ax
push %ax
pop %di
call floor
fld %ax
mov 10273,%ax
fld %ax
fmul
mov $10279,%ax
fstp %ax
fld %ax
fsub
mov $10282,%ax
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
mov %ax,10285
mov %si,%ax
mov %ax,10288
mov 10285,%ax
fld %ax
mov $0,10291
ldt $0
stt 10293
mov $10291,%ax
fld %ax
fcmp
mov $1,%ax
jl _L28
mov $-1,%ax
_L28:
cmp $0, %ax
jle _L26
mov 10288,%ax
fld %ax
mov 10288,%ax
push %ax
pop %di
call floor
fld %ax
fcmp
mov $1,%ax
jne _L31
mov $-1,%ax
_L31:
cmp $0, %ax
jle _L29
mov $0,10294
ldt $0
stt 10296
mov $10294,%ax
fld %ax
mov $0,10297
ldt $0
stt 10299
mov $10297,%ax
fld %ax
fdiv
mov $10300,%ax
fstp %ax
mov %bp,%sp
pop %bp
ret
jmp _L30
_L29:
mov 10288,%ax
push %ax
mov $9565938,10303
ldt $0
stt 10305
mov $10303,%ax
push %ax
pop %si
pop %di
call fmod
fld %ax
mov $4782969,10306
ldt $0
stt 10308
mov $10306,%ax
fld %ax
fcmp
mov $1,%ax
je _L34
mov $-1,%ax
_L34:
cmp $0, %ax
jle _L32
mov 10285,%ax
fld %ax
fneg
fstp %ax
push %ax
mov 10288,%ax
push %ax
pop %si
pop %di
call pow
fld %ax
fneg
fstp %ax
mov %bp,%sp
pop %bp
ret
jmp _L33
_L32:
mov 10285,%ax
fld %ax
fneg
fstp %ax
push %ax
mov 10288,%ax
push %ax
pop %si
pop %di
call pow
mov %bp,%sp
pop %bp
ret
_L33:
_L30:
jmp _L27
_L26:
mov 10288,%ax
fld %ax
mov 10285,%ax
push %ax
pop %di
call log
fld %ax
fmul
mov $10309,%ax
fstp %ax
push %ax
pop %di
call exp
mov %bp,%sp
pop %bp
ret
_L27:
mov %bp,%sp
pop %bp
ret
main:
push %bp
mov %sp,%bp
sub $729,%sp
mov $4782969,10312
ldt $2
stt 10314
mov $10312,%ax
fld %ax
fneg
fstp %ax
push %ax
mov $9565938,10315
ldt $0
stt 10317
mov $10315,%ax
push %ax
pop %si
pop %di
call fmod
push %ax
pop %di
call putf
mov $0,%ax
mov %ax,%dx
mov $0nDD,%ax
int $0
mov %bp,%sp
pop %bp
ret
