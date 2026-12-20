# intro
## chap 11 reading

```
	event & handling
```

```
what is cur sim time???
```

```
event & time?
i think time only exist with thing(event) change, there is not concept of "time"? before?
only task list to handle, with the list app or pop, TIME, appear.

a state machine?

yes, a time point means a list of task, if only future event remain, time piont++.

time point is tick.
and we can set 1 tick -> ?physical time length

how time set?
`timescale 1ns / 10ps

the time unit is 1ns / 10ps,

```
![[2-Verilog的仿真行为和编码风格_time_setting.png]]


```verilog
	always #5 clk = ~clk;
```

that means , in hi or lo plain stage, the tick work still going on.

``` nonblock
<= RHS can be get in the time slot, but the assign excu at the end of time slot, slot is somewhere btw tick and tick, 
which simulator handle the task list.

in the chart follow, it is plain to see the <= assign is done in the very last stage of this time slot.(but calcu is not)
```
![[2-Verilog的仿真行为和编码风格__chart.png]]

```
so how #0 work?
it just suspend the job into nonactive list, wait a while to handle..

if #num num !=0 , this task will be in future task for the future tick
```

```
begin end block code excu in order
the RHS is calcu in order, and there will gen 2 independent assignment update events for later to handle.

remember INDEPENDENT!!!
```
![[2-Verilog的仿真行为和编码风格-begin-end-blk.png]]


```
reconsider assign a = b; it takes time...

in early view, i ignore the "spread" time, consider it is a wire, yes it behave like a wire, but when b change, it gen a new task on the list, which may takes some time to handle because the active task is randomly handle, so when b change, it is unknown when this assignment takes place



```

## 6 problems

the answer can be found in chap11 above

## Verilog代码的执行
```
a parallel language
```

## 基于事件的仿真
```
就是在讲事件调度
```

# vlt 对 IEEE的实现
```
cc sim  VS  event sim 
```

### 编译技术细节
```
	对$root底层实现, 编译输出常规文件 和 slow文件, slow文件专门用来实现 整个仿真流程里的初始化, 和收尾的处理, 特征就是一帮只执行一次,
	常规文件里的实现多是cc sim里循环调用的eval函数,
	(使得循环函数打包进行编译优化, 加载的时候也能增加缓存命中...)
	
	the idx __0  __1 is for file segment, which cut a large one into tiny piece. helping compiling
	and the ALL file help combine the saperate file back
```

### reading code
```
	when eval call, this func run a while loop to handle nba & act task , until some triger??
```

#### 双循环收敛
```
	外层为 处理nba region
	内层为 处理act rergion
假若外层 收尾处理触发 act 则继续进入(inside) while cc, 
and the inside act handle cc finish triger is the: all the signal (linked with a set of math equation) is solove, which means "stable stage" , that is the point.
```

# data race & race condition
```
always @(posedge clk or negedge rstn) begin
  if (!rstn) a = 1'b0;
  else a = b; // (1)
end

always @(posedge clk or negedge rstn) begin
  if (!rstn) b = 1'b1;
  else b = a; // (2)
end
```
when pos edge, there will be 2 parallel event update on act list,
(1) and (2)
and the act zoon randomly treated

# a better V coding 

1. 时序电路建模时, 用非阻塞赋值.
2. 锁存器电路建模时, 用非阻塞赋值.
3. 用`always`块建立组合逻辑模型时, 用阻塞赋值.
4. 在同一个`always`块中建立时序和组合逻辑电路时, 用非阻塞赋值.
5. 在同一个`always`块中不要既用非阻塞赋值又用阻塞赋值.
6. 不要在一个以上的`always`块中为同一个变量赋值.
7. 用`$strobe`系统任务来显示用非阻塞赋值的变量值.
8. 在赋值时不要使用`#0`延迟.

```
	3 & 4 涉及综合语义
```

## self triger alws blk

```
module osc1 (clk);
output clk;
reg clk;

initial #10 clk = 0;

always @(clk) #10 clk = ~clk;

endmodule
```

``` AI
  │
  ├─► 步骤 A: 唤醒 always 进程（此时控制流在 #10 之后）
  │
  ├─► 步骤 B: 执行阻塞赋值 `clk = ~clk`
  │      │
  │      ├─1. 读取右值 ~clk (此时 clk 是 0，算出来是 1)
  │      └─2. 立即更新左值 clk 变为 1  ◄─── 【信号变化发生！】
  │
  ├─► 步骤 C: 赋值彻底完成，阻塞解除
  │
  └─► 步骤 D: 代码流程执行到 end，回到起点重新遇到 `@(clk)`
         │
         └─► 【关键动作 2：重新挂上监听器】 ◄─── 【太晚了！】
```

so the # will stop the whole parent process???
what if the alws has other task to handle??
	the whole alws will stop


```AI
  │
  ├─► Active Region (活跃区):
  │      │
  │      ├─ 1. 计算右值 `~clk` (等于 1)，暂存到 NBA 队列
  │      ├─ 2. 代码流程继续往下走，直接回到开头重新遇到 `@(clk)`
  │      └─ 3. 【提前重新挂上监听器！】 ◄─── (在 Active 区就把监听器挂好了)
  │
  └─► NBA Region (非阻塞赋值更新区):
         │
         └─ 4. 真正更新 `clk` 为 1 ◄─── 【信号变化发生！】
                │
                └─► 击中刚才在 Active 区挂好的监听器！重新触发循环！
```


## pipe line model
![[2-Verilog的仿真行为和编码风格_pipe_target.png]]

### bad 1
![[2-Verilog的仿真行为和编码风格_bad_1.png]]
```
in alws is just be : q3 = d
```

### bad 2 but work
```
but what if:
	q3 = q2;
	q2 = q1;
	q1 = d ;
	
this certianly work!!

remenber the alws blk go in order(the code inside), so the blk-assign in designed-order WORKS!
```

### bad 3 
![[2-Verilog的仿真行为和编码风格_bad_3.png]]

```
when clk turns 1, 3 alws blk task will add to active list to be handle, but 3 precess is randomly done in order.
```
## blk assignment
![[2-Verilog的仿真行为和编码风格_ff_in_blk_assign.png]]
```
	this is a ff in blk assignment but work
	but a nonblock one is better.
```

