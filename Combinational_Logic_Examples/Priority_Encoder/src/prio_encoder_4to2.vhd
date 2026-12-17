----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 16.12.2026 15:02:21
-- Design Name: 
-- Module Name: prio_encoder_4to2 - Behavioral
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
--    A priority encoder is a combinational digital logic circuit 
--    that compresses multiple active input lines into a binary code 
--    representing the highest-priority active input. Unlike a standard 
--    binary encoder-which assumes at most one input is active at a time 
--    and produces undefined or erroneous output on simultaneous assertions-
--    a priority encoder resolves conflicts deterministically by assigning 
--    fixed precedence (typically to the highest-indexed input, such as I_{N-1}, 
--    or to the lowest index depending on design convention).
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

entity prio_encoder_4to2 is
    Port (
        req     : in std_logic_vector(3 downto 0);      -- req(3) highest priority 
        code    : out std_logic_vector(1 downto 0);
        valid   : out std_logic);
end prio_encoder_4to2;

architecture Behavioral of prio_encoder_4to2 is
begin
    process(req) begin 
        valid <= '1';
        if req(3) = '1' then 
            code <= "11";
        elsif req(2) = '1' then 
            code <= "10";
        elsif req(1) = '1' then 
            code <= "01";
        elsif req(0) = '1' then 
            code <= "00";
        else 
            code <= "00";
            valid <= '0';
        end if;        
    end process;
end Behavioral;