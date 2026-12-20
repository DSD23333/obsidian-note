前言：HDL --> 物理网表 --> 版图

# 搭建 verilator仿真环境

npc 的文件夹是 new process core 。处理器的设计区域

使用 init 将npc 配置环境变量 记得source 进行刷新

## 使用 git 安装 verilator

底层的项目安装的话，一般需要一个项目 文件夹，有更新即直接pull 拉取
然后用make编译就行，各种环境变量也是会通过make设置好

## 尝试example

	首先需要 v 文件来写模块 其次 需要 main文件导入这些模块 然后写启动
	函数
### 处理vim 找不到 verilator 头文件的问题：

	对于示例main文件里 的Vour.h 文件 我猜测是根据 v模块文件 verilator自己 生成的。
	nb 使用bear也能对vlt进行编译捕获 
	实际上 底层还是make指令
	指令里 有--build指令，就是call make 当然我们也可 自己写make 自定义 编译，既然以及有了基于 v 的cpp lib 

# 开关

	vlt 的编译是根据模块名 还是文件名??
	答: 要求 文件名与模块名一致.
我尝试 把循环的条件设置为1 ,鉴于内部存在assert中断,还有,这是一个组合逻辑电路

# 波形查看

	需要GTKwave 工具
## 查手册
	fst波形文件,切勿长时间输出波形.文件过大...
	去发布的项目里 查看含有trace 的示例 

	首先 编译选项需要开启,设置启用追踪,其次, 对应的mian入口处 需要些明 波形相关的类 函数等等之类.

疑问: 父对子模块的引用 如何确保编译不会冲突...

编译失败
![[Pasted image 20260726144750.png]]
	
主要是 将示例make 复制了过来 示例里总是有一个input vc 文件不知是做什么的
在inputfile 变量 的设置里存在 -f选项 一个是对于vc文件的
这个文件内部是命令行指令等等之类...由于我们占时没有vc文件...所以-f 选项应该去除

lz4.h not found (when use fst??) what if i use vcd originally??
yes it is caused by fst format 


i try to use vcd to pass compile, but build error , the vlt stage is done..but bug with Vtop.h or sth like that, cause sim_main.cpp not found.

	no that is because the CSRC i write in make is wrong, 
	we need "CPP_SRC"

but there  is no vcd file out..

	debug: sth like FILE ptr, its file name is wrong, since
	we make logs as target place, but we do not use
	"logs/xxx.vcd", but others.

## 处理fst 格式缺失h文件
	自己编译

# NV board

什么是约束文件?nxdc

约束文件的py处理存在问题: 首行必须是模块, 不能是 空白...

## how to reset n circle

```
void single_cycle() {
  top->clk = 0; top->eval();
  top->clk = 1; top->eval();
}

void reset(int n) {
  top->rst = 1;
  while (n -- > 0) single_cycle();
  top->rst = 0;
}
```
since there is just a simple clk sys, so we can do reset last for n clk like func reset(int n)

## led flow

i want to introduce a btn reset

其实时间是次要的, 状态才是重要的
所谓的实际持续时间只不过是基于 状态的附加属性, 在只考虑逻辑上, 持续时间不重要

### clk in nvb & clk set in cpp wrapper
```
manually set top 1 & 0 ... so on and so on

in v code, it coundnt see how the clk set, but what bit is set.
```

### bug

the win is dark, nothing
```
fix: i intro the sleep func to see the flow better, but i cause problem in nvb update
```

```
so how to intro the delay time correctly  :)
```

in nvb, it use a tmp var to ++ in v code , when it is 500000
it somehow lasts for sometime

# 静态代码检查
