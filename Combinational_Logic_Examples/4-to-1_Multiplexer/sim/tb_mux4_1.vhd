----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 13.12.2026 13:44:13
-- Design Name: 
-- Module Name: tb_mux4_1 - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_mux4_1 is
end tb_mux4_1;

architecture Behavioral of tb_mux4_1 is
    
    signal d0, d1, d2, d3 : std_logic := '0';
    signal sel            : std_logic_vector(0 to 1) := "00";
    signal y              : std_logic;
    
begin

    -- Device Under Test (DUT)
    dut: entity work.mux4_1
        port map(
            d0 => d0,
            d1 => d1,
            d2 => d2,
            d3 => d3,
            sel => sel,
            y => y);
            
    -- Stimulus and self-checking process      
    stim_proc : process 
        variable exp_y : std_logic;
    begin 
        -- Exhaustively test all 4 select values across all 16 (d3 & d2 & d2 & d0) combinations 
        for s_idx in 0 to 3 loop
            sel <= std_logic_vector(TO_UNSIGNED(s_idx, 2));
            
            for vec_idx in 0 to 15 loop
                d0 <= '1' when (vec_idx mod 2) = 1 else '0';
                d1 <= '1' when ((vec_idx / 2) mod 2) = 1 else '0';
                d2 <= '1' when ((vec_idx / 4) mod 2) = 1 else '0';
                d3 <= '1' when ((vec_idx / 8) mod 2) = 1 else '0';
                
                -- Allow combinational propagation and delta cycles to settle
                wait for 1 ns;
                
                case sel is 
                    when "00"   => exp_y := d0;
                    when "01"   => exp_y := d1;
                    when "10"   => exp_y := d2;
                    when others => exp_y := d3;
                end case;
                
                -- Assertion-Based Verification
                assert y = exp_y
                    report "FAIL: sel=" & integer'image(s_idx) & " vec=" & integer'image(vec_idx) & " expected y=" & std_logic'image(exp_y) & " got y=" & std_logic'image(y)
                    severity error;
            end loop;
        end loop;
        
        report "PASS: All 64 mux4_1 test vector passed" severity note;
       wait;
    end process stim_proc;
end Behavioral;