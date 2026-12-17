`timescale 1ns/1ps

module tb_dec_4;

    reg  clk, rst, d_in;
    wire d_out;
    reg  [7:0] lfsr;
    reg  [8:0] dob;
    integer i;

    dec_4 dut (.clk(clk), .rst(rst), .d_in(d_in), .d_out(d_out));

    initial clk = 0;
    always #50 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_dec_4);

        lfsr = 8'h25;              // seed
        dob  = 9'b1100_00100;      // Dec 4
        rst = 1; d_in = 0;
        #100 rst = 0;

        // 20 pseudo-random bits from an LFSR
        for (i = 0; i < 20; i = i + 1) begin
            d_in = lfsr[7];
            #10 $display("random : d_in=%b d_out=%b", d_in, d_out);
            lfsr = {lfsr[6:0], lfsr[7] ^ lfsr[5] ^ lfsr[4] ^ lfsr[3]};
            #90;
        end

        // Birthdate bits, MSB first
        for (i = 8; i >= 0; i = i - 1) begin
            d_in = dob[i];
            #10 $display("DOB    : d_in=%b d_out=%b", d_in, d_out);
            #90;
        end

        #100 $finish;
    end

endmodule
