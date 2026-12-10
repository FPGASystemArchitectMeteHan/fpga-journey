----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 10.12.2026 14:44:55
-- Design Name: 
-- Module Name: tb_shift_register_new - Behavioral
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

entity tb_shift_register_new is
end tb_shift_register_new;

architecture Behavioral of tb_shift_register_new is
    
    constant WIDTH : positive := 4;
    signal clk          : std_logic := '0';
    signal reset_i      : std_logic := '0';     
    signal enable_i     : std_logic := '0';   
    signal serial_in    : std_logic := '0'; 
     
    signal parallel_out : std_logic_vector(WIDTH - 1 downto 0);

begin
    
    dut : entity work.shift_register_new
        generic map (
            WIDTH => WIDTH)
        port map (
            clk          => clk,          
            reset_i      => reset_i,
            enable_i     => enable_i,
            serial_in    => serial_in,
            parallel_out => parallel_out);

    
    -- Clock Generation 
    clk <= not clk after 5 ns;
    
    process
        procedure tick is 
        begin 
            wait until rising_edge(clk);
            wait for 1 ns;
        end procedure;
     begin 
        reset_i <= '1';
        tick;
        assert parallel_out = "0000"
            report "Shift register reset failed"
            severity failure;
            
        reset_i <= '0';
        enable_i <= '1';
        serial_in <= '1';
        tick;
        assert parallel_out = "0001" 
            report "First shift failed"
            severity failure;
            
       serial_in <= '0';
       tick;
       assert parallel_out = "0010" 
            report "Second shift failed"
            severity failure;
            
      serial_in <= '1';
      tick;
      serial_in <= '1';
      tick;
      serial_in <= '1';
      tick;
      serial_in <= '1';
     
      tick;
      assert parallel_out = "0101"
            report "Third shift failed"
            severity failure;
            
      report "shift_register checks passed"
        severity note;
        wait;
                
    end process;
end Behavioral;










