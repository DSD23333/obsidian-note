# intro
```
NPC是RV32E的, 但是RV32IM的NEMU完全可跑"编译到"32E的程序. 所以NEMU可做REF
```
# NPC的基础设施
```
SDB
TRACE
DIFFTEST
```

# SDB
```
si
info r
x N
expr
watchpoint
```

# npc-difftest
```
nemu SHARE=1 --> we need to ensure the trace of nemu dont work any more. and just exec the isa-cpu.

can i make nemu as npc's ref, and at the same time, spike as nemu's ref?
```

# add g++ to ccache
```
i want to speed up cpp compilation.
```

# AM for RV32-NPC
```

```

# unsigned add & signed add
```
nothing diff in inst.
也就是说 同样的一个加法器, 可以正确进行无符号的原码加法, 与有符号的补码加法.

问:
机器需要知道数据是什么码制的吗? 难道机器不是接收两方数据(bit), 然后加起来就可以了吗?

所谓的符号问题只发生在:
右移位补0
比较大小
按照指定的类型取数据, 之后是要0扩展还是符号拓展.

有没有一种可能: 程序数据的本源都是来自imm 和 指令里的拓展操作. 而这都来自于编译器.
```
# ALU syn res
# dry test bench
```
why this program need to read audio device in nemu???
uhh it is just the old bug in AM nemu/audio.c a init func
```
# libgcc
```
ld error?

在AM侧, libgcc的.o编译正常, 查看mk, 正常包含src文件与head, 查看o文件, 正确生成, 使用I指令的M拓展函数

riscv官方集的M指令.S失败的原因:

想要使用soft libgcc来处理M inst, 的关键在于: 在汇编代码上明确写call, 但是proj里的div.S之类的汇编里直接写的是M的inst 不是一个函数call,
	所以处理.S直接报错

解决办法是
1 写含call的S
2 或者写C, 然后指定架构, 让编译器生成对应的soft call指令 而不是直接的M inst, 这样后续的AS阶段可链接

```

# libgcc -> M -> difftest
```
when difftest, the REF which is NEMU will load the same img as NPC, and if successfully linked to libgcc, NEMU can also handle these inst, we dont use M inst in img
```

# RTL-npc
```
reset stage: do comb logic work do clk depend task like writing work.

modify sub modual, out pin to wire type, modify pin name and inside wire name, inside reg name
```

# make a better ysyx proj

## NEMU sanitizer report regex lib leak
```
调用了reg库里的free函数san工具还是报错
```
