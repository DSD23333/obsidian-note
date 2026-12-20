# intro

```
RTL -> syn(based on PDK?) -> netlist -> GDSII
```

```
ysyx proj: yosys-sta: yosys+icsprout55_PDK+iSTA

ista is static time analysis(time logic??)



```

## install yosys-sta and try

```
	plz check your spell of word, when setting PATH or something like that
	this drive me mad when writing Makefile...
```

# how yosys run to gen netlist?

## 细化

```
获取token 
```
## 粗粒度综合

### porc & opt
```
RTLIL -> proc -> opt

what is fan-out:
	in some opt, repeated unit is reduced to one, the this one need to drive more next-stage unit, which cause some physical delay, and support presure.
	fan-out is the num of next-stage unit.so this kind of opt cut the S down, but scarify the power & speed of chip
	in contrast, it can also add unit to speed up.
```

### fsm & mem recognition & process

## 细粒度综合

```
	further process in gate level
```

### techmap in yosys
```
	note: in yosys, techmap inst means 2 process,
	1 fine grain sys
	2 map to tech (if not file provided, use default one)
	
	in ysyx techmap inst only for stage 1, stage 2 will go in other way
```

## tech mapping

```
step 1  time logic sys for thing like dff
step 2  combine logic sys for gate wire
```
## netlist output & process log

```
for stat file(which count the num of different unit only)
we can use 'tee' to redirect the stdout
```

# verilog RTL 综合语义

AI waht is syn??

| **语法/代码示例**             | **仿真语义（Simulation）** | **综合语义（Synthesizable）**                | **能否被综合成电路？**                    |     |
| ----------------------- | -------------------- | -------------------------------------- | -------------------------------- | --- |
| `#10 a = b;`            | 延迟 10 个时间单位后赋值       | **没有物理意义**（现实电路中没有“无中生有延时 10ns”的绝对元器件） | ❌ **不能**（仅用于测试）                  |     |
| `initial begin ... end` | 仿真开始时执行一次            | **无法对应电路**（现实芯片没有“只在宇宙大爆炸时执行一次”的逻辑）    | ❌ **不能**（FPGA可有限支持初始赋值，但严谨设计不推荐） |     |
| `$display("Hello");`    | 在控制台打印字符串            | 芯片里没有控制台                               | ❌ **不能**                         |     |
| `always @(posedge clk)` | 在时钟上升沿触发仿真事件         | 对应一个**带时钟触发器（D Flip-Flop）**的物理寄存器      | ✅ **可以**                         |     |
| `assign a = b & c;`     | 计算 `b AND c` 并赋给 `a` | 对应一个**与门（AND Gate）**                   | ✅ **可以**                         |     |

```
verilog -> context for sim   OR  context for build in phy
	
	in sim, verilog or(the sim context) can do many thing out of the pyh curcuit
```

## the 5th section of V RTL standard

```
	what is the diff between = & <= in "syn" context
	
	or in other perspect, so call blk & nonblk is use designed for sim cons, where races condition may occure.
	math handling copes with the real phy world
```

### combine logic

```
	alws event list, is the senstive list
```


### edge senstive 

```
	normal reg, with As or S
```

### level senstive

```
	this is what i dont konw before....

	always @(var)
	when the var changes, alws trigers
```
### 3 state
### x & z

### rom 
```
	1 d rom with swich-case init 
	the data in rom is hardcored in a case blk, when the add comes, the case run and provide the data.
	
	2 d rom with initial block to init the reg VAR.
(* synthesis, rom_block = "ROM_CELL XYZ01" *) reg [3:0] rom[0:7];
	this code declare 8 reg with bitwidth = 4
	
	initial begin
		reg[0] = xxx;
		reg[1] = xxx;   sth like this 
	end 
	
	
	3 use data in file to init the 2 d rom
	
```

### ram

# DIFFERENCE between sim & syn

## annex B with example

```
	pre-syn & post-syn
	
	the pre stage is verilog raw code, can sim.
	the post is a netlist output, which contains real phy 
	info, which also sim, this more close to a HARDCORE 
	one
	
	when race condition happen in V raw code. 
	1: the sim in pre can cause error
	2: base on a bad alws blk, the syn result also has
	error, which makes post_syn sim also wrong
```

so do we need to  prevent the diff betwn pre & pos sim result?

### B1
```
	the undefined behaviour in sim context
```

### B2

```
the opt inst syn tool takes may change the curcuit.
```
#### B2.1 full case opt

```
	the case dont reach any possible branch, and the syn will treat other case never happen(when tell the syn tool to opt sth)
```
#### B2.2  parallel case

the e.g is a one hot dec with Z signal
```
casez (en) 
2'b1?: en_mem=1'b1;
2'b?1: en_cpu=1'b1;
default: en_io =1'b1;
```
if  en = 11

in pre sim stage, the v code run like C, which check the case, and excu the first match, and ignore the rest

but in real curcuit, the bit match go in parallel. 
### B3 using ifdef
```
	this section remind us to set thr macro in same way in pre and post
```
### B4 incompete sensitive list (in comb logic)

```
	there are some case usr dont usr @(*) to detect all the var, when a b both sever as RHS like:
	x = a | b;
	
	but with @(a) only, when b changes, a remain, there will no triger.
```


note: code like this, without @ blking, which hand the alws on to wait the signal changing, in pre-syn sim, the sim time line will stuck in 0, never, march on( the tick will go endless cc in this always blk)

```
always
    y = a & b;
```

### B5 FF with As reset & As set(init set)

2 As triger is quite rare, and there may some way using the physis unit cell provided by foundry. not to write verilog RTL code.

![[3-逻辑综合(Logic Synthesis) - 从RTL代码到网表_as_reset_set.png]]

```
in phy, the bit if check is parallel
if 2 neg edge come at the same time, the ff trigered. but if in a short while, rest_n back to 1, and the real world is parallel, so the q will be 1 immly, but in presyn sim, it will go to branch 1 and exit.

(but 2 As signal come at the same time, is more weird. how to deal.)
```
### B7 func with latch
```
	in syn, func is treated as comb logic, and use some opt on comb
```

![[3-逻辑综合(Logic Synthesis) - 从RTL代码到网表_func.png]]
```
	in 2nd code, in syn, this is a incompete, if else branch, and some opt may happend in syn
	
	AI: syn tool may make up a else branch with 'x'
```



---

casez and casex,  mean the input may include z or x signal.
the use of z, in sim code, just wants to say, we only care some bits of the all. in syn, we can also impl a curcuit to care only some signal.

### B8 casex

![[3-逻辑综合(Logic Synthesis) - 从RTL代码到网表_casex.png]]
in verilog sim context, casex:
```
	the x z ? in en and all the var for match below, are treat as dont care.
	that is if en == xx;
	x = 1 ?  yes! we dont care
	x = ? ?  yes! dont care.
	
	so in pre_syn sim case go to the first branch
```

### casez
```

casez is more safe

```
### making x assignment
![[3-逻辑综合(Logic Synthesis) - 从RTL代码到网表_var_init.png]]


### assignment in var declaration
```
	var set should avoid using assignment, since the phy cant do this.
```
### time delays

```
	time delay will be ign in syn, or we need to use special delay phy modual in pre code matching the foundry
```