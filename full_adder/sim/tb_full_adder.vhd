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
-- 
----------------------------------------------------------------------------------

-- Metehan GENCER 

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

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
        
        wait for 10 ns; 
        
        SW(7 downto 0) <= "10101010";  -- 170 
        SW(15 downto 8) <= "11111111"; -- 255 = 425
        BTNL <= '1';
        wait for 10 ns;
        BTNL <= '0';

        SW(7 downto 0) <= x"AA";
        SW(15 downto 8) <= x"BB";       -- = 357
        wait for 10 ns;
        
        SW(7 downto 0) <= x"CC";        -- 204
        SW(15 downto 8) <= x"DD";       -- 221 =  425 
        wait for 10 ns;

        SW(7 downto 0) <= x"FF";        -- 204
        SW(15 downto 8) <= x"FF";       -- 221 =  425
        BTNL <= '1'; 
        wait for 10 ns;
                
        assert false
        report "SIM DONE"
        severity note;
        wait;
        
    end process stimulus;

end Behavioral;




























