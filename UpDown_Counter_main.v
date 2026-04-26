module updown_counter (
    input clk,
    input reset,
    input enable,
    input updown,
  output reg [7:0] count 
);

always @(posedge clk or posedge reset) begin
    if (reset)
        count <= 0;
    else if (enable) begin
        if (updown)
            count <= count + 1;
        else
            count <= count - 1;
    end
end

endmodule