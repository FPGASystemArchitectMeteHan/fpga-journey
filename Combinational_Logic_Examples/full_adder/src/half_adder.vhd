----------------------------------------------------------------------------------
-- Company: EmbeddedTexh Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 27.11.2026 00:14:07
-- Design Name: 
-- Module Name: full_adder - Behavioral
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
--  As a rule of thumb, it should be indicated with _i and _o all outputs and inputs. 
--  Do not need for this code but needed for large code.
--  This code is infer a Combinational Circuit which is determined outputs with inputs combinations.
--  VHDL is a Case-insensitive.
---------------------------------------------------------------------------------
-- Metehan GENCER  
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity half_adder is
    Port (
        a_i     : in std_logic;
        b_i     : in std_logic;
        sum_o   : out std_logic;
        carry_o : out std_logic);
end half_adder;

architecture Behavioral of half_adder is

begin

    sum_o   <= A_i xor B_i;
    carry_o <= A_i and B_i;
    
end Behavioral;
