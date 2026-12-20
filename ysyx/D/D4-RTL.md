	# cp e11 to npc
```
we need to modify, and make some code better
```
## review code in e11
![[Pasted image 20260909204357.png]]
![[Pasted image 20260909205159.png]]
### what we implemented in e11
```
inst:
	根据讲义32I的除了fence和 pause ecall ebreak没有实现,其他
	都有
	但是minirv之外的指令实现得怎么样当时没有测试. 
	minirv的指令都通过, 其他的需要做好大范围报错的心理准备
```
# MiniRv
```
init PC with 0
GPR fit rv32E(16 regs)
```
# modify hardware arch in old e11
## rom & ram
```
we need to implement mem in cpp code, rather than in V code

and do we need rom now? we may just need ram only.
```
### mem load
```
we need to get the raw bin file form old proj dir
rathe using hex for V code. that cant fit c code directly.
```
### debug
```
the order in cpp code influence sim res
now sum.bin , a0 != 0, but trap into a cycle

rst in cpp code do something wrong with a mem in cpp
func? in cpp func i didnt write rst if statement
```
![[Pasted image 20260910094211.png]]

![[D4-RTL.png|442]]

![[Pasted image 20260910152328.png]]
我初始化clk为1
但是有rst,所以取指令取的是0地址的指令
但是在原来的版本里没有进行取指操作, inst为0
倒是在第2个rst的周期里取出0地址的指令
### debug finding!!
每次出问题的都是跳转指令之前的, 这个的PC越级写入了, 写入了跳转的目标地址, 而不是跳转指令本身的地址

必然是 cpp 与 verilog(verilator) 之间的时序问题

the right code:( demo)
```
    while (step) {
        top->clk = 0;
        step_and_dump_wave();
        top->from_cpp_Inst = rom_read(top->clk, top->rst, top->PC);

        top->clk = 1;
        step_and_dump_wave();
        top->from_cpp_Inst = rom_read(top->clk, top->rst, top->PC);

        step --;
    }

```

### ram 
i rm read clk ctr in ram  make it a comb logic
## clk logic ??
![[Pasted image 20260909211521.png]]
```
do i really need mix pos & neg edge?
what if i fail to pass some phy test in freqence?

i want to save 2 version
```



## summary
```
if u use F stage arch , all thing is fine.

if u want to re use the result of e11. do not use NextPC in cpp code. NextPC only for update PC in V code.
if u want to fetch inst. just wait until PC update
(after clk = ?? -> eval(); )

and most important:
	eval();
u need to konw when to use this func when clk trigers.
```

```e11
    while (step) {
        top->clk = 0;
        top->eval();
        top->from_cpp_Inst = rom_read(top->clk, top->rst, top->PC);
        step_and_dump_wave();

        top->clk = 1;
        step_and_dump_wave();

        step --;
    }
```

```F arch
    while (step) {
        top->clk = 1;
        top->eval();
        top->from_cpp_Inst = rom_read(top->rst, top->PC);
        step_and_dump_wave();

        top->clk = 0;
        step_and_dump_wave();

        step --;
    }
```

nothing diff right expect, the clk = 1 / 0
the most important is eval(); 
this write the NextPC to PC

## RAM in cpp
![[Pasted image 20260910205645.png]]

the word in module block like "Addr" will be cpp func args
the word outside like "MemOp" which is other module's output 
will be "output of verilog code which can reach with 
top->MemOp in cpp code" 

### debug
```
seg error.
how to open -g in verilator and trace which code cause seg error.
```

# verilator
## ebreak in NPC
```
first we need to decode ebreak in NPC
we need to recognisr it and go its own branch
later we exec some cpp func in V code??(still in check)
```

```
i used to use contr table in e11, but how this table well
designed? if i add new signal port, what should i do
```
## DPI-C in vlt
### V code -> cpp code
``` var
byte in sysyem v -> char in cpp

there are also :
bit / logic
int shortint ..
string...
```

### use DPI to implement mem in cpp


### cpp code -> V code 


# NPC
## test
针对模块化, 我们应该也能写一些make来针对性测试某些模块??
## verilator
```
vlt cc the cpp code, how to pass main arg to Vtop.elf by makefile like somrthing in AM.
such as we need to pass mem file path in make
```
## make 
```
i want to del the syn & sta module in mk.
```

## cpp code file manager and build
```
make a lib and include dir, and add -I $(inlclud_dir) in 
-CFALGS

 but the DPI func in cpp, i put them in mem.cpp
 this cause ld error?
 solution:
 in lib cpp file we need to inlclude dpi head
 and do not use static to def the dpi func
```

# link AM & NPC

## modify PC & fetch inst in npc
```
inst gen by kernel is start form 0x8000 0000
and default PC in NPC is 0. 
we need to do some thing like NMEU,which introduce a bias on mem addr (mem in code is a bare C array)
```

```
in my npc , pc can be set by rst signal, we just need to 
change the value of wire [31:0] addr_rst
but remember to add some cc to rst before real start.
```

```
meet seg error again when adding bias to addr

this fix(?) but inst always 0?
solution: the size and addr
0x8000000 != 0x80000000
0x8000 000   0x8000 0000
```

## add run to execu npc
![[Pasted image 20260911224207.png]]
```
"借鉴历史"
重新研究 之前的run是如何调用的
(我有点遗忘了...)
```

## add halt() for minirv npc
```
我觉得有必要再研究一下 AM的框架, 主要是 trm 文件里的函数是怎么链接到一起的
这个任务简单是简单直接 copy那个ebreak的inline汇编就行了.
但是后续的链接过程比较模糊
```

## ???
为什么回到之前的已经实现的版本里 pc还是跑飞了??
哦 我想起来了我去, 我们的sum的地址是从0开始的, 
但是在AM里约定PC是从0x8000 0000 开始的!!

## HIT GOOD or HIT BAD
```
so call checking is check main()'s ret value in a10
1 for error
0 for success
```
### expose reg to cpp level
# more test for mini rv npc
```
in test program, the cc count goes over 6000
so remember to cc(-1);
not cc(6000);
```

## kernel test
```
all pass
```

## riscv-test-am
```
M extension fails

is M extension cant be translated in to mini rv

there is a minirv-gcc in /AM/tool

问题在于 kernel里的测试含有 m 拓展, 可以编译为那几条核心的指令,
但是在riscv test里到是不行

我试图偷偷在common Cflag 加m拓展参数 AS的 阶段不报错了
但是npc运行出错. 我得进一步检测是不是指令没有翻译? 还是说按照 原本m的指令, 没有转化为核心指令.

使的没有转化为核心指令, 但是为什么在 kernel下的测试可以
但是riscv-test里不行?

in kernel we only have c file
but in rv-test there are .s file 

```

```
	riscv64-linux-gnu-gcc main.c -c -o main.o -march=rv32i_zicsr -mabi=ilp32

this is right, but
Ai: we need to call ld tool specially to link

	riscv64-linux-gnu-gcc main.c -c -o main.o -march=rv32i_zicsr -march=rv64i_zicsr -mabi=lp64
====>
in this cmd overwrite happen
first 32 then 64
no wonder in riscv32-nemu.mk:

COMMON_CFLAGS += -march=rv32im_zicsr -mabi=ilp32   # overwrite
LDFLAGS       += -melf32lriscv                     # overwrite
(this two cmd do "append")

```

```
其实应该是AS工具不是"编译器" 无法进行优化
AS只能进行最后的直接翻译.
```

```
我发现, 在npc.mk里AM_SRC里面没有libgcc的东西
我先尝试添加div.S
还有那个头文件 riscv-asm.h
似乎在div.S里会用到
我得找那个include的参数设置
```