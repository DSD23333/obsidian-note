# content of PDK
```
	STD_cell: is the gate level unit(AND OR MUX...) cell
	
	the char 'H7' means the height of the phy building is 7
	
	.lef is the phy info
	
	.lib is used to syn
	.v is all gate unit module in verilog (used for netlist stage sim)
	
```

# 工艺视角的芯片结构
```
	the BEOL: back end of line
	the FEOL: front end of line
```

```
	met layer:
	
	RDL redistribution layer: to gather line and direct to
	a bigger place, to set the io out.
	
	RV is a redundant via, when normal via goes wrong, it
	comes.
	
	
```

```
	min width & min pitch in met layer
```

|金属层|线宽|走线间距|走线特性|作用|
|---|---|---|---|---|
|低层|小|小|电阻大, 传输距离短, 布线密度高|连接不同的晶体管, 从而构成门电路和标准单元|
|中层|中|中|电阻中, 传输距离中等, 布线密度中|连接不同的标准单元, 实现芯片的主要逻辑|
|高层|大|大|电阻小, 传输距离长, 布线密度低|电源|
# 标准单元的属性
```
	单元的命名 显示属性
	功能+驱动能力+H+轨道数+阈值电压
```

## LIB文件 - 功能, 时序和功耗

LIB文件主要用于综合, 时序分析和功耗分析. 

 yosys在进行工艺映射时会读入LIB文件, 并根据标准单元`function`字段, 决定将哪些子电路映射为何种标准单元, 从而保证网表所描述的电路逻辑与输入RTL代码等价; 

iSTA工具会根据标准单元的`timing`字段, 计算出各种情况下的每个标准单元的逻辑延迟, 最后报告网表的若干条最长路径.

### ics55 的两个lib分类
```
	LVT 和 RVT
	
	low votage threshold:
	晶体管的invert阈值电压低, 同驱动下反转快, 但是漏电(功耗) 大
	
	regular one is the balance one
```


## verilog 文件 行为模型
```
	用于net级的仿真
```

## lef file
```
	gate level demos
```
## CDL file

```
	this demos how a std unit be construct by Nmos & Pmos
```

```
* Library Name: ICSN55H7LVT
* Cell Name:    OAI22X1H7L
* View Name:    schematic
.SUBCKT OAI22X1H7L A0 A1 B0 B1 VDD VSS Y
*.PININFO A0:I A1:I B0:I B1:I Y:O VDD:B VSS:B
MNM4 net8 A1 VSS VSS nm1p2_lvt_lp W=210n L=60n m=1
MNM3 net8 A0 VSS VSS nm1p2_lvt_lp W=210n L=60n m=1
MMN5 Y B0 net8 VSS nm1p2_lvt_lp W=210n L=60n m=1
MNM5 Y B1 net8 VSS nm1p2_lvt_lp W=210n L=60n m=1
MMP5 Y A1 net046 VDD pm1p2_lvt_lp W=270n L=60n m=1
MPM3 net046 A0 VDD VDD pm1p2_lvt_lp W=270n L=60n m=1
MPM5 Y B1 net049 VDD pm1p2_lvt_lp W=270n L=60n m=1
MPM4 net049 B0 VDD VDD pm1p2_lvt_lp W=270n L=60n m=1
.ENDS
```

the MNM or sth is just the instance name, want to konw what mos it is? see the tech craft type after. like: nm1p2_lvt_lp, is a nMOS
# 标准单元的分类

## logic gate(normal & complex)
```
	a complex gate e.g: OAI22X1H7L:
	
	there are 2 group of signal:
	a1 a2 b1 b2
	OAI is : OR AND INVRT:
	!((A0 | A1) & (B0 | B1))
	
	what if AOI221?
	!((a1 & a2) | (b1 & b2) | c1)
```

### X1 is drive strength
```
	sth like: capbility of containing current and pass
	the current to the fanout area.
	
	more pwr means more power consume, large S, but
	make fanout work with more pwr src
```
考虑到不同驱动能力在性能, 面积, 功耗等指标上的权衡, 

通常在影响频率的关键路径上使用驱动能力较高的标准单元, 从而降低关键路径的延迟, 提升芯片的频率;

在不影响频率的非关键路径上使用驱动能力较低的标准单元, 从而在不降低芯片频率的情况下, 降低芯片整体的面积和功耗
#### how to increase X pwr?
```
	to the same transistor, we can only incr the channel
	width to incr the X,
	
	the width of channel, is the width of wire where the I
	go through the mos
```

## 时序单元
```
	DFF or latch with or without set/reset
```
## IO 单元
```
	GPIO: the data path
	IO for VSS/VDD which drives the mos
	pwr IO for GPIO
	
```
## 驱动单元
```
	正向驱动 buffer
	反向驱动(逻辑上是 非门) inverter
```

## 物理单元
```
	上下拉单元 TIEHI TIELO
	提供逻辑 0 1 的信号源
	
	填充单元 填空白 filler
	
	去耦单元fillcap
	
	天线效应修复单元, ANT
```

## 宏单元
```

	SRAM is the cache. which take big place, and use marco to call.
	isc55 didnt share its SRAM structure
	
	DDR PHY: bridge of DDR and mem controllor
	
```

## complex func unit
```
	全定制电路 实现更好的PPA
	
```

## 时钟专用单元
```
	 原始的时钟信号尚不能作为触发器的clk输入
	 需要 时钟缓冲器 时钟门控等等之类
	 
```

## 测试调试单元
```
	在制造之后 给出接口来进测试
	比如 扫描链单元
	在 dff的基础上添加额外的 en口和数据注入口, 实现测试时控制
	测试时 使用测试数据
```

# PVT 角
```
	process voltage temperature
```

```
	会有基于不同的PVT参数的标准单元lib文件
```


### P
```
     pMOS
      ^
      |     sf            ff
 fast +    o-------------o
      |    |             |
      |    |       tt    |
      |    |      o      |
      |    |             |
      |    |ss           |fs
 slow +    o-------------o
      |
      +----+-------------+---> nMOS
          slow          fast
```

mos 的工艺角
我们大多总是要要求 P & N的速度接近 也就是需要 ff tt ss.
这样 两者组成的CMOS 正负反转的速度一致.

#### p角的测量

```
	测试是伴随在晶圆的整个处理流程里的
```

### V
电源在路线上会发生压降, 不同位置的单元被驱动的效果不同.
### T
```
	高温会导致 晶体管 变慢
	
	高温来自:
	1 环境温度
	2 芯片自产热
```

### 基于PVT的lib文件的命名

`ss_1p08_125`表示工艺角为`ss`, 电压为`1.08V`, 温度为`125`摄氏度; `ff_1p32_m40`表示工艺角为`ff`, 电压为`1.32V`, 温度为`-40`摄氏度.


p是小数点
m是min 负号之意

# 阈值电压

```
	也就是 晶体管的大分类了
	LVT RVT HVT (UVT)
```

```
	 低功耗: L
	 高性能: H
	 
	 混合:  不同的决定路径 采用不同的类型构建
	 第一代"香山"处理器芯片中不同电压阈值的标准单元的比例为:
	 ULVT 1.04%, LVT 19.32%, SVT 25.19%, HVT 53.67%.

```
# 轨道数

 后端设计中的                    "宽度", "高度"和"厚度",
 分别对应三维几何空间中的"长度", "宽度"和"高度".
						x          y            z
 
轨道数 衡量 y

```
	met层需要规定走线 最小间距 pitch(平面)
	则 进一步要求标准单元的y是pitch的整数倍
	(通常是met1 的 y_pitch)
```

```
	标准单元的轨道通常都是一样的
	经过查阅: met x_pitch = y_pitch = 0.2
	
	unit cell y_width = 1.4 = 0.2 * 7
```

```
	但是轨道不同的 单元不能进行混合部署
```