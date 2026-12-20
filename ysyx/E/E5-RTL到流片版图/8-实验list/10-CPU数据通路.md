# 寄存器堆
| Register | Name   | Use                    | Saver  |      |
| -------- | ------ | ---------------------- | ------ | ---- |
| x0       | zero   | Constant 0             | –      |      |
| x1       | ra     | Return Address         | Caller |      |
| x2       | sp     | Stack Pointer          | Callee |      |
| x3       | gp     | Global Pointer         | –      |      |
| x4       | tp     | Thread Pointer         | –      |      |
| x5~x7    | t0~t2  | Temp                   | Caller |      |
| x8       | s0/fp  | Saved/Frame pointer    | Callee |      |
| x9       | s1     | Saved                  | Callee |      |
| x10~x11  | a0~a1  | Arguments/Return Value | Caller |      |
| x12~x17  | a2~a7  | Arguments              | Caller |      |
| x18~x27  | s2~s11 | Saved                  | Callee |      |
| x28~x31  | t3~t6  | Temp                   | Caller | <br> |
```
	caller:
		the func caller
	callee:
		the func self
```

注意 寄存器组 有 一个 多端口 并行工作的功能
C 与汇编 混合编程
![[10-CPU数据通路reg_file.png]]
```
	Ra Rb is rs1 & rs2 
	Rw    is rd
	busW is data to write
	RegWr is write_en
	busA busB is content of rs1 rs2
	
	the reading function of reg file can be a comb logic
	note : x0 is ZERO
```

# ALU
```
	in the same way: 
		all the operation is done at the same time, 
		and use a mux to sel the target.
```

# ROM & RAM
