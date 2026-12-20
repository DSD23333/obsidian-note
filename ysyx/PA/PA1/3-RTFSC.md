# intro
```
	pc in nemu is guest
	the program in nemu-pc is guest-program
```
# 框架代码初探

the am-kenels is the program dev base on am.( a fine program)

```
	NEMU is set up by 4 part:
	monitor CPU mem device
```

monitor is for the ab machine, it help debug the "machine" itself

```
	在nemu/src/isa之外的部分是 与isa无关的外层框架,
	框架不动 接收不同类型的isa的api即可(include/isa.h)
	接口不动 具体实现我不管你
	
	所谓的isa相关就是 指令 reg
```

[这个页面](https://ysyx.oscc.cc/docs/ics-pa/nemu-isa-api.html)对上述API进行了整理

# 配置系统 & 项目构建

位于 tool 里的kconf系统

1 mconf will read /nemu/Kconf and gen a TUI for usr,
	after usr sel, the choice will store in /nemu/.config
2 conf  will read both Kconf & .config to gen sth in include

```
	1 the C head for c macro
	nemu/include/generated/autoconf.h
	
	2 mk macro for Makefile to include
	nemu/include/config/auto.conf
```

# make 系统
存在
filelist.mk to decide which file or dir will compile

the post-fix "-y" is the final flag.
with fix"-$(xxx)"  if the XXX is set to 'n' or none, this file will
not compile.
if wanted the xxx will set to 'y' somewhere


the building method is def in script/build.mk




# prepare a guest program

```
	our nemu is sth can run the program, monitor is the one
	helps load the program in.
	monitor will go init_monitor()
```

```
	in Kconfig we gen some macro for c code, to decide sth
	in our c src code, (like: if not def this macro, the
	follow code will not comp)
	
	there are even some up-level macro to operate the
	low level macro like:
	
	IFDEF(CONFIG_DEVICE, init_device());
	MUXDEF(CONFIG_TRACE, "ON", "OFF")
	
	in macro.h
```



# RTFSC   :)

## 附录api文档
```
char *FMT_WORD;
```

`word_t`类型对应的十六进制格式化说明符, 在32位的ISA中为`"0x%08x"`, 在64位的ISA中为`"0x%016lx"`.





## ab machine

AbstractMachine is a minimal, modularized, and machine-independent 
abstraction layer of the computer hardware

## make

what does engin mean?? ( i konw isa but what is this)


## macro.h

## debug.h

macro

__FILE__ __LINE__ __func__
gen the info based on this file name func name line num
this is a build in feature


__attribute(()) 
```
is a falg for compiler. to do sth with this var or func
like align
```

#define PG_ALIGN __attribute((aligned(4096)))

4096 is 4 KB --- a page of v mem in linux







## init_monitor()

prase the args with lib func getopt_long
this func can do the thing we do many time:
	gcc -c xxx -o xxx, it can find the -x opt , and dicide what to 
	do next.

-bhl:d:p:
-: means in order, if the arg no in list, return 1
: : means: argv afther this flag needed

this func only set some var & flag


## mem

NEMU set 128 MB phy mem to  use

简化的bios模拟

x86 的物理地址从 0 开始
但是rv32是 0x8000 0000 开始 是2^32
4  GB 的2 分点

```
pmem:

CONFIG_MBASE      RESET_VECTOR
      |                 |
      v                 v
      -----------------------------------------------
      |                 |                  |
      |                 |    guest prog    |
      |                 |                  |
      -----------------------------------------------
                        ^
                        |
                       pc
```

in rv32 the rst_vec =base


# run the first program

the arg for execu(n)

## question

uint64 arg position rec a -1:
in C99:
it will go convert
![[3-RTFSC_ai.png]]
```
C99

Otherwise, if the new type is unsigned, the value is converted by repeatedly adding or
subtracting one more than the maximum value that can be represented in the new type
until the value is in the range of the new type
```

so this func recv a 0xffffffff ffffffff

循环的结束:
	1 执行n次结束
	2 遇到和指令集相关的break指令
		比如rv的ebreak指令, 这个ebreak指令会设置 reg
		来给"运行时环境" 进行检查 , 这个环境就是nemu
		(在更加一般的情况, gdb, 等似乎就是根据这个原理)

## main ending??>_<

process ====>CRT(c run time ) ===> linux kernel

# GDB for NEMU
