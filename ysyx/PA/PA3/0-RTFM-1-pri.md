# C1
等级编码
00 U
01 S
10 保留
11 M
```
U for guest
S for OS
M for ??? boot??
```
![[0-RTFM-1-pri-apply.png]]
```
纵向trap 横向trap

debug mode似乎是硬件层级的debug
```

# C2
系统opcode 用于所有特权指令
指令1 CSR的读写
指令2 其他
读写要求原子操作 zicsr拓展

标准的CSRread没有副作用
但是写可能存在副作用

表示一个CSR需要12bit的空间, 而这个空间里的内容, 即可被简单地认为是idx, 更重要的是, 同时标记着 访问权限
11-10 里00 01 10 是 read/write 11 是readonly
9-8 里是访问的最低等级

```
对于访问异常 会有不同情况的报错
```

也不是M就是最高权限, 一些debug用的寄存器只能debug mode使用

CSR这个概念也不是完全"特权"的, 比如计时器, 浮点用, 等功能也算是"CSR"
```
表4到表8列出了当前已分配CSR地址的CSR。定时器、计数器和浮点CSR是标准的非特权CSR。其他寄存器由特权代码使用，后续章节会有说明。注意，并不是所有实现都需要所有寄存器。

下表里 非特权也是有CSR的 比如时钟 浮点操作
```
![[Pasted image 20261011222550.png]]
实际上这个表不全 没有低4位
比如第5个应该是: 11 00 10xx xxxx
那么最后xx xxxx就是这个类型的CSR的idx范围了.

![[Pasted image 20261011222932.png]]
这些即使已经确定的非特权csr了 里面就是浮点等等  区别在于读取only还是怎样

CSR的的读写描述
WPRI
```
该字段 完全保留
写csr的时候, 此类位置要保护, 不进行更新, 读的时候, ignore这些段内容
```

WLRL
```
很奇怪的字段, ISA没有编码,功能(?)
不能写入非法值, 也不能保证读出来是合法的, (除非上一次对该字段的操作是的的确确写入了合法的值?)

对该字段写入"不支持" 的值进行报警 是可选的.
```
WARL
```
随意写
读取出来的一定是合法的
假若最后写入的是非法的, 那么读取的值(合法)要 与hart的状态和那个非法值有关联(?)

WARL的一个例子可以是zero寄存器, 写入任何的值, 总是返回合法值 也就是0
```

CSR 之间的modulation
```
A CSR 可以控制B CSR一些位置的
```

访问大于XLEN的CSR
# C3
```
机器的初始状态是M 模式

M 模式可以访问所有低于M的CSR

```

misa
```
WARL
这是一个报该机器的ISA信息的
如果有实现这个misa, 那么这个csr必须是可读的
假若没实现要ret 0
没了这个isa, 其实也存在其他非标准的方式来知道ISA

MXL 的两位表明了MXLEN
misa本身就是MXLEN的长度

低级模式XLEM可以小于MXLEN, 但是机器上限就是MXLEN

软件可以设置extension的开启关闭, 比如开启E
假若x依赖于y, 关闭y的话 x也关闭
```

各种id 信息csr...
```

```


mstatus & mstatush
```
hart的运行状态
在S模式里sstatus是mstatus的 受限版, 只能获取部分信息

在rv32下, mstatus存在另一个拓展 mstatush 用来额外存储信息
```

```
mie sie
在m s 模式下各自的中断en 具体详情见专门的MIE寄存器和SIE寄存器 这里在mstatus里只是开启.
```

```
xpp
是warl字段, 只保留<=x的模式, 假若x没有实现 那么xpp读为0
```