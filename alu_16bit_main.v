module alu (
  input  [15:0] input_A,
  input  [15:0] input_B,
  input  [2:0]  mode,
  output [15:0] Output
);

  

     assign Output = (mode == 3'b000) ? ~(input_A | input_B) :
                    (mode == 3'b001) ? ~input_A :
                    (mode == 3'b010) ? (input_A & input_B) :
                    (mode == 3'b011) ? (input_A - input_B) :
                    (mode == 3'b100) ? ~(input_A & input_B) :
                    (mode == 3'b101) ? input_A :
                    (mode == 3'b110) ? ~(input_A ^ input_B) :
                    (mode == 3'b111) ? (input_A + input_B) :
                    16'b0;                              // default

endmodule