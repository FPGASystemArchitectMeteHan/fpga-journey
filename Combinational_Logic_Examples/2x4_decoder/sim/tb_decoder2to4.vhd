----------------------------------------------------------------------------------
-- Company: EmbeddeTech Solutions -- Great Engineering   
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 12.12.2026 14:00:08
-- Design Name: 
-- Module Name: tb_decoder2to4 - Behavioral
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

entity tb_decoder2to4 is
end tb_decoder2to4;

architecture Behavioral of tb_decoder2to4 is

    signal en : std_logic := '0'; 
    signal sel : std_logic_vector(1 to 2) := (others => '0'); 
    signal y : std_logic_vector(0 to 3);
    
begin

    dut: entity work.decoder2to4
        port map(
            en => en,
            sel => sel, 
            y => y);
    
    stimulus: process
        procedure tick is 
        begin 
            wait for 10 ns;
        end procedure;
     begin 
        
         en <= '1'; sel <= "00"; tick;
         assert y = "0001"
            report "Decode 00 failed" severity error;
            
         sel <= "01"; tick;
         assert y = "0010"
            report "Decode 01 failed" severity error;
 
        sel <= "10"; tick;
         assert y = "0100"
            report "Decode 10 failed" severity error;
 
        sel <= "11"; tick;
         assert y = "1000"
            report "Decode 11 failed" severity error;
 
 
        en <= '0';
        tick;
        assert y = "0000"
            report "Disabled decoder should output zero"
                severity error;
            
    report "Decoder testbench passed" severity note;
    
    end process stimulus;
end Behavioral;




























