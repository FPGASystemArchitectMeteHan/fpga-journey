----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.12.2026 12:31:09
-- Design Name: 
-- Module Name: RegCE - Behavioral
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

entity RegCE is
    Port (D: in std_logic_vector(0 to 7);
          Q : out std_logic_vector(0 to 7);
          EN : in std_logic;        -- Clock Enable 
          CLK : std_logic);
end RegCE;

architecture Behavioral of RegCE is

begin

    process(clk) begin 
        if rising_edge(clk) then 
            if (en = '1') then 
                q <= d;         -- load only if EN = 1 at the clock transition 
            end if;
        end if;
    end process;
end Behavioral;






