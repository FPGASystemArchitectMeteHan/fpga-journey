----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 06.12.2026 15:33:00
-- Design Name: 
-- Module Name: rising_edge_detector - Behavioral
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
-- FPGA considerations
-- This design works when signal_in is synchronous to clk. 
-- If it comes from an external button, sensor, or another clock domain, 
-- it may change near a clock edge and cause metastability. In that case,
-- pass it through a two-register synchronizer first, then detect the edge
-- on the synchronized signal. Mechanical buttons also need debouncing, 
-- since they can produce several rapid transitions.

-- One code detail: pulse_out is assigned only after a clock edge with reset 
-- asserted or deasserted. In simulation, make sure the testbench asserts reset 
-- before relying on its initial value.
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

-- Produces a one-clock-cycle pulse for each sampled low-to-high transtions 
entity rising_edge_detector is
    Port ( 
        clk         : in std_logic;
        reset       : in std_logic;
        signal_in   : in std_logic;
        pulse_out   : out std_logic);
end rising_edge_detector;

architecture Behavioral of rising_edge_detector is
    signal previous : std_logic := '0';
begin
    process(clk) begin  
        if rising_edge(clk) then 
            if reset = '1' then 
                previous <= '0';
                pulse_out <= '0';
            else 
               pulse_out <= signal_in and not previous;
                    -- The Boolean expression is true only when signal_in = '1' and previous = '0' -- a sampled low-to-high 
                    -- transition. Because VHDL signal assignment inside a clocked process take affect after the process suspends, both
                    -- expressions use the the values from just before the clock edge. So the comparison sees the old previous, while the 
                    -- assignment stores the current input for the next cloxk.   
               previous <= signal_in; 
            end if;
        end if;
    end process;
end Behavioral;
