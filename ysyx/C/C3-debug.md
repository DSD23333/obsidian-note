# fault error failure
```
关键在于fault不是可以立刻观测到的
造成结果还是多因素
这个接口在一段时间后, 在其他的某个地方, 用某种情况下的输入来执行这个给接口

客户程序本身的复杂 环境(OS) 硬件实现
```

# need -> design RTFM
```
imagin we are implement klib func or a rv inst, we need to konw what is the right behavior
```
# assert
```
since error can spread, so we can add assert to make error imm turn in to visible failure

1 array range
2 before ptr def, p!= NULL
3 a switch has no default case, like inst decode, we need to guarantee every inst has its case. so we can assert once we enter a unknow inst. i want to add this to HDL.
```
## assert in NEMU
```
1 check mem out of bound in paddr.c every mem access
2 check reg idx 0-32
```

# sanitizer
# test-bench
# lint tool
```
gcc clang verilator
```
# top to end
```
sdb trace si wp for guest program
gdb for host NEMU NPC

error in guest program caused by NEMU, using sdb find the inst error, and using gdb to find implementing error in NEMU

cache trace
bus trace
....

```


# performance bug
## software
```
software perf
there are some tool to find where is the performance gap in program
```
## hardware
```
set counter to count in some module, and get the time of operation
```

# 总结
```
假若在一定的时间之内没有比较有效率地处理bug, 那么就该停下来反思了, 这必然是自己的问题
一切的进步来自于不满与之后采取的行动.
```


