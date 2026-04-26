module Universal_shift_register (
    input clk,
    input reset,
  input [1:0] mode, // mode:
// 00 = hold
// 01 = shift right
// 10 = shift left
// 11 = parallel load
  input [3:0] datain,
  output reg [3:0] dataout
);


always @(posedge clk or posedge reset) begin
    if (reset)
         dataout <= 4'b0000;
    else begin
        case(mode)
            2'b00:  dataout <=  dataout;
            2'b01:  dataout <= {1'b0,  dataout[3:1]};
            2'b10:  dataout <= { dataout[2:0], 1'b0};
            2'b11:  dataout <= datain;
        endcase
    end
end

endmodule