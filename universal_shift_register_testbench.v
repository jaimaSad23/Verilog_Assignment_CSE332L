module tb_Universal_shift_register;

reg clk, reset;
reg [1:0] mode;
reg [3:0] datain;
wire [3:0] dataout;

Universal_shift_register uut(clk, reset, mode, datain,  dataout);

always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_Universal_shift_register);

    clk = 0; reset = 1;

    #10 reset = 0;

    mode = 2'b11; datain = 4'b1010; // load
    #10;

    mode = 2'b01; // shift right
    #20;

    mode = 2'b10; // shift left
    #20;

    mode = 2'b00; // hold
    #20;

    $finish;
end

endmodule