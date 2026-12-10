----------------------------------------------------------------------------------
-- Company: EmebeddedTech Souitons -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 06.12.2026 16:02:31
-- Design Name: 
-- Module Name: tb_rising_edge_detector - Behavioral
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

entity tb_rising_edge_detector is
end tb_rising_edge_detector;

architecture Behavioral of tb_rising_edge_detector is

    -- Signals
    signal clk : std_logic := '0';
    signal reset, signal_in : std_logic := '0';
    signal pulse_out : std_logic; 
    
begin

    dut: entity work.rising_edge_detector 
        port map (
            clk => clk, reset => reset, signal_in => signal_in, pulse_out => pulse_out
        );
        
     -- Clock Generation 
     clk <= not clk after 5 ns;
     
     stimulus: process 
        procedure tick is 
        begin 
            wait until rising_edge(clk); wait for 1 ns;
        end procedure;  
     begin 
        reset <= '1';
        tick;
        assert pulse_out = '0' 
            report "Pulse asserted during reset"
            severity failure;
            
        reset <= '0';
        signal_in <= '1';
        tick;
        assert pulse_out = '1' 
            report "Rising edge was not detected"
            severity failure;
        tick;
        assert pulse_out = '0' 
            report "Pulse lasted more than one cycle"
            severity failure;
        
        signal_in <= '0';
        tick;
            
        assert pulse_out = '0' 
            report "Falling edge created a pulse"
            severity failure;
            
       signal_in <= '1';
       tick;
       assert pulse_out = '1' 
           report "Second Rising edge was not detected"
           severity failure;
       
        signal_in <= '0';
        tick;
            
        assert pulse_out = '0' 
            report "Falling edge created a pulse"
            severity failure;
            
       signal_in <= '1';
       tick;
       assert pulse_out = '1' 
           report "Third Rising edge was not detected"
           severity failure;
       
       report "rising_edge detector checks passed" 
        severity note;
        wait;
     end process stimulus;   
end Behavioral;






















