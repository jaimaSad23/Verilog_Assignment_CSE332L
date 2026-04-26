module tb_updown_counter;

reg clk, reset, enable, updown;
wire [7:0] count;

updown_counter uut(clk, reset, enable, updown, count);

always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_updown_counter);

    clk = 0; reset = 1; enable = 1; updown = 1;

    #10 reset = 0;

    #150; 

    updown = 0; 
    #150;

    $finish;
end

endmodule