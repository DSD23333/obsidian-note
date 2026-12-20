# question

类:

verilatorcontext
似乎是全局 环境 掌握着sim时间控制等等
为什么 这个context 还能给它传main层级的参数(而且还是"必须"的??)

关于 v 模块代码里的 $环境变量的定义 以及传递性

似乎存在一些辅助宏 比如VL_NOT_FINAL 但是我查看他的定义是 空..

环境之于模块是shared 的, 但也可不 shared

环境还能传 debug 级别
main的参数能传给环境, 也就是说, 可对相关"环境变量"进行修改
debug 咋debug
模块线程 也可经由环境设置
随机reset 是什么

sim 里 对 top的输入的初始化? 
    input [69:0] in_wide -------------- v
    top->in_wide[0] = 0x11111111;-- cpp
    top->in_wide[1] = 0x22222222;-- cpp
    top->in_wide[2] = 0x3;------------cpp
这是啥情况

什么是hierarchy? 

what diff between exe &  build argv for vlt??
build will build all the lib
and if exe , the build will make a excu file with sim.main.cpp

## 关于时钟时间
控制 周期的是什么
停止仿真的finish 又是在那里控制?



## make 

既然安装的时候 库都在 系统的PATH 里, 所以 make里的V变量都能找到?
but who def this WORD as V's var??? and where

with bear json, the ROOT is in usr/share, dir , but why bash in normal use the vlt in usr/bin?
wait! 
the share dir is for h or c ,file in dev
but the compilation uses usr/bin program

	ifeq ($(VERILATOR_ROOT),)
	  VERILATOR = verilator
	else
	  export VERILATOR_ROOT
	  VERILATOR = $(VERILATOR_ROOT)/bin/verilator
	endif

if $(xxx) is empty, it assume the vlt is set in usr/bin, and when bash run vlt it would go usr/bin for program 
so it set the "make var" VERILATOR to verilator, which the bash recognises.

if we set the sys var __before make excu__, it would go the place we claim, which is for vlt dev.


why we pass exe argv to verilator, it only do jobs on v file, and the build process do the sim and vlt.lib compilation and ld

# think & find


实例化 top 的时候 传入了context, 应该是给构造函数用的.

the concept "sys var" or "sys path" is for __shell__ not linux kernal

when the verilation is over it is time to "build" but 
we can do  sth diff with the makefile_obj to build with the cpp we have 

## wave dump triger
if we set dumpvar & dumpfile in v file in init SYSVAR block
the vlt will automatically do wave dump when eval()

# argv to vlt

## -- cc -- build

```
cc is for cpp file on v code 
build is further build this v cpp file into .o 
mian will gen a main file for u 
exe will link v.o & mian.cpp into exe
```



## Wall
if the input is not use, it cast. Wall is so strick and top vlt

	# compile error
## reg
if the var in alws blk is not reg, compile error