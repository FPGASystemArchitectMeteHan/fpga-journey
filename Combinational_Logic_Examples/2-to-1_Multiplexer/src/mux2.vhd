----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- GREAT ENGINEERING 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 10.12.2026 15:52:01
-- Design Name: 
-- Module Name: mux2 - Behavioral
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

entity mux2 is
    Port ( 
        a : in std_logic;
        b : in std_logic;
        sel : in std_logic;
        y : out std_logic);
end mux2;

architecture Behavioral of mux2 is

begin
    
    y <= a when sel = '0' else b;

end Behavioral;
