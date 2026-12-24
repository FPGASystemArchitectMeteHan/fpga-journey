----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 24.12.2026 13:32:08
-- Design Name: 
-- Module Name: tb_sync_ram_basic - Behavioral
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

entity tb_sync_ram_basic is
end tb_sync_ram_basic;

architecture Behavioral of tb_sync_ram_basic is

    -- Constants 
    constant ADDR_WIDTH : natural := 4;
    constant DATA_WIDTH : natural := 8;
    constant CLK_PERIOD : time := 10 ns;
    
    -- Signals (PORTS)
    signal clk      : std_logic := '0';
    signal we       : std_logic := '0';
    signal addr     : std_logic_vector(ADDR_WIDTH - 1 downto 0) := (others => '0');
    signal din      : std_logic_vector(DATA_WIDTH - 1 downto 0) := (others => '0');
    signal dout     : std_logic_vector(DATA_WIDTH - 1 downto 0);
    signal sim_done : boolean := false;
    
begin

    clk_proc : process begin 
        while not sim_done loop 
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process clk_proc;
    
    dut : entity work.sync_ram
        generic map(
            ADDR_WIDTH => ADDR_WIDTH,
            DATA_WIDTH => DATA_WIDTH)
        port map(
            clk  => clk, 
            we   => we,
            addr => addr,
            din  => din,
            dout => dout);
   
    stim_proc : process 
        procedure tick is begin 
            wait until rising_edge(clk);
            wait for 1 ns;
        end procedure;
    begin
        -- Write to addresses 0, 1, 2
        wait until falling_edge(clk);
        we <= '1';
        addr <= std_logic_vector(TO_UNSIGNED(0, ADDR_WIDTH));
        din <= x"A5";
        
        wait until falling_edge(clk);
        addr <= std_logic_vector(TO_UNSIGNED(1, ADDR_WIDTH));
        din <= x"5A";
        
        wait until falling_edge(clk);
        addr <= std_logic_vector(TO_UNSIGNED(2, ADDR_WIDTH));
        din <= x"3C";
        
        -- Switch to read mode and inspect dout after rising_edge 
        wait until falling_edge(clk);
        we <= '0';
        addr <= std_logic_vector(TO_UNSIGNED(0, ADDR_WIDTH));

        wait until falling_edge(clk);
        addr <= std_logic_vector(TO_UNSIGNED(1, ADDR_WIDTH));

        wait until falling_edge(clk);
        addr <= std_logic_vector(TO_UNSIGNED(2, ADDR_WIDTH));

        tick;
        
        report "BASIC RAM stimulus complete." severity note;
        sim_done <= true;
        wait;
    end process stim_proc;
end Behavioral;


































