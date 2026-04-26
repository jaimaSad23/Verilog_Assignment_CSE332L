module tb_full_adder1bit_nand_nor;

    reg input_A, input_B, Cin;
    wire Sum, Cout;

  
    full_adder1bit_nand_nor uut (
        .input_A(input_A),
        .input_B(input_B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
    
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_full_adder1bit_nand_nor);


        input_A=0; input_B=0; Cin=0; #10;
        input_A=0; input_B=0; Cin=1; #10;
        input_A=0; input_B=1; Cin=0; #10;
        input_A=0; input_B=1; Cin=1; #10;
        input_A=1; input_B=0; Cin=0; #10;
        input_A=1; input_B=0; Cin=1; #10;
        input_A=1; input_B=1; Cin=0; #10;
        input_A=1; input_B=1; Cin=1; #10;

        $finish;
    end

endmodule