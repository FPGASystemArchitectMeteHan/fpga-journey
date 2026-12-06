----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Negineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 06.12.2026 13:19:43
-- Design Name: 
-- Module Name: tb_count_enable - Behavioral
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

entity tb_count_enable is
--  Port ( );
end tb_count_enable;

architecture Behavioral of tb_count_enable is

  constant WIDTH        : positive := 8;
  constant CLK_PERIOD   : time := 10 ns;
  
  signal clk    : std_logic := '0';
  signal reset  : std_logic := '0';
  signal enable : std_logic := '0';
  signal count  : std_logic_vector(WIDTH - 1 downto 0);
  
begin

    -- This is the modul I want to test.
  dut: entity work.enable_counter
    generic map (WIDTH => WIDTH)
    port map (
      clk    => clk,
      reset  => reset,
      enable => enable,
      count  => count
    );
    
    -- Clock Generation 
    clk <= not clk after CLK_PERIOD / 2;
    
    stimulus: process 
        procedure tick is 
        begin 
            wait until rising_edge(clk);
            wait for 1 ns;          -- allow registered signal updates to settle
        end procedure;
    
    begin 
        -- Reset is synchronous: it takes effect on a rising clock edge
        reset <= '1';
        tick;
        assert unsigned(count) = 0 report "Reset did not clear the counter" severity failure;
        reset <= '0';
        
        -- Enable increments once per rising edge
        enable <= '1';
        tick;
        assert unsigned(count) = 1 report "Counter failed to increment to 1" severity failure;
        tick;
        assert unsigned(count) = 2 report "Counter failed to increment to 2" severity failure;
        
        -- A low enable holds the current value
        enable <= '0';
        tick;
        assert unsigned(count) = 2 report "Counter changed while disabled" severity failure;
        
        -- Resume counting and check 8-bit wrap-around (255 + 1 = 0)
        enable <= '1';
        for i in 1 to 253 loop
            tick;    
        end loop;
        assert unsigned(count) = 255 report "Counter did not reach 15" severity failure;
        tick;
        assert unsigned(count) = 0 report "Counter did not wrap around" severity failure;
        
        report "All enable_counter checks passed" severity note;
        wait;         
    end process stimulus;    
end Behavioral;
















































