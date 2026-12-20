`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: EmbeddedTech Solutions -- Great Engineering  
// Engineer: Metehan GENCER 
// 
// Create Date: 20.12.2026 17:12:23
// Design Name: 
// Module Name: shift_reg_4bit_sva
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module shift_reg_4bit_sva (
    input logic       clk,
    input logic       rst_n,
    input logic       enable,
    input logic       serial_i,
    input logic [3:0] q_out
);

    // Track whether at least one rising clock edge has occurred (avoids t=0 past-value noise)
    logic past_valid;
    always_ff @(posedge clk) begin
        past_valid <= 1'b1;
    end

    // 1. Synchronous active-low reset clears q_out to 0 on the next clock edge
    property p_sync_reset;
        @(posedge clk)
        (!rst_n) |=> (q_out == 4'b0000);
    endproperty
    assert_sync_reset: assert property (p_sync_reset)
        else $error("SVA FAIL: rst_n=0 did not clear q_out to 0000 (got %b)", q_out);

    // 2. Hold / stall: when out of reset and enable=0, q_out stays unchanged
    property p_hold_when_disabled;
        @(posedge clk) disable iff (!past_valid)
        (rst_n && !enable) |=> ($stable(q_out));
    endproperty
    assert_hold_when_disabled: assert property (p_hold_when_disabled)
        else $error("SVA FAIL: q_out changed while enable=0 (got %b)", q_out);

    // 3. Shift left by 1 bit with serial_i entering LSB when enabled out of reset
    property p_shift_left;
        @(posedge clk) disable iff (!past_valid)
        (rst_n && enable) |=> (q_out == {$past(q_out[2:0]), $past(serial_i)});
    endproperty
    assert_shift_left: assert property (p_shift_left)
        else $error("SVA FAIL: shift mismatch, expected {%b,%b} got %b",
                    $past(q_out[2:0]), $past(serial_i), q_out);

    // 4. Coverage for reset, hold, and shift transitions
    cover_reset: cover property (@(posedge clk) !rst_n);
    cover_hold:  cover property (@(posedge clk) past_valid && rst_n && !enable);
    cover_shift: cover property (@(posedge clk) past_valid && rst_n && enable);

endmodule