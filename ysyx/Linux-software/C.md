# macro

 ```
	 #define panic(format, ...) Assert(0, format, ## __VA_ARGS__)

## is linker right? but what if the VA_ARGS is empty??
it may left a "," in front of __VA

but in gcc, this will be treat:
if VA, then append
if not, del the "," fronthead
 ```

ANSI_COLOR "hi" ANSI_NONE

ANSI_COLOR is "xxxxx", it has " " mark 
the cc will merge the " repeated

## 分支预测 & likely

在处理器进行分支预测 并行处理的时候,
在上游的软件处理 阶段可以使用likely 关键字来指示编译
该分支 有更大的可能 为下游预测决策提供信息
就好比
```
word_t paddr_read(paddr_t addr, int len) {
  if (likely(in_pmem(addr))) return pmem_read(addr, len);
  IFDEF(CONFIG_DEVICE, return mmio_read(addr, len));
  out_of_bound(addr);
  return 0;
}
```

这里传入的地址极大概率是 合法的, 所以预测应该有所偏斜
