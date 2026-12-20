```
	串行进位
	先行进位(可先计算进位 实现所有位都先并行计算进位)
	(补码有符号位)	
```

```
	假设数据是 n-1:0
	若 符号同 但是输出数据符号改变 则溢出
```
![[3-加法器与ALU_overflow.png]]

# 加法与减法的实现
## a easy way for zero flag
```
	zero = ~(|res);
	
	|res will cmp with self
	|01 = 0|1
```

# 简单ALU的实现

```
	RV31I 里 数据源都是补码 或则 无符号码
	
	加减法: 需要同时兼顾 补码 与 无符号码 的处理
	
	逻辑: 只要实现 AND OR XOR , 3生万物 汗
	
	移位: 逻辑&算数 移位
	
	比较大小: 通过减法器实现
```

```
	实验验收: 基于 补码的简单ALU
	
	ifless: 注意是 异或 .
```

## 更好的代码结构:
```mine
// if simple 32 bits alu
module top (inst, A, B, Res, zero, overflow, carry, ifless, ifeq);
    input [2:0]  inst;
    input [31:0] A;
    input [31:0] B;

    reg [31:0] ADD_SUB_Res;
    reg [31:0] NOT_Res;
    reg [31:0] AND_Res;
    reg [31:0] OR_Res;
    reg [31:0] XOR_Res;
    reg [0:0]  if_less_Res;
    reg [0:0]  if_eq_Res;
    reg [0:0]  zero_Res;
    reg [0:0]  overflow_Res;
    reg [0:0]  carry_Res;

    output [31:0] Res;
    output[0:0] zero;
    output[0:0] overflow;
    output[0:0] carry;
    output[0:0] ifless;
    output[0:0] ifeq;

    wire pack = {zero, overflow, carry, ifless, ifeq};

    Add_Sub_32 add_sub (
       .A(A),
       .B(B),
       .inst(inst[1]),
       .Result(ADD_SUB_Res),
       .Carry(carry_Res),
       .Zero(zero_Res),
       .Overflow(overflow_Res)
    );

    Not Not(
        .A(A),
        .Res(NOT_Res)
    );

    And And(
        .A(A),
        .B(B),
        .Res(AND_Res)
    );

    Or Or(
        .A(A),
        .B(B),
        .Res(OR_Res)
    );

    Xor Xor(
        .A(A),
        .B(B),
        .Res(XOR_Res)
    );

    IfLess IfLess (
        .A(A),
        .B(B),
        .Res(if_less_Res)
    );
    IfEq IfEq (
        .A(A),
        .B(B),
        .Res(if_eq_Res)
    );

    always @(*) begin
        case (inst)
            3'b000:begin
                Res = ADD_SUB_Res;
                pack = {zero_Res, overflow_Res, carry_Res, 0, 0};
            end
            3'b001:begin
                Res = ADD_SUB_Res;
                Res = ADD_SUB_Res; pack = {zero_Res, overflow_Res, carry_Res, 0, 0};
            end

            3'b010:begin
                Res = NOT_Res;
                pack = 0;
            end
            3'b011:begin
                Res = AND_Res;
                pack = 0;
            end
            3'b100: begin
                Res = OR_Res;
                pack = 0;
            end
            3'b101: begin
                Res = XOR_Res;
                pack = 0;
            end

            3'b110: begin
                Res = 0;
                pack = {3'b000, if_less_Res, 1'b0};
            end
            3'b111: begin
                Res = 0;
                pack = {3'b000, 1'b0, if_eq_Res};
            end
            default:begin
                Res = 0;
                pack = 0;
            end
        endcase
    end

endmodule
```

```Ai
// simple 32 bits alu
module top (
    input  [2:0]  inst,
    input  [31:0] A,
    input  [31:0] B,
    output reg [31:0] Res,
    output reg        zero,
    output reg        overflow,
    output reg        carry,
    output reg        ifless,
    output reg        ifeq
);

    // 1. 接收子模組輸出的訊號，必須宣告為 wire
    wire [31:0] ADD_SUB_Res;
    wire [31:0] NOT_Res;
    wire [31:0] AND_Res;
    wire [31:0] OR_Res;
    wire [31:0] XOR_Res;
    wire        if_less_Res;
    wire        if_eq_Res;
    wire        zero_Res;
    wire        overflow_Res;
    wire        carry_Res;

    // 2. 子模組實例化 (Submodule Instantiations)
    Add_Sub_32 add_sub (
        .A(A),
        .B(B),
        .inst(inst[0]), // 建議：000是加法、001是減法，通常取 inst[0]
        .Result(ADD_SUB_Res),
        .Carry(carry_Res),
        .Zero(zero_Res),
        .Overflow(overflow_Res)
    );

    Not Not_inst (
        .A(A),
        .Res(NOT_Res)
    );

    And And_inst (
        .A(A),
        .B(B),
        .Res(AND_Res)
    );

    Or Or_inst (
        .A(A),
        .B(B),
        .Res(OR_Res)
    );

    Xor Xor_inst (
        .A(A),
        .B(B),
        .Res(XOR_Res)
    );

    IfLess IfLess_inst (
        .A(A),
        .B(B),
        .Res(if_less_Res)
    );

    IfEq IfEq_inst (
        .A(A),
        .B(B),
        .Res(if_eq_Res)
    );

    // 3. 組合邏輯 Multiplexer
    always @(*) begin
        // 設定預設值 (Default Value)，防止生成 Latch (鎖存器)
        Res      = 32'b0;
        zero     = 1'b0;
        overflow = 1'b0;
        carry    = 1'b0;
        ifless   = 1 me0;
        ifeq     = 1'b0;

        case (inst)
            3'b000: begin // ADD
                Res      = ADD_SUB_Res;
                zero     = zero_Res;
                overflow = overflow_Res;
                carry    = carry_Res;
            end
            3'b001: begin // SUB
                Res      = ADD_SUB_Res;
                zero     = zero_Res;
                overflow = overflow_Res;
                carry    = carry_Res;
            end
            3'b010: begin // NOT
                Res      = NOT_Res;
            end
            3'b011: begin // AND
                Res      = AND_Res;
            end
            3'b100: begin // OR
                Res      = OR_Res;
            end
            3'b101: begin // XOR
                Res      = XOR_Res;
            end
            3'b110: begin // SLT (Set Less Than)
                ifless   = if_less_Res;
            end
            3'b111: begin // SEQ (Set Equal)
                ifeq     = if_eq_Res;
            end
            default: begin
                Res      = 32'b0;
            end
        endcase
    end

endmodule
```

更好的思路在于 每次 拿到 inst 后 都会在"逻辑上" 对所有的输出进0赋值, 之后再进行选择""覆写"" 
这种"先初始化0 再覆写的思路" 也恰好规避的锁存器