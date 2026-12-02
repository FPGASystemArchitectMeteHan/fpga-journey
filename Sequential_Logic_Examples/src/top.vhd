----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 02.12.2026 13:21:51
-- Design Name: 
-- Module Name: top - Behavioral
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
--  Sequential Logic must include a clock.
--  We need to create a timer.  
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.all;    -- Used for mathematical and operational expression on the std_logic_vector.
use ieee.std_logic_arith.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity top is
    generic(
        c_clkfreq : integer := 100_000_000);
    Port ( 
        clk     : in std_logic;             -- Sequential Logic must include a clock.
        sw      : in std_logic_vector(1 downto 0);
        counter : out std_logic_vector(7 downto 0));
end top;

architecture Behavioral of top is

    constant c_timer2seclim     : integer := c_clkfreq * 2;
    constant c_timer1seclim     : integer := c_clkfreq;
    constant c_timer500mslim    : integer := c_clkfreq / 2;
    constant c_timer250mslim    : integer := c_clkfreq / 4;
    signal   timer              : integer range 0 to c_timer2seclim := 0;
    signal   timerlim           : integer range 0 to c_timer2seclim := 0;
    signal   counter_int         : std_logic_vector(7 downto 0) := (others => '0');
     
begin

    -- Concurrent signal Assignment 
     counter <= counter_int;
               
    -- Combinational Logic Assignment 
    timerlim <= c_timer2seclim when sw = "00" else 
                c_timer1seclim when sw = "01" else 
                c_timer500mslim when sw = "10" else 
                c_timer250mslim;
                
    process(clk) begin                  -- If we write clk in the sensitivity list, signals within the process will be a FFs. 
        if (rising_edge(clk)) then 
            -- It will be a sequential logic in here 
            if (timer >= timerlim - 1) then 
                counter_int <= counter_int + 1;
                timer <= 0;
            else 
                timer <= timer + 1;
            end if;              
        end if;
    end process;  

end Behavioral;

      







































