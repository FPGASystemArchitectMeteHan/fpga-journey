----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 29.11.2026 16:55:57
-- Design Name: 
-- Module Name: nbit_adder - Behavioral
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

entity nbit_adder is
    generic (
        N : integer := 4);
    Port (
        a_i     : in std_logic_vector(N - 1 downto 0);
        b_i     : in std_logic_vector(N - 1 downto 0);
        carry_i : in std_logic;
        sum_o   : out std_logic_vector(N - 1 downto 0);
        carry_o : out std_logic);
end nbit_adder;

architecture Behavioral of nbit_adder is

    signal temp : std_logic_vector(N downto 0) := (others => '0');
    
begin

    temp(0) <= carry_i;
    carry_o <= temp(N);
    
    FULL_ADDER_GEN : for k in 0 to N - 1 generate
        full_adder_k : entity work.full_adder 
            port map(
                a_i     => a_i(k),
                b_i     => b_i(k),
                carry_i => temp(k),
                sum_o   => sum_o(k),
                carry_o => temp(k + 1));
    end generate;
end Behavioral;
























