----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 02.12.2026 14:47:12
-- Design Name: 
-- Module Name: d_register - Behavioral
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
--  D register: a group of D flip-flops with synchronous reset and clock enable 
--
--  This is the basic bulding block of every sequential circuits
--
--  rst = '1'               -> q becames all zeros (reset has priority)
--  rst = '0' and ce = '1'  -> q takes the value of d
--  rst = '0' and ce = '0'  -> q keeps its old value
--
--  In the Artix-7 this is WIDTH flip-flops of tyoe FDRE
--  (D flip-flop with Clock Enable and Synchronous Reset).
--
--  "Synchronous reset" means rst þs only looked at on a clock edge,
--  so the clock must be running for the reset to work.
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

entity d_register is
    generic(WIDTH : positive := 4);
    Port ( 
        clk : in std_logic;
        rst : in std_logic;     -- synchronous reset, active high
        ce  : in std_logic;     -- clock enable 
        d   : in std_logic_vector(WIDTH - 1 downto 0);
        q   : out std_logic_vector(WIDTH - 1 downto 0));
end d_register;

architecture Behavioral of d_register is

    -- The initial value (all zeros) is the power-up value after the FPGA is configured. 
    signal q_reg : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
    
begin

    process(clk) begin 
        if rising_edge(clk) then 
            if rst = '1' then
                q_reg <= (others => '0');
            elsif ce = '1' then 
                q_reg <= d;
            end if;
            -- no "else": when ce = '0' the register keeps its value 
        end if;
    end process; 
   
    q <= q_reg;
    
end Behavioral;
-------------------------------------------------------------------------------
-- For comparison only: the same register with a ASYNCHRONOUS reset (FDCE)
-- For 7-series devices Xilinx recommends the synchronuos reset used above 
-- 
--    process(clk, rst)
--    begin 
--        if rst = '1' then 
--            q_reg <= (others => '0');
--        elsif rising_edge(clk) then 
--            if ce = '1' then 
--               q_reg <= d;
--            end if;
--       end if;
--    end process;
-------------------------------------------------------------------------------































