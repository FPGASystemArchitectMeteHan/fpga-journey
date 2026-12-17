`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: EmbeddedTech Solutions -- Great Engineering 
// Engineer: Metehan GENCER 
// 
// Create Date: 17.12.2026 13:58:56
// Design Name: 
// Module Name: prio_encoder_4to2_sva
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
module prio_encoder_4to2_sva(
    input logic [3:0] req,
    input logic [1:0] code,
    input logic       valid);

    // 1. Valid flag must match whether any request bit is active 
    always_comb begin 
        assert #0 (valid == (|req))
            else $error("SVA FAIL: valid=%0b does not match |req=%b", valid, req);
    end
    
    // 2. When valid is low, code must default to 00
    always_comb begin 
        if (req == 4'b0000) begin
            assert #0 (valid == 1'b0 && code == 2'b00)
                else $error("SVA FAIL: Idle state mismatch for req = 0000");
        end 
    end 
    
    // 3. Priority order: highest asserted bit in req must match code 
    always_comb begin
        if (req[3]) begin 
            assert #0 (code == 2'b11)
                else $error("SVA FAIL: req[3] = 1 expected code = 11, got %b (req = %b)", code, req);
        end else if (req[2]) begin 
            assert #0 (code == 2'b10)
                else $error("SVA FAIL: req[2] = 1 expected code = 10, got %b (req = %b)", code, req);
        end else if (req[1]) begin 
            assert #0 (code == 2'b01)
                else $error("SVA FAIL: req[1] = 1 expected code = 01, got %b (req = %b)", code, req);
        end else if (req[0]) begin 
            assert #0 (code == 2'b00)
                else $error("SVA FAIL: req[1] = 1 expected code = 00, got %b (req = %b)", code, req);
        end 
    end 
    
    // 4. Functional cover properties to varify all priority level were hit
    always_comb begin 
        cover #0 (req == 4'b0000);
        cover #0 (req[0] && !(|req[3:1]));
        cover #0 (req[1] && !(|req[3:2]));
        cover #0 (req[2] && !req[3]);
        cover #0 (req[3]);
    end 
endmodule
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    