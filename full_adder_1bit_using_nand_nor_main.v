module full_adder1bit_nand_nor (
    input input_A,
    input input_B,
    input Cin,
    output Sum,
    output Cout
);

    wire x1, x2, x3, s;
    wire c1, c2;

    // XOR using NAND (A ⊕ B)
    nand (x1, input_A, input_B);
    nand (x2, input_A, x1);
    nand (x3, input_B, x1);
    nand (s, x2, x3);

    // Sum = (A ⊕ B) ⊕ Cin
    wire y1, y2, y3;
    nand (y1, s, Cin);
    nand (y2, s, y1);
    nand (y3, Cin, y1);
    nand (Sum, y2, y3);

    // Carry
    nand (c1, input_A, input_B);
    nand (c2, s, Cin);
    nand (Cout, c1, c2);

endmodule