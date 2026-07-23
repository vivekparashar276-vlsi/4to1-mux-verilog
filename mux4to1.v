// 4 to 1 multiplexer
// four inputs go in, sel decides which one comes out.
// this is a combinational circuit, there is no clock and no memory.

module mux4to1 (
    input  wire [3:0] in,     // in[0], in[1], in[2], in[3]
    input  wire [1:0] sel,    // 00 -> in[0], 01 -> in[1], 10 -> in[2], 11 -> in[3]
    output reg        y
);
    always @(*) begin
        case (sel)
            2'b00: y = in[0];
            2'b01: y = in[1];
            2'b10: y = in[2];
            2'b11: y = in[3];
        endcase
    end
endmodule
