----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER
-- 
-- Create Date: 17.12.2026 15:04:56
-- Design Name: 
-- Module Name: add_sub - Behavioral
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

entity add_sub is   
    generic (
        WIDTH : natural := 8
    );
Port ( 
    a : in unsigned(WIDTH - 1 downto 0);
    b : in unsigned(WIDTH - 1 downto 0);
    sub : in std_logic;                 -- '0'= add, '1' = subtract
    result : out unsigned(WIDTH downto 0));
end add_sub;

architecture Behavioral of add_sub is

begin

    result <= ( ('0' & a)  - ('0' & b)) when sub = '1' else ( ('0' & a) + ('0' & b));

end Behavioral;
