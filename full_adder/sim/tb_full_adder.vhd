----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 27.11.2026 00:14:47
-- Design Name: 
-- Module Name: tb_full_adder - Behavioral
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
--  We should give an initial value for inputs, if we do not outputs will be 'U' (Uninitialized)
----------------------------------------------------------------------------------

-- Metehan GENCER 

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--use ieee.std_logic_unsigned.all;
--use ieee.std_logic_arith.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_full_adder is
end tb_full_adder;

architecture Behavioral of tb_full_adder is

    -- Inputs
    signal SW   : std_logic_vector(15 downto 0) := (others => '0');
    signal BTNL : std_logic := '0';
    
    -- Output
    signal LED  : std_logic_vector(8 downto 0); 
    
    constant N : integer := 8;

begin

    -----------------------------------------------------------------------
    -- Device Under Test 
    -----------------------------------------------------------------------
    DUT: entity work.top 
    generic map (N => N)
    port map(
        SW => SW, 
        BTNL => BTNL, 
        LED => LED);
        
    ------------------------------------------------------------------------
    -- Stimulus and checking
    ------------------------------------------------------------------------
    
    stimulus : process begin 
        
        SW <= x"0000";
        BTNL <= '0';
        
        wait for 20 ns;
        
        SW <= x"1234";
        BTNL <= '1';

        wait for 20 ns;
        
        for i in 0 to 255 loop 
            SW(7 downto 0) <= std_logic_vector(unsigned(SW(7 downto 0)) + 1);
            SW(15 downto 8) <= std_logic_vector(unsigned(SW(15 downto 8)) + 2);
            BTNL <= not BTNL;
            wait for 20 ns;
        end loop;

        for i in 0 to 255 loop 
            SW(7 downto 0) <= std_logic_vector(unsigned(SW(7 downto 0)) - 1); 
            SW(15 downto 8) <= std_logic_vector(unsigned(SW(15 downto 8)) - 2);
            BTNL <= not BTNL;
            wait for 20 ns;
        end loop;
                       
        assert false        -- Assertion-based verification, Assertion'u kesinlikle ver demek
        report "SIM DONE"
        severity failure;   -- Simulasyonu durdurur. Stops the Simulation 
        
    end process stimulus;

end Behavioral;















