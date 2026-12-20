# struct of a Decode TYPE

# macro in fetch stage
# diff in snpc & dnpc
# video lecture

enter inst in x86, 
if we break it into 2 uop, which can be inserted with other inst

# how test in am-kernel call nemu??
how cpu test in amkernel test link with nemu??

what is in am makefile, why it is so complex 

# implement the inst in dummy.c
```
	auipc
addi
jal
li
ret
sw
mv
j
```

# imm decode in nemu

# func 3 & func7 in nemu
```
	it just need the work of writing the mask
```
# li
```
	this is a pseudo inst
	it is addi rd x0 imm
```
# mv
```
	this is addi rd rs1,0
	it just cp a rs to rd
```
# addi
```
addi rd rs1 imm
rd = rs1 + immI
```
# j
```
	j is a pseudo inst of jal
	j x0 offset
```
# jal
```
	store the pc+4 to the rd
	JAL指令采用J型格式（opcode=1101111），J型立即数编码以2字节为倍数的有符号偏移量，经符号扩展后与当前JAL指令地址相加得到跳转目标地址。
	这个2字节为倍数是什么意思???
	
	jal has nothing with reg src only with a rd
	so dont care reg when this inst comes error
	
```
# ret
```
	is pseduo jalr
```
# jalr
```
1 R(rd) = pc + 4
2 dnpc  = SET_LOWEST_BIT_ZERO(rs1 + imm)

jalr: this will cope with a reg to work
```

# sw
```
	all data in mem is little endian, we need some shift when read/write
	
	wait
	why the is no little endian in some mem macro??
```

# more k-test and inst implement
1 how to make the objdump better
	at the samr time it also show the original inst, and the pseduo inst
2 where is the dump tool work in make? i didnt see it!
```
	this dump work in nemu.mk
```


# seqz
```
	pseudo sltiu rd rs 1
```

# sltiu

## thing dont need care now
```
	the string.c & hello-str may need device later
```
## tool to grep the inst we need to imple
```
	i need a tool to grep the objdump file,
	get the inst in them 
	and sort
	
	i need to make the makefile better
	to store all the history output, not the only
	latest
	this is the first task, we need a output dir contain
	all the txt, and do grep later
	this work need 2 consideration
		1 the dir
		2 the later build need to find src in this dir
		
		
	其实这个最开始不要指定ALL来进行覆盖就行,
	至于输出的dir, 也都是一样的
```
### if MAKECMDGOALS == NULL
```
	there is a if branch to set the default task as image
	
```


## how to imple the inst nicely?

how to test a single inst conceniently??


# warning

## beq
```
	if the the tariget addr is not align, (if the condition == true)
	this raise error
	how to raise error in nemu?
	
	we can use ebreak as a example
	ebreak use a NEMUTRAP to assert
	
	we may need to set state
	but what is the diff between states
	
	enum { NEMU_RUNNING, NEMU_STOP, NEMU_END, NEMU_ABORT, NEMU_QUIT };
	
	the error raising may need some previ level reg and 
	mode to handle

``` 

## lw
```
	when rd = x0
	this inst makes no sense, but cast error
```

# 32 vs 64
## lw
```
	the orignal lw inst load only 32 bits to rd,
	when it comes to 64bits reg
	the data need sext
```

# debug

```
is there any LOG gen the inst flow? i need the dnpc
```

beq 的和宏直接abort, 那么就是没有对齐
既然pc肯定是对齐的, 那么就是imm出问题, immB
但是 there is a inst bne
has that inst gone in early time, but that inst didnt abort??

we need to check have bne gone first. if that case , imm B may error free, or just by chance it didnt cast abort?
i guess the last case, since beq in check section cast

uuh it just the idx of the original inst errro, when 11:8 i write 11:6

# ebreak

it looks like we can go to ebreak!!
but the $a0 != 0, oops
by the way why we need to check a0??

i use wp to stop when the pc comes to the inst i want
and i also use the jump tag in S code to check the flow

```
8000001c:	00100513          	li	a0,1
80000020:	00112623          	sw	ra,12(sp)
80000024:	0e8000ef          	jal	8000010c <halt>

the li is fine, jal is fine
wait why do we need to enter 'check' section?

80000010 <check>:
80000010:	00050463          	beqz	a0,80000018 <check+0x8>
80000014:	00008067          	ret
80000018:	ff010113          	addi	sp,sp,-16
8000001c:	00100513          	li	a0,1
80000020:	00112623          	sw	ra,12(sp)
80000024:	0e8000ef          	jal	8000010c <halt>


if beqz work we will go to addi and then li.
```

# M extension

~~yes there are only 2 inst in this extension  ~~
this is totally wrong!!
there are also MULH MULW REM and so on(but not too much)

## mul
```
this does * op
```
## mulh
```
we have 2 uint32 src
we need to do signed * and get [63:32]

we need:
(int64_t)(int32_t)src1 * (int64_t)(int32_t)src2
if we just (int64_t)src1, the hi place at all 0 in any
case!!!
```

## div
```
DIV 是 M 扩展的 XLEN 位有符号整数除法：rs1 是被除数，rs2 是除数，商向零方向取整并写入 rd。除数为零时商为全 1（即 -1）；有符号溢出只发生在最小负数除以 -1，商等于被除数。
```

# slli

```
	note this inst take the [4:0] of immI as shamt
```