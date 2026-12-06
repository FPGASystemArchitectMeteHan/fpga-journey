----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 06.12.2026 13:11:53
-- Design Name: 
-- Module Name: enable_counter - Behavioral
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

entity enable_counter is
    generic (
        WIDTH : positive := 8);
    Port (
        clk : in std_logic;
        reset : in std_logic;
        enable : in std_logic;
        count : out std_logic_vector(WIDTH - 1 downto 0));
end enable_counter;

architecture Behavioral of enable_counter is

    signal count_reg : unsigned(WIDTH - 1 downto 0) := (others => '0');
    
begin

    process(clk) begin 
        if (clk'event and clk = '1') then 
            if reset = '1' then 
                count_reg <= (others => '0');
            elsif enable = '1' then 
                count_reg <= count_reg + 1;
            end if;
        end if;
    end process;
        
        count <= std_logic_vector(count_reg); 
        
end Behavioral;
