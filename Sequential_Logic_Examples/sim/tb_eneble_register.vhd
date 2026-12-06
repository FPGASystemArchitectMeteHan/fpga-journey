----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Enginnering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 06.12.2026 14:36:22
-- Design Name: 
-- Module Name: tb_eneble_register - Behavioral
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

entity tb_eneble_register is
end tb_eneble_register;

architecture Behavioral of tb_eneble_register is

    -- Constants 
    constant WIDTH : positive := 8;
    constant CLK_PERIOD : time := 10 ns;
    
    -- signals 
    signal clk               : std_logic := '0'; 
    signal reset_i, enable_i : std_logic := '0'; 
    signal data_in_i         : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
    signal data_out_o        : std_logic_vector(WIDTH - 1 downto 0);
       
begin

    dut : entity work.enabled_register
        generic map (WIDTH => WIDTH)
        port map (clk => clk, reset_i => reset_i, enable_i => enable_i, data_in_i => data_in_i, data_out_o => data_out_o);
        
    clk <= not clk after CLK_PERIOD / 2;
    
    stimulus: process 
        procedure tick is 
        begin 
            wait until rising_edge(clk);
            wait for 1 ns;    
        end procedure;
    begin 
        reset_i <= '1';
        tick;
        assert data_out_o = x"00" 
            report "Register reset failed"
            severity failure;
            
        reset_i <= '0';
        data_in_i <= x"A5";
        enable_i <= '1';
        tick;
        assert data_out_o = x"A5" 
            report "Register did not capture input"
            severity failure;  
        data_in_i <= x"3C";
        enable_i <= '0';
        tick;
        assert data_out_o = x"A5"
            report "Register did not hold while disabled" severity failure;
            
        data_in_i <= x"FF";
        enable_i <= '1';
        tick;
        assert data_out_o = x"FF"
            report "Register did not capture input"
            severity failure;
                
        report "enabled_register checks passed";
        wait;
    end process; 
end Behavioral;