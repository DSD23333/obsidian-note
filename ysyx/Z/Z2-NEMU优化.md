# AM的设备初始化
```
软链接nemu的config head来用宏
```

# AM 的bare-LD 操作 对mario的影响
```
裸链接 而不是上级的gcc驱动ld来进行链接会导致libgcc库的问题

编译流程:
gcc
ld

gcc假若是-O2那么在c -> o的阶段里 直接把libgcc里的相关函数直接内联了, ld阶段根本就没有那些需要链接的符号.
```

# make 优化
``
# GDB优化

似乎同时加载内核的elf和用户的elf到gdb是可行的