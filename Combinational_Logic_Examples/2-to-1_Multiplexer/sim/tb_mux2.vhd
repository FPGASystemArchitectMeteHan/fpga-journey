----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 10.12.2026 16:01:43
-- Design Name: 
-- Module Name: tb_mux2 - Behavioral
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_mux2 is
end tb_mux2;

architecture Behavioral of tb_mux2 is

    signal a, b, sel, y: std_logic := '0';

begin

    dut: entity work.mux2
        port map (
            a => a, 
            b => b,
            sel => sel,
            y => y);

    stimulus: process 
        procedure tick is 
        begin
            wait for 10 ns;
        end procedure;
    begin 
        a <= '0';
        b <= '0';
        sel <= '0';
        tick;
        assert y = '0' 
            report "MUX failed: 00, sel = 0"
               severity error;
        
        a <= '1';
        b <= '0';
        sel <= '0';
        tick;
        assert y = '0'
            report "MUX failed: sel = 0 should select  a"
            severity error;
            
        a <= '0';
        b <= '1';
        sel <= '1';
        tick;
        assert y = '1'
            report "MUX failed: sel = 1 should select b"
            severity error;
            
        a <= '1';
        b <= '0';
        sel <= '1';
        tick;
        assert y = '0'
            report "MUX failed: sel = 1 should select b"
            severity error;
       
       report "MUX testbenc passed"
            severity note;
      -- wait;
    end process stimulus;    

end Behavioral;



























