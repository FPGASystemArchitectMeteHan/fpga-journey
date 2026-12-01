----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01.12.2026 14:39:19
-- Design Name: 
-- Module Name: full_adder - Behavioral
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
--      Full Adder: adds three bits (a_i + b_i + carry_i), build from the two half adders.
--
--      first half adder  : first_sum, first_carry = a_i + b_i
--      second half adder : sum_o, second_carry    = sirst_sum + carry_i
--      carry_o = first_carry or second_carry
--
--      The two half adders never produce a carry at the same time: first_carry is 1
--      onþy when a_i = b_i = 1, and then first_sum is 0, so second_carry is 0.  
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

entity full_adder is
    Port ( 
        a_i     : in std_logic;
        b_i     : in std_logic;
        carry_i : in std_logic;
        sum_o   : out std_logic;
        carry_o : out std_logic);
end full_adder;

architecture Behavioral of full_adder is
    
    -- Signals 
    signal first_sum   : std_logic := '0';
    signal first_carry : std_logic := '0';
    signal second_carry : std_logic := '0';
    
begin

    -- a + b 
    first_ha : entity work.half_adder
        port map(
            a_i     => a_i,
            b_i     => b_i,
            sum_o   => first_sum,
            carry_o => first_carry);

    -- (a + b) + carry_in 
    second_ha : entity work.half_adder
        port map(
            a_i     => first_sum,
            b_i     => carry_i,
            sum_o   => sum_o,
            carry_o => second_carry);
            
     -- Cuncorrent assignment 
     carry_o <= first_carry or second_carry; 
    

end Behavioral;
