----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 10.12.2026 14:32:17
-- Design Name: 
-- Module Name: shift_register_new - Behavioral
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

entity shift_register_new is
    generic (
        WIDTH : positive := 8);
    Port ( 
        clk             : in std_logic;
        reset_i         : in std_logic;
        enable_i        : in std_logic;
        serial_in       : in std_logic;
        parallel_out    : out std_logic_vector(WIDTH - 1 downto 0));
end shift_register_new;

architecture Behavioral of shift_register_new is

    signal shift_value : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
    
begin
     process(clk) begin 
        if(rising_edge(clk)) then 
            if reset_i = '1' then 
                shift_value <= (others => '0');
            elsif enable_i = '1' then 
                shift_value <= shift_value(WIDTH - 2 downto 0) & serial_in;
            end if;
        end if;
    end process;
    parallel_out <= shift_value;
end Behavioral;
