# so what is AM really?
```
simply, AM is the out side of a program
it can provide Vmem IO etc.
```

- TRM(Turing Machine) - 图灵机, 最简单的运行时环境, 为程序提供基本的计算能力
- IOE(I/O Extension) - 输入输出扩展, 为程序提供输出输入的能力
- CTE(Context Extension) - 上下文扩展, 为程序提供上下文管理的能力
- VME(Virtual Memory Extension) - 虚存扩展, 为程序提供虚存管理的能力
- MPE(Multi-Processor Extension) - 多处理器扩展, 为程序提供多处理器通信的能力

# STFSC
## confusion
why klib "k"lib, what does k mean??

## inline asm
```
we can do something like func arg passing in asm
```
## yy API wiki
```
aera [A,B)
```

## 编译 & 链接
链接也要特别设置





## tough
how to gen right compile_json. 
does the mk in AM can be called only in other proj

how to close clangd?
#### mk again
klib also include MK in parent level mk in AM proj 

```
if we just pass clean phony task
mk will do not check work 
it just skip, cuz u dont want to build any thing
```

```
clean & cleanall
cleanall will -c sub_makefile, do the clean task def in
the sub mk
```

```
AM mk is call in kernal test mk
```

```
in am there is also a mk which include its parent mk
```

```
when we run mk in test dir, it call dummy mk first and
then echo am-archive mk
```

```
how dependence works in mk
```

![[2程序,运行时环境与AM_how_am_build.png]]
this build am but how build tool chain def when we build this on a real 86 machine??

```
how sub make in template knows the var in parent level?? 
sub mk process (if include its parent mk) it can get the var dynamic def in parent mk
```

```
why AM also use ISA depent compile tool ???
```

# solution to bear
```
	since we know how am build in very parent level mk
	(see the lib template)
	we can:
	cd $(AM_HOME)/am
	bear -- make ARCH=riscv32-nemu archive
	done!!
	
	note: in some recursive level make bear cant work 
	well 
	but we can do this manually since we know parent level
	mk works and how parent VAR passing to the sub one
	(the ARCH here we need to pass by hand)
```

# tough 2
there are 2 image task
this do app:
in parent mk we just write:
```
image: image-dep
```

in child mk we finish the task content body

```
image: image-dep
	@$(OBJDUMP) -d $(IMAGE).elf > $(IMAGE).txt
	$(info $(RED)+ OBJCOPY -> $(IMAGE_REL).bin$(RESET))
	@$(OBJCOPY) -S --set-section-flags .bss=alloc,contents -O binary $(IMAGE).elf $(IMAGE).bin
```

# batch mode running nemu
## how batch work
```
	this is the question on nemu make
```
## how to triger this opt

```
in nemu.mk in AM dir

NEMUFLAGS += -l $(shell dirname $(IMAGE).elf)/nemu-log.txt
NEMUFLAGS += -b

we can add -b in NEMUFALGS var 
this will be passed to nemu later, and checked in sdb

in kernel test CMD we can pass
ALL+=dummy ALL+=add-longlong
to add more test by hand
```

# riscv-tests-am
## new inst
```
lb
ori
...
```
## senitizer error in div??
there is float error
```
fix i write a wring if statement
```
## how this test proj work, do i need other type of test?
# riscv-arch-test-am
## error
```
fence (still not impelementing)
rem-01 (if statement error fixed)
```

# implementing common lib func
```
klib means kernel lib
```

## how host program call lib func??
or they just inline??
## support string.c
```
strcmp
strcat
strcpy
memcpy
memset
```

## strcmp
when pass NULL ptr it will seg error
## strcat
## strcpy
remember to cp the \0 in the end
## memcpy
what if in & out have share mem aera??
in man 2 mem must not overlap
so we need to do check first ??
## debug
fail to pass string.c
```
first check func pass
second check pass
3 4 5 passj

6 check error!!!
```
# hello-str
sprintf() 
now we just implement %d and %s
stdarg.h
## sprintf
if failure return -1 
what is failure?
### debug in %d
```
i change the order of test

	sprintf(buf, "%d + %d = %d\n", 1, 1, 2);
	check(strcmp(buf, "1 + 1 = 2\n") == 0);

	sprintf(buf, "%d + %d = %d\n", 2, 10, 12);
	check(strcmp(buf, "2 + 10 = 12\n") == 0);


	sprintf(buf, "%s", "Hello world!\n");
	check(strcmp(buf, "Hello world!\n") == 0);
```

```
now first test is successful, but second is not.

i think that is the fault of my method of print a str form num

i do "reverse" but the num 10. its reverse is 01, which is actually '1' only.

so i need to change my method
```


```
i add a sentinel to protect the 0

i debug the while loop
we coundnt use (num % 10) as the statement but num / 10

there is also a bug in '0' + tmp % 10, we need '1' + ...
```

### bug in %s
```
i add a simple test, which only write 1 char 
this also fails

bad code:

for(int i = 0; i < len; i++){
  *(out+idx_out) = str[len]; // note: this didnt write \0
  count ++;
  idx_out ++;
}

we need str[i] not str[len]
```

## how stdarg.h works??

# video course
```
抽象:
	putch API 的实现与向上提供

					!!模块化!!
当历史不断发展, PC不断集成各种功能
	TRM IOE...
```

```
the simplest PC:
we just need: 
	mem ALU ALUctr PC inst_translator_executor CLK
	
	this is NEMU?
```

```
the simplest run time environment:
we need:
	a inst_executor
	entrance(main)
	halt
	heap
	basic output(putch)
	
	this is TRM
```

```
input & output
	this is also abstract
```

```
CTE context
```


![[2程序,运行时环境与AM-flow.png]]

## AM RTFSC
```
in ld script, we set the elf start form _pmem_start,which is def in nemu.h (0x8000000)

and _start section will jump to _trm_init
which is a func in trm.c

void _trm_init() {
  int ret = main(mainargs);
  halt(ret);
}

note: the elf img will run in nemu
and halt is ISA dep, which will triger NEMU system
halt will pass main's ret value to trap func
which will call ebreak.
```
### klib
```
klib 是机器无关的
```
## so what is AM NEMU.
```
NEMU can be a bare machine in C code.
```
