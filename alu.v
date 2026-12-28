// alu.v - tiny ALU for Tiny CPU
module alu (
    input  wire [1:0] op,
    input  wire [7:0] a,
    input  wire [7:0] b,
    output reg  [7:0] y
);
    localparam OP_ADD   = 2'b00;
    localparam OP_PASSA = 2'b01;
    localparam OP_PASSB = 2'b10;

    always @(*) begin
        case (op)
            OP_ADD:   y = a + b;
            OP_PASSA: y = a;
            OP_PASSB: y = b;
            default:  y = 8'h00;
        endcase
    end
endmodule
