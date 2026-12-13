----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 12.12.2026 13:47:45
-- Design Name: 
-- Module Name: decoder2to4 - Behavioral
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

entity decoder2to4 is
    Port (
        en : in std_logic;
        sel : in std_logic_vector(0 to 1);
        y : out std_logic_vector(0 to 3));
end decoder2to4;

architecture Behavioral of decoder2to4 is

begin
    
    process(en, sel) begin
        
        y <= "0000";
        
        if en = '1' then 
            case sel is 
                when "00" => 
                    y <= "0001";
                when "01" => 
                    y <= "0010";
                when "10" => 
                    y <= "0100";
                when "11" => 
                    y <= "1000";
                when others => y <= "0000";    
            end case;
        end if;
    end process;

end Behavioral;
