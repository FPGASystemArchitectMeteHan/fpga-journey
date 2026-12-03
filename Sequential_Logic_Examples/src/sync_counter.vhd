----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 03.12.2026 14:12:45
-- Design Name: 
-- Module Name: sync_counter - Behavioral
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
--  This RTL uses numeric_std (unsigned rather than std_logic_arith) so synthesis tools 
--  infer clean FPGA fliip-flops and carry-chain logic without ambiguity.
--
--  Clock & Reset Discipline: Sensitivity is limited to (clk) with rising_edge(clk) so
--  synthesis maps cnt_reg directly to dedicated flip-flops rather than latches.
--
--  Timing & Fan-Out: Keep reset synchronous inside the clocked process when possible to
--  avoid async reset recovery/removal timing edge cases and high-fan-out reset routing 
--  congestion.

--  Constraint Mapping: Bind clk to a dedicated global clock input pin in your XDC/SDC 
--  constraints and define a create_clock period constraint before running static timing 
--  analysis.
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

entity sync_counter is
    generic (
        WIDTH : natural := 8);
    Port (
        clk     : in std_logic;
        rst_n   : in std_logic;       -- Active-low synchronous reset 
        en      : in std_logic;          -- Count enable 
        count   : out std_logic_vector(WIDTH - 1 downto 0));
end sync_counter;

architecture Behavioral_rtl of sync_counter is

    -- Signals 
    signal cnt_reg : unsigned(WIDTH - 1 downto 0) := (others => '0');
    
begin
    
    -- Concurrent Assignment 
    count <= std_logic_vector(cnt_reg);
    
    MAIN_PROC: process(clk) begin
        if rising_edge(clk) then 
            if rst_n = '0' then 
                cnt_reg <= (others => '0');
            elsif en = '1' then 
                cnt_reg <= cnt_reg + 1;
            end if;
        end if;
    end process MAIN_PROC;

end Behavioral_rtl;















    







