----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01.12.2026 14:52:11
-- Design Name: 
-- Module Name: ripple_adder - Behavioral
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
--      N-bit ripple-carry adder: a chain of full adders, one per bit.
--
--      {carry_o, sum_o} = a_i + b_i + carry_i
--
--      The carry ripples from bit 0 to the top bit: carry(0) is the carry in, 
--      carry(i + 1) is the carry out of bit i, and carry(WIDTH) is the carry out.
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

entity ripple_adder is
    generic(
        WIDTH : positive := 4
    );
    Port ( 
        a_i     : in std_logic_vector(WIDTH - 1 downto 0);
        b_i     : in std_logic_vector(WIDTH - 1 downto 0);
        carry_i : in std_logic;
        sum_o   : out std_logic_vector(WIDTH - 1 downto 0);
        carry_o : out std_logic);
end ripple_adder;

architecture Behavioral of ripple_adder is

    signal carry : std_logic_vector(WIDTH downto 0);

begin
    
    carry(0) <= carry_i;
    
    adder_chain: for i in 0 to WIDTH - 1 generate
        fa: entity work.full_adder 
            port map (
                a_i => a_i(i),
                b_i => b_i(i),
                carry_i => carry(i),
                sum_o => sum_o(i),
                carry_o => carry(i + 1));
    end generate adder_chain; 

    carry_o <= carry(WIDTH);
    
end Behavioral;





