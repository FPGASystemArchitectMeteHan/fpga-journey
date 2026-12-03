----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 02.12.2026 16:44:36
-- Design Name: 
-- Module Name: shift_register - Behavioral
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
--      Shift Register: Serial in, paralled out 
--
--      On every rising edge with ce = '1', all bits move one place to the left and 
--      the new bit serial_i enters at bit 0:
--
--          serial_i --> [0] [1] [2] ... [WIDTH - 1] --> serial_o
--
--      The newest bit is at the bottom (LSB), the oldest bit at the top (MSB).
--
--      Example, WIDTH = 4, start 0000, serial_i = 1, 0, 1, 1:
--          after 1st shift: 0001
--          after 2nd shift: 0010
--          after 3rd shift: 0101
--          after 4th shift: 1011
--
--      VHDL idea: concatenation
--          sreg(WIDTH - 2 downto 0) & serial_i
--      drops at the top bit and adds the new bit at the bottom.
--      VHDL uses "&" for this. ("{a, b} is Verilog, nor VHDL")
--
--      Every bit goes to paralled_o and there is a reset, so Vivado uses 
--      WIDTH flip-flops (FDRE)       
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

entity shift_register is
    generic (
        WIDTH : positive := 4);
    Port ( 
        clk         : in std_logic;
        rst         : in std_logic;                             -- synchronous reset, active high 
        ce          : in std_logic;                             -- shift enable 
        serial_i    : in std_logic;                             -- new value 
        paralled_o  : out std_logic_vector(WIDTH - 1 downto 0);
        serial_o    : out std_logic                             -- oldest bit (MSB)
    );
end shift_register;

architecture Behavioral of shift_register is

    signal sreg : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
    
begin

    -- The slice sreg(WIDTH - 2 downto 0) needs at least 2 bits

end Behavioral;
















