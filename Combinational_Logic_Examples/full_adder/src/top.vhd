----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 29.11.2026 17:16:06
-- Design Name: 
-- Module Name: top - Behavioral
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

entity top is
    generic (
         N : integer := 8);
    Port ( 
        SW   : in std_logic_vector(15 downto 0);
        BTNL : in std_logic;
        LED  : out std_logic_vector(8 downto 0));
end top;

architecture Behavioral of top is

begin

    -- Component Instantiation
    n_bit_adder_i : entity work.nbit_adder 
    generic map (N => N)
    port map(
        a_i     => SW(7 downto 0),
        b_i     => SW(15 downto 8),
        carry_i => BTNL,
        sum_o   => LED(7 downto 0),
        carry_o => LED(8)
    );
    
end Behavioral;































