----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 06.12.2026 14:21:29
-- Design Name: 
-- Module Name: enabled_register - Behavioral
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

entity enabled_register is
    generic (
        WIDTH : positive := 8);
    Port ( 
        clk         : in std_logic;
        reset_i     : in std_logic;
        enable_i    : in std_logic;
        data_in_i   : in std_logic_vector(WIDTH - 1 downto 0);
        data_out_o  : out std_logic_vector(WIDTH - 1 downto 0));
end enabled_register;

architecture Behavioral of enabled_register is

    signal reg_value : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
    
begin
    
    process(clk) begin 
        if rising_edge(clk) then 
            if reset_i = '1' then 
                reg_value <= (others => '0');
            elsif enable_i = '1' then 
                reg_value <= data_in_i;
            end if;
        end if;
    end process;
    data_out_o <= reg_value;
end Behavioral;








