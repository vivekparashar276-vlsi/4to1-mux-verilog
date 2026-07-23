`timescale 1ns/1ps

// testbench for the 4 to 1 mux
// keeps the inputs fixed, walks sel through 00, 01, 10, 11 and
// checks that the output is the input that was selected.

module mux4to1_tb;

    reg  [3:0] in;
    reg  [1:0] sel;
    wire       y;

    integer i;
    integer errors;

    mux4to1 dut (.in(in), .sel(sel), .y(y));

    initial begin
        $dumpfile("mux4to1.vcd");
        $dumpvars(0, mux4to1_tb);

        errors = 0;
        in = 4'b1010;           // in[3]=1 in[2]=0 in[1]=1 in[0]=0

        $display("  in = %b", in);
        $display("  sel   y   expected");

        for (i = 0; i < 4; i = i + 1) begin
            sel = i[1:0];
            #5;
            $display("   %b    %b      %b", sel, y, in[sel]);
            if (y !== in[sel]) errors = errors + 1;
        end

        in = 4'b0110;           // one more pattern to be sure
        $display("  in = %b", in);
        $display("  sel   y   expected");

        for (i = 0; i < 4; i = i + 1) begin
            sel = i[1:0];
            #5;
            $display("   %b    %b      %b", sel, y, in[sel]);
            if (y !== in[sel]) errors = errors + 1;
        end

        $display("  errors = %0d", errors);
        if (errors == 0) $display("  all cases passed");
        $finish;
    end

endmodule
