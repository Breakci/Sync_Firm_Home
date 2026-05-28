`timescale 1ns / 1ps

module tb_counter;

    parameter N = 4;
    
    logic        clk;
    logic        n_rst;
    logic [N-1:0] q;

    // 实例化被测模块 (DUT)
    FourBitCounter AAA (
        .clk(clk),
        .n_rst(n_rst),
        .q(q)
    );

    // 时钟生成：周期 10ns（频率 100MHz）
    always #5 clk = ~clk;  // 5ns 高，5ns 低 → 10ns 周期

    // 测试流程
    initial begin
        // 初始化信号
        clk   = 0;
        n_rst = 0;        // 复位有效（低电平）

        // 显示格式设置
        $display("Time(ns)\tq[3:0]");
        $monitor("%0t\t%b", $time, q);

        // 保持复位 20ns
        #20 n_rst = 1;    // 释放复位

        // 运行足够长时间以观察计数（比如 200ns）
        #200;

        // 结束仿真
        $finish;
    end

endmodule