# 条件断点
```
b xxx if xxx
```

# 执行流指令
```
si ( step inst) 是指令
ni ( next inst) 遇到函数直接从这个函数ret回来 不进入

s 是c语句
n 是c语句, 但是把整个函数执行  不进入


```

# 回退
```
默认是不开启的
需要的时候输入record开启
然后rs rn等等
```

# 打印数据
```
p/x var 加上 '/x'即可输出16进制
```