module tb_16bit_alu;

  reg  [15:0] input_A, input_B;
  reg  [2:0] mode;
  wire [15:0] Output;

  alu uut (input_A, input_B, mode, Output);

    initial begin
       
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_16bit_alu);

        input_A = 16'd12;
        input_B = 16'd5;

        mode = 3'b000; #10;
        mode = 3'b001; #10;
        mode = 3'b010; #10;
        mode = 3'b011; #10;
        mode = 3'b100; #10;
        mode = 3'b101; #10;
        mode = 3'b110; #10;
        mode = 3'b111; #10;

        $finish;
    end

endmodule