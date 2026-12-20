# 启动 & 烧录原理
```
FPGA芯片 有存储bitstream的sram, 每次启动都会从这里加载配置, 进行重构.
支持jtag直接写 或则 从外部的flash加载到sram 之后再 重构
```

# flash
```
flash是共用的吗 存配置文件和用户文件
```