
module full_adder1bit_nand_nor (
    input input_A,
    input input_B,
    input Cin,
    output Sum,
    output Cout
);

    wire x1, x2, x3, s;
    wire y1, y2, y3;
    wire c1, c2;

    // XOR (A ⊕ B)
    nand (x1, input_A, input_B);
    nand (x2, input_A, x1);
    nand (x3, input_B, x1);
    nand (s, x2, x3);

    // SUM = (A ⊕ B) ⊕ Cin
    nand (y1, s, Cin);
    nand (y2, s, y1);
    nand (y3, Cin, y1);
    nand (Sum, y2, y3);

    // CARRY
    nand (c1, input_A, input_B);
    nand (c2, s, Cin);
    nand (Cout, c1, c2);

endmodule



module ripple_carry_adder_8bit (
    input  [7:0] input_A,
    input  [7:0] input_B,
    input        Cin,
    output [7:0] Sum,
    output       Cout
);

    wire c1, c2, c3, c4, c5, c6, c7;

    full_adder1bit_nand_nor FA0 (input_A[0], input_B[0], Cin, Sum[0], c1);
    full_adder1bit_nand_nor FA1 (input_A[1], input_B[1], c1,  Sum[1], c2);
    full_adder1bit_nand_nor FA2 (input_A[2], input_B[2], c2,  Sum[2], c3);
    full_adder1bit_nand_nor FA3 (input_A[3], input_B[3], c3,  Sum[3], c4);
    full_adder1bit_nand_nor FA4 (input_A[4], input_B[4], c4,  Sum[4], c5);
    full_adder1bit_nand_nor FA5 (input_A[5], input_B[5], c5,  Sum[5], c6);
    full_adder1bit_nand_nor FA6 (input_A[6], input_B[6], c6,  Sum[6], c7);
    full_adder1bit_nand_nor FA7 (input_A[7], input_B[7], c7,  Sum[7], Cout);

endmodule
