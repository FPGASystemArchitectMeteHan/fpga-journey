----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 20.12.2026 14:36:53
-- Design Name: 
-- Module Name: shift_reg_4bit - Behavioral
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
--  State updates occur synchronously on rising_edge(clk), mapping cleany to FPGA flip-flops 
--  and shift/memory structures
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

entity shift_reg_4bit is
    Port (
        clk         : in std_logic;
        rst_n       : in std_logic;
        enable      : in std_logic;
        serial_i    : in std_logic;
        q_out       : out std_logic_vector(3 downto 0));
end shift_reg_4bit;

architecture Behavioral of shift_reg_4bit is
    signal sr : std_logic_vector(3 downto 0) := (others => '0');
begin
    process(clk) begin 
        if rising_edge(clk) then 
            if rst_n = '1' then 
                sr <= (others => '0');
            elsif (enable = '1') then 
                sr <= sr(2 downto 0) & serial_i;         
            end if;
        end if;    
    end process;
    
    q_out <= sr;
    
end Behavioral;























