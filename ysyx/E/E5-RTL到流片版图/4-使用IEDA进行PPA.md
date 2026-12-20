
```
	performance power area
	性能 能耗 面积
```
# performance

which is related to the frequence.
```
    +------------------+
+-->| Sequential Logic |----+
|   +------------------+    |
| next state                | current state
|                           |
|  +---------------------+  |
+--| Combinational Logic |<-+
   +---------------------+
```

since the comb logic in real cc need time to be stable, and next clk cc need the last cc output(comb logic). so cc.f need to be set correctly.

*so the performance test is on comb dalay time(time to be stable) the shorter the better and we can set the clk faster*

the comb curcuit is complex. and the path whose delay is the longest matters

and this path can be detect,
we need netlist(which contains the unit num and connection) with foundry unit IP file(which contain the unit delay)

*this call static time a*nalysis  STA

## reading sta rpt
### note:
```
	this STA only rpt the gate unit delay,(the logic delay) ign the wire delay which called net delay.
	
	and the F now we analysis is the speed FINISH 1 inst, 
	there is and other rpt element: IPC:
	is the non-work stage betwn 2 inst short enough, that 
	is , though the speed unit is low, but i never stop
	
```

## some concept
```
	clk skew
	clk jitter
	
	slack = require time - arrive time 
	
	the clk is the source, and this source takes time to arrive at the clk port of the unit
	
	r / f diff:
	even the clk 1->0  OR  0->1 matters, it brings diff time delay.
	
```
### the gcd rpt:
```
	the incr col is the unit delay add on
	
	the path col is the data flow path really, which is added by incr
	
	
```

# power
```
1 static power: the leak power on source & drain of a mosfet

2 dynamic power: internal & switch
```
