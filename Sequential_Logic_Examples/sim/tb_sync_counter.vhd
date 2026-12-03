----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 03.12.2026 14:36:25
-- Design Name: 
-- Module Name: tb_sync_counter - Behavioral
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

entity tb_sync_counter is
end tb_sync_counter;

architecture Behavioral of tb_sync_counter is

    -- Constants 
    constant WIDTH      : natural := 8;
    constant CLK_PERIOD : time := 10 ns;

    -- Signals 
    signal clk      : std_logic := '0';
    signal rst_n    : std_logic := '0';
    signal en       : std_logic := '0';
    signal count    : std_logic_vector(WIDTH - 1 downto 0);
    
    signal sim_done : boolean := false; 
    
begin

    -- Clock generator 
    clk <= not clk after CLK_PERIOD / 2 when not sim_done else '0';
    
    -- Device Under Test 
    dut : entity work.sync_counter 
        generic map (
            WIDTH => WIDTH
        )
        port map (
            clk => clk,
            rst_n => rst_n,
            en => en,
            count => count
        );
        
        -- Stimulus and self-check process 
        stim_proc : process 
        begin 
            -- Apply synchronous reset 
            rst_n   <= '0';
            en      <= '1';
            wait until rising_edge(clk);
            wait for 1 ns;
            assert count = x"00"
                report "FAIL: Counter did not clear on synchronous reset"
                severity error;
                
            -- Release reset and count 5 cycles 
            rst_n <= '1';
            for i in 1 to 5 loop 
                wait until rising_edge(clk);
                wait for 1 ns;
                assert unsigned(count) = TO_UNSIGNED(i, WIDTH)
                    report "FAIL: Expected count " & integer'image(i) & " got " & integer'image(TO_INTEGER(unsigned(count)))
                    severity error;
            end loop;
            
            -- Hold value when en = '0'
            en <= '0';
            wait until rising_edge(clk);
            wait for 1 ns;
            assert count = x"05"
                report "FAIL: Counter changed while en = 0"
                severity error;
                
           -- Re-enable and verify 8-bit wrap-around (255 -> 0)
           en <= '1';
           for i in 6 to 256 loop
                wait until rising_edge(clk);               
           end loop;
           wait for 1 ns;
           assert count = x"00"
                report "FAIL: Counter did not wrap around to 0x00 after 255"
                severity error;
                
           report "PASS: All sync_counter checks succeeded." severity note;
           sim_done <= true;
           wait;
        end process stim_proc;
end Behavioral;