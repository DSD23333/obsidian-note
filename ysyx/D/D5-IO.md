# PA2.3
# IO in NPC
# game in NPC

## bug in rv32e npc
```
the mario game assert somewhere
```
### test on rv32e-npc & minirv-npc
```
i set another rom for pc

kernel cpu-test: riscv32e pass
kernel cpu-test: minirv pass

M-extension close in Makefile:
riscv-test: riscv32e pass
riscv-test: minirv add and or sll slt sltu sra srl sub xor fail

mario:
both minirv and rv32e fail
```

### ???
```
rv32e and minirv both pass in cpu-test and riscv-test??
what happend to those failure test before??
```

### try
```
AS is set to -O0 in mk by default
CC i try to set -O0 to compile cpu-test .c code, what pass before are pass again
```

```
is that vga fail in npc ??
i set nemu no vga but it seems that mario will try to call vga?

why i comment HAS_GUI in mario, and it still call vga-ctr addr??
emm that is problem in AM init device code
```

## solution
```
把game里size_opt关了就行.
```