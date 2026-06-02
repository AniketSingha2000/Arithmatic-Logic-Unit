// Enter RTL Code
module alu (
    input  [3:0]a, b,
    input  [2:0]sel,
    output reg [7:0]y
);

always @(*) begin

    case (sel)
        3'b000 : y = a + b;
        3'b001 : y = a * b;
        3'b010 : y = a - b;
        3'b011 : y = (b != 0) ? (a/b) : 8'b0;
        3'b100 : y = a & b;
        3'b101 : y = a | b;
        3'b110 : y = a ^ b;
        3'b111 : y = ~ a;
        default:  y = 8'b0;
    endcase

end   

endmodule