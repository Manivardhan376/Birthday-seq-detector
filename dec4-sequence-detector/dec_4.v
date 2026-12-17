`timescale 1ns/1ps

module dec_4 (
    input  wire clk,
    input  wire rst,
    input  wire d_in,
    output reg  d_out
);

    // Dec 4 = 1100_00100
    parameter S0 = 4'd0,
              S1 = 4'd1,
              S2 = 4'd2,
              S3 = 4'd3,
              S4 = 4'd4,
              S5 = 4'd5,
              S6 = 4'd6,
              S7 = 4'd7,
              S8 = 4'd8;

    reg [3:0] p_s, n_s;

    // State register
    always @(posedge clk or posedge rst) begin
        if (rst)
            p_s <= S0;
        else
            p_s <= n_s;
    end

    // Next state and output
    always @(*) begin
        d_out = 1'b0;
        case (p_s)
            S0: n_s = d_in ? S1 : S0;
            S1: n_s = d_in ? S2 : S0;
            S2: n_s = d_in ? S2 : S3;
            S3: n_s = d_in ? S1 : S4;
            S4: n_s = d_in ? S1 : S5;
            S5: n_s = d_in ? S1 : S6;
            S6: n_s = d_in ? S7 : S0;
            S7: n_s = d_in ? S2 : S8;
            S8: begin
                n_s   = d_in ? S1 : S0;
                d_out = d_in ? 1'b0 : 1'b1;
            end
            default: n_s = S0;
        endcase
    end

endmodule
