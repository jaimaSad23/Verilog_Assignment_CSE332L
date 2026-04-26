
module tb_ripple_carry_adder_8bit;

    reg  [7:0] input_A, input_B;
    reg        Cin;
    wire [7:0] Sum;
    wire Cout;

    ripple_carry_adder_8bit uut (
        .input_A(input_A),
        .input_B(input_B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        
        $dumpfile("wave.vcd");
      $dumpvars(0, tb_ripple_carry_adder_8bit);

       
        input_A = 8'd10;  input_B = 8'd5;   Cin = 0; #10;
        input_A = 8'd25;  input_B = 8'd10;  Cin = 0; #10;
        input_A = 8'd100; input_B = 8'd50;  Cin = 0; #10;
        input_A = 8'd255; input_B = 8'd1;   Cin = 0; #10;
        input_A = 8'd200; input_B = 8'd55;  Cin = 1; #10;

        $finish;
    end

endmodule