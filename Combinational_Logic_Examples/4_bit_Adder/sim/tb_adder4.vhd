----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 12.12.2026 13:10:14
-- Design Name: 
-- Module Name: tb_adder4 - Behavioral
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

entity tb_adder4 is
end tb_adder4;

architecture Behavioral of tb_adder4 is

    signal a : std_logic_vector(3 downto 0) := (others => '0');
    signal b : std_logic_vector(3 downto 0) := (others => '0');
    signal sum : std_logic_vector(4 downto 0);
    
begin

    dut : entity work.adder4
        port map(
            a => a, 
            b => b,
            sum => sum);
            
    stimulus : process 
        procedure tick is 
        begin 
            wait for 10 ns;
        end procedure;
    begin 
        a <= "0011"; b <= "0101"; tick;
        assert sum = "01000" 
            report "3 + 5 failed"
            severity error;
            
        a <= "1111"; b <= "0001"; tick;
        assert sum = "10000" 
            report "15 + 1 failed"
            severity error;
            
        a <= "0000"; b <= "0000"; tick;
        assert sum = "00000" 
            report "0 + 0 failed"
            severity error;
            
       report "Adder testbench passed" severity note;
      -- wait;
    end process;
end Behavioral;