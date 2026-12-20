# C7 Zicsr
![[0-RTFM-0-unpri-CSR-inst.png]]

![[0-RTFM-0-unpri-sum-tab.png]]这个就是所有了
注意假若是imm, 需要0拓展



CSR RW
```
这个是原子读写
读CSR之后进行0拓展到XLEN, 保存在整数寄存器
之后把rs存到CSR
读取存在副作用??

假若rs是x0 那么会"尝试"写入
```

CSR RS
```
read and then set bit
同样是0拓展到XLEN\
rs1作为掩码
注意: 假若对应的CSR在某个为上是不可写的, 那么掩码对这个"位"无效
```

CSR RC
```
read & clean
同样的, 假若对应位置不能写那么即使mask位是1 , 也不进行clean
```

异常
```
对于RS 和RC
假若rs是x0, 那么就不会进行"写" , 那么在对readonly的CSR来说, 即使 这个指令叫set 或者clean, 但是rs是0, 那么就不会触发异常
也不会有写入的副作用

但是必然存在读副作用, 即使rd是x0
```

对应的I操作
```
将5位imm 0拓展到XLEN
```