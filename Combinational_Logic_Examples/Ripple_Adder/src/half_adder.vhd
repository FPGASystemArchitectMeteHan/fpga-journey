----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 01.12.2026 14:33:46
-- Design Name: 
-- Module Name: half_adder - Behavioral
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
--      Half Adder: adds two bits
--
--      sum_o   = a_i xor b_i 
--      carry_o = a_i and b_i
--    
--      a_i b_i | carry_o sum_o
--      0   0   |    0      0
--      0   1   |    0      1
--      1   0   |    0      1
--      1   1   |    1      0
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

entity half_adder is
    Port (
        a_i : in std_logic;
        b_i : in std_logic;
        sum_o : out std_logic;
        carry_o : out std_logic);
end half_adder;

architecture Behavioral of half_adder is
    
begin

    sum_o   <= a_i xor b_i; 
    carry_o <= a_i and b_i;
     
end Behavioral;
