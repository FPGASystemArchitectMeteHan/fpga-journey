----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02.12.2026 15:06:40
-- Design Name: 
-- Module Name: tb_d_register - Behavioral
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

entity tb_d_register is
end tb_d_register;

architecture Behavioral of tb_d_register is
    
    constant CLK_PERIOD : time := 10 ns;
    constant WIDTH : positive := 4;
    
    signal clk  : std_logic := '0';
    signal rst  : std_logic := '0';
    signal ce   : std_logic := '0'; 
    signal d    : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');   
    signal q    : std_logic_vector(WIDTH - 1 downto 0);   

begin

    dut: entity work.d_register
        port map(
            clk => clk, 
            rst => rst, 
            ce => ce,
            d => d,
            q => q);
    
    -- Finite clock: 12 cycles, then the simulation can finish         
    clock_gen: process begin
        for cycle in 1 to 12 loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process clock_gen;

    STIM_PROC : process begin
        -- Test Scenario
        -- FPGA power-up value from q_reg's initializetion
        wait for 1 ns;
        assert q = "0000"
            report "Initial value should be 0000"
            severity error;
            
        -- Load data when enabled
        wait until falling_edge(clk);
        d <= "1010";    -- A
        ce <= '1';
        
        wait until rising_edge(clk);
        wait for 1 ns;
        assert q = "1010"
            report "Register did not load data when ce = '1'"
            severity error;
            
        -- Disable clcok enable; q should hold its previous value 
        wait until falling_edge(clk);
        d <= "0101";    -- 5
        ce <= '0';
        
        wait until rising_edge(clk);
        wait for 1 ns;
        assert q = "1010"
            report "Register did not hold its value when ce = '0'"
            severity error;
        
        -- Reset is synchronous: q clears on rising edge 
        wait until falling_edge(clk);
        rst <= '1';
        ce <= '1';
        d  <= "1111";   -- F
        
        wait until rising_edge(clk);
        wait for 1 ns;
        assert q = "0000"
            report "Synchronous reset failed or did not take priority over ce"
            severity error;
                    
        -- Release reset and verify loading works again. 
        wait until falling_edge(clk);
        rst <= '0';
        d <= "0011";    -- 3
        ce <= '1';
        
        wait until rising_edge(clk);
        wait for 1 ns;
        assert q = "0011"
            report "Register did not load data after reset was released"
            severity error;
            
        report "All d_register tests passed" severity note;
        wait;
    end process STIM_PROC;
    
end Behavioral;



















