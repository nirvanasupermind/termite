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
assert:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10020
mov 10020,%ax
neg %ax
cmp $0, %ax
jle _L7
mov $65,%ax
mov %ax,10022
mov $83,%ax
mov %ax,10023
mov $83,%ax
mov %ax,10024
mov $69,%ax
mov %ax,10025
mov $82,%ax
mov %ax,10026
mov $84,%ax
mov %ax,10027
mov $73,%ax
mov %ax,10028
mov $79,%ax
mov %ax,10029
mov $78,%ax
mov %ax,10030
mov $32,%ax
mov %ax,10031
mov $70,%ax
mov %ax,10032
mov $65,%ax
mov %ax,10033
mov $73,%ax
mov %ax,10034
mov $76,%ax
mov %ax,10035
mov $69,%ax
mov %ax,10036
mov $68,%ax
mov %ax,10037
mov $0,%ax
mov %ax,10038
mov $10022,%ax
push %ax
pop %di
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
sqrt:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10039
mov 10039,%ax
fld %ax
mov $0,10042
ldt $0
stt 10044
mov $10042,%ax
fld %ax
fadd
mov $10045,%ax
fstp %ax
sub $3,%sp
mov %ax,10048
mov 10048,%ax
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
mov %ax,10051
mov 10051,%ax
fld %ax
mov $0,10054
ldt $0
stt 10056
mov $10054,%ax
fld %ax
fadd
mov $10057,%ax
fstp %ax
sub $3,%sp
mov %ax,10060
mov 10060,%ax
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
mov %ax,10063
mov 10063,%ax
fld %ax
mov $0,10066
ldt $0
stt 10068
mov $10066,%ax
fld %ax
fadd
mov $10069,%ax
fstp %ax
sub $3,%sp
mov %ax,10072
mov 10072,%ax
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
mov %ax,10075
mov 10075,%ax
fld %ax
mov $0,10078
ldt $0
stt 10080
mov $10078,%ax
fld %ax
fadd
mov $10081,%ax
fstp %ax
sub $3,%sp
mov %ax,10084
mov 10084,%ax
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
mov %ax,10087
mov %si,%ax
mov %ax,10090
mov 10090,%ax
fld %ax
mov $0,10093
ldt $0
stt 10095
mov $10093,%ax
fld %ax
fadd
mov $10096,%ax
fstp %ax
sub $3,%sp
mov %ax,10099
mov 10087,%ax
fld %ax
mov 10099,%ax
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
mov %ax,10102
mov 10102,%ax
push %ax
mov $4782969,10105
ldt $0
stt 10107
mov $10105,%ax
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
mov %ax,10108
mov 10108,%ax
push %ax
mov $4782969,10111
ldt $0
stt 10113
mov $10111,%ax
fld %ax
mov 10108,%ax
fld %ax
mov 10108,%ax
fld %ax
fmul
mov $10114,%ax
fstp %ax
fld %ax
fsub
mov $10117,%ax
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
mov %ax,10120
mov $7513070,10123
ldt $0
stt 10125
mov $10123,%ax
fld %ax
mov 10120,%ax
push %ax
pop %di
call asin
fld %ax
fsub
mov $10126,%ax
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
mov %ax,10129
mov 10129,%ax
fld %ax
mov $0,10132
ldt $0
stt 10134
mov $10132,%ax
fld %ax
fadd
mov $10135,%ax
fstp %ax
sub $3,%sp
mov %ax,10138
mov 10138,%ax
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
mov %ax,10141
mov 10141,%ax
fld %ax
mov $0,10144
ldt $0
stt 10146
mov $10144,%ax
fld %ax
fadd
mov $10147,%ax
fstp %ax
sub $3,%sp
mov %ax,10150
mov 10150,%ax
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
mov %ax,10153
mov 10153,%ax
push %ax
pop %di
call log
fld %ax
mov $5254629,10156
ldt $0
stt 10158
mov $10156,%ax
fld %ax
fdiv
mov $10159,%ax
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
mov %ax,10162
mov 10162,%ax
push %ax
pop %di
call log
fld %ax
mov $11013193,10165
ldt $0
stt 10167
mov $10165,%ax
fld %ax
fdiv
mov $10168,%ax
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
mov %ax,10171
mov 10171,%ax
fld %ax
mov $0,10174
ldt $0
stt 10176
mov $10174,%ax
fld %ax
fadd
mov $10177,%ax
fstp %ax
sub $3,%sp
mov %ax,10180
mov 10180,%ax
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
mov %ax,10183
mov 10183,%ax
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
mov %ax,10186
mov 10186,%ax
fld %ax
mov $7174453,10189
ldt $-1
stt 10191
mov $10189,%ax
fld %ax
fadd
mov $10192,%ax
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
mov %ax,10195
mov 10195,%ax
fld %ax
mov $0,10198
ldt $0
stt 10200
mov $10198,%ax
fld %ax
fcmp
mov $1,%ax
jl _L11
mov $-1,%ax
_L11:
cmp $0, %ax
jle _L9
mov 10195,%ax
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
jmp _L10
_L9:
mov 10195,%ax
push %ax
pop %di
call floor
mov %bp,%sp
pop %bp
ret
_L10:
mov %bp,%sp
pop %bp
ret
hypot:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10201
mov %si,%ax
mov %ax,10204
mov 10201,%ax
fld %ax
mov 10201,%ax
fld %ax
fmul
mov $10207,%ax
fstp %ax
fld %ax
mov 10204,%ax
fld %ax
mov 10204,%ax
fld %ax
fmul
mov $10210,%ax
fstp %ax
fld %ax
fadd
mov $10213,%ax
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
mov %ax,10216
mov 10216,%ax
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
mov %ax,10219
mov %si,%ax
mov %ax,10222
mov 10219,%ax
fld %ax
mov 10222,%ax
fld %ax
fcmp
mov $1,%ax
jl _L14
mov $-1,%ax
_L14:
cmp $0, %ax
jle _L12
mov 10219,%ax
mov %bp,%sp
pop %bp
ret
jmp _L13
_L12:
mov 10222,%ax
mov %bp,%sp
pop %bp
ret
_L13:
mov %bp,%sp
pop %bp
ret
fmax:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10225
mov %si,%ax
mov %ax,10228
mov 10225,%ax
fld %ax
mov 10228,%ax
fld %ax
fcmp
mov $1,%ax
jg _L17
mov $-1,%ax
_L17:
cmp $0, %ax
jle _L15
mov 10225,%ax
mov %bp,%sp
pop %bp
ret
jmp _L16
_L15:
mov 10228,%ax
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
mov %ax,10231
mov 10231,%ax
fld %ax
mov $4782969,10234
ldt $0
stt 10236
mov $10234,%ax
fld %ax
mov $0,10237
ldt $0
stt 10239
mov $10237,%ax
fld %ax
fdiv
mov $10240,%ax
fstp %ax
fld %ax
fcmp
mov $1,%ax
jne _L18
mov $-1,%ax
_L18:
cst $0,%ax
jl _L19
push %ax
mov 10231,%ax
fld %ax
mov $4782969,10243
ldt $0
stt 10245
mov $10243,%ax
fld %ax
mov $0,10246
ldt $0
stt 10248
mov $10246,%ax
fld %ax
fdiv
mov $10249,%ax
fstp %ax
fld %ax
fneg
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
cst $0,%ax
jl _L21
push %ax
mov 10231,%ax
fld %ax
mov $0,10252
ldt $0
stt 10254
mov $10252,%ax
fld %ax
mov $0,10255
ldt $0
stt 10257
mov $10255,%ax
fld %ax
fdiv
mov $10258,%ax
fstp %ax
fld %ax
fcmp
mov $1,%ax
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
mov %ax,10261
mov 10261,%ax
fld %ax
mov $4782969,10264
ldt $0
stt 10266
mov $10264,%ax
fld %ax
mov $0,10267
ldt $0
stt 10269
mov $10267,%ax
fld %ax
fdiv
mov $10270,%ax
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
mov 10261,%ax
fld %ax
mov $4782969,10273
ldt $0
stt 10275
mov $10273,%ax
fld %ax
mov $0,10276
ldt $0
stt 10278
mov $10276,%ax
fld %ax
fdiv
mov $10279,%ax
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
mov %ax,10282
mov 10282,%ax
sub $2,%sp
mov %ax,10285
mov 10285,%ax
push %ax
mov $2,%ax
pop %cx
add %cx,%ax
mov 0(%ax),%ax
sub $2,%sp
mov %ax,10287
mov 10287,%ax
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
mov 10282,%ax
push %ax
pop %di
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
ipow:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10289
mov %si,%ax
mov %ax,10291
mov 10291,%ax
push %ax
mov $0,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
jge _L28
mov $-1,%ax
_L28:
push %ax
pop %di
call assert
mov 10291,%ax
push %ax
mov $0,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
je _L31
mov $-1,%ax
_L31:
cmp $0, %ax
jle _L29
mov $1,%ax
mov %bp,%sp
pop %bp
ret
jmp _L30
_L29:
_L30:
mov 10289,%ax
push %ax
mov $3,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
je _L34
mov $-1,%ax
_L34:
cst $0,%ax
jl _L35
push %ax
mov 10291,%ax
push %ax
mov $16,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
jl _L36
mov $-1,%ax
_L36:
cst $0,%ax
pop %cx
and %cx,%ax
_L35:
cmp $0, %ax
jle _L32
mov $1,%ax
push %ax
mov 10291,%ax
pop %cx
xchg %cx,%ax
shl %cx,%ax
mov %bp,%sp
pop %bp
ret
jmp _L33
_L32:
_L33:
mov 10289,%ax
push %ax
mov $3,%ax
neg %ax
pop %cx
cmp %ax,%cx
mov $1,%ax
je _L39
mov $-1,%ax
_L39:
cst $0,%ax
jl _L40
push %ax
mov 10291,%ax
push %ax
mov $16,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
jl _L41
mov $-1,%ax
_L41:
cst $0,%ax
pop %cx
and %cx,%ax
_L40:
cmp $0, %ax
jle _L37
mov 10291,%ax
push %ax
mov $2,%ax
pop %cx
xchg %cx,%ax
div %cx
mov %dx,%ax
push %ax
mov $0,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
je _L44
mov $-1,%ax
_L44:
cmp $0, %ax
jle _L42
mov $1,%ax
push %ax
mov 10291,%ax
pop %cx
xchg %cx,%ax
shl %cx,%ax
mov %bp,%sp
pop %bp
ret
jmp _L43
_L42:
_L43:
mov $1,%ax
push %ax
mov 10291,%ax
pop %cx
xchg %cx,%ax
shl %cx,%ax
neg %ax
mov %bp,%sp
pop %bp
ret
jmp _L38
_L37:
_L38:
mov $1,%ax
sub $2,%sp
mov %ax,10293
jmp _L46
_L45:
mov 10291,%ax
push %ax
mov $2,%ax
pop %cx
xchg %cx,%ax
div %cx
mov %dx,%ax
push %ax
mov $1,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
je _L49
mov $-1,%ax
_L49:
cmp $0, %ax
jle _L47
mov 10293,%ax
push %ax
mov 10289,%ax
pop %cx
mul %cx
mov %ax,10293
jmp _L48
_L47:
_L48:
mov 10291,%ax
push %ax
mov $2,%ax
pop %cx
xchg %cx,%ax
div %cx
mov %ax,10291
mov 10291,%ax
push %ax
mov $0,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
jg _L52
mov $-1,%ax
_L52:
cmp $0, %ax
jle _L50
mov 10289,%ax
push %ax
mov 10289,%ax
pop %cx
mul %cx
mov %ax,10289
jmp _L51
_L50:
_L51:
_L46:
mov 10291,%ax
push %ax
mov $0,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
jg _L53
mov $-1,%ax
_L53:
cmp $0, %ax
jg _L45
mov 10293,%ax
mov %bp,%sp
pop %bp
ret
mov %bp,%sp
pop %bp
ret
powi:
push %bp
mov %sp,%bp
sub $729,%sp
mov %di,%ax
mov %ax,10295
mov %si,%ax
mov %ax,10298
mov 10298,%ax
push %ax
mov $0,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
jl _L56
mov $-1,%ax
_L56:
cmp $0, %ax
jle _L54
mov $4782969,10300
ldt $0
stt 10302
mov $10300,%ax
fld %ax
mov 10295,%ax
fld %ax
fdiv
mov $10303,%ax
fstp %ax
mov %ax,10295
mov 10298,%ax
neg %ax
mov %ax,10298
jmp _L55
_L54:
_L55:
mov $4782969,10306
ldt $0
stt 10308
mov $10306,%ax
sub $3,%sp
mov %ax,10309
jmp _L58
_L57:
mov 10298,%ax
push %ax
mov $2,%ax
pop %cx
xchg %cx,%ax
div %cx
mov %dx,%ax
push %ax
mov $1,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
je _L61
mov $-1,%ax
_L61:
cmp $0, %ax
jle _L59
mov 10309,%ax
fld %ax
mov 10295,%ax
fld %ax
fmul
mov $10312,%ax
fstp %ax
mov %ax,10309
jmp _L60
_L59:
_L60:
mov 10298,%ax
push %ax
mov $2,%ax
pop %cx
xchg %cx,%ax
div %cx
mov %ax,10298
mov 10298,%ax
push %ax
mov $0,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
jg _L64
mov $-1,%ax
_L64:
cmp $0, %ax
jle _L62
mov 10295,%ax
fld %ax
mov 10295,%ax
fld %ax
fmul
mov $10315,%ax
fstp %ax
mov %ax,10295
jmp _L63
_L62:
_L63:
_L58:
mov 10298,%ax
push %ax
mov $0,%ax
pop %cx
cmp %ax,%cx
mov $1,%ax
jg _L65
mov $-1,%ax
_L65:
cmp $0, %ax
jg _L57
mov 10309,%ax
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
mov %ax,10318
mov %si,%ax
mov %ax,10321
mov 10321,%ax
fld %ax
mov $7174453,10324
ldt $15
stt 10326
mov $10324,%ax
fld %ax
fneg
fstp %ax
fld %ax
fcmp
mov $1,%ax
jge _L68
mov $-1,%ax
_L68:
cst $0,%ax
jl _L69
push %ax
mov 10321,%ax
fld %ax
mov $7174453,10327
ldt $15
stt 10329
mov $10327,%ax
fld %ax
fcmp
mov $1,%ax
jle _L70
mov $-1,%ax
_L70:
cst $0,%ax
pop %cx
and %cx,%ax
_L69:
cmp $0, %ax
jle _L66
mov 10321,%ax
fld %ax
mov 10321,%ax
push %ax
pop %di
call floor
fld %ax
fcmp
mov $1,%ax
je _L73
mov $-1,%ax
_L73:
cmp $0, %ax
jle _L71
mov 10318,%ax
push %ax
mov 10321,%ax
fld %ax
fistp $9990
mov 9990,%ax
push %ax
pop %si
pop %di
call powi
mov %bp,%sp
pop %bp
ret
jmp _L72
_L71:
_L72:
jmp _L67
_L66:
_L67:
mov 10318,%ax
fld %ax
mov $0,10330
ldt $0
stt 10332
mov $10330,%ax
fld %ax
fcmp
mov $1,%ax
jl _L76
mov $-1,%ax
_L76:
cmp $0, %ax
jle _L74
mov 10321,%ax
fld %ax
mov 10321,%ax
push %ax
pop %di
call floor
fld %ax
fcmp
mov $1,%ax
jne _L79
mov $-1,%ax
_L79:
cmp $0, %ax
jle _L77
mov $0,10333
ldt $0
stt 10335
mov $10333,%ax
fld %ax
mov $0,10336
ldt $0
stt 10338
mov $10336,%ax
fld %ax
fdiv
mov $10339,%ax
fstp %ax
mov %bp,%sp
pop %bp
ret
jmp _L78
_L77:
mov 10321,%ax
fld %ax
mov $9565938,10342
ldt $0
stt 10344
mov $10342,%ax
fld %ax
fmod
mov $10345,%ax
fstp %ax
fld %ax
mov $0,10348
ldt $0
stt 10350
mov $10348,%ax
fld %ax
fcmp
mov $1,%ax
je _L82
mov $-1,%ax
_L82:
cmp $0, %ax
jle _L80
mov 10318,%ax
fld %ax
fneg
fstp %ax
push %ax
mov 10321,%ax
push %ax
pop %si
pop %di
call pow
mov %bp,%sp
pop %bp
ret
jmp _L81
_L80:
mov 10318,%ax
fld %ax
fneg
fstp %ax
push %ax
mov 10321,%ax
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
_L81:
_L78:
jmp _L75
_L74:
mov 10321,%ax
fld %ax
mov 10318,%ax
push %ax
pop %di
call log
fld %ax
fmul
mov $10351,%ax
fstp %ax
push %ax
pop %di
call exp
mov %bp,%sp
pop %bp
ret
_L75:
mov %bp,%sp
pop %bp
ret
main:
push %bp
mov %sp,%bp
sub $729,%sp
ldt $65
sub $1,%sp
mov %ax,10354
mov 10354,%ax
push %ax
pop %di
call puti
mov $0,%ax
mov %ax,%dx
mov $0nDD,%ax
int $0
mov %bp,%sp
pop %bp
ret
