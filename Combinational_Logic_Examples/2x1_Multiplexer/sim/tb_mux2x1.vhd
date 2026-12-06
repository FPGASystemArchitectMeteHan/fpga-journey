----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Emgineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 30.11.2026 00:41:11
-- Design Name: 
-- Module Name: tb_mux2x1 - Behavioral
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
--  This drives all three muxes with the same inputs and checks every combination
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

entity tb_mux2x1 is
end tb_mux2x1;

architecture Behavioral of tb_mux2x1 is

    signal v            : std_logic_vector(2 downto 0) := "000";       -- (s, a, b)
    signal q1, q2, q3   : std_logic;

begin

    DUT: entity work.mux2x1
        port map(
            a_i => v(1), b_i => v(2), s1_i => v(2),
            c_i => v(1), d_i => v(2), s2_i => v(2),
            e_i => v(1), f_i => v(2), s3_i => v(2),
            q1_o => q1, q2_o => q2, q3_o => q3);
            
    STIM: process 
        variable expected : std_logic;
    begin 
        for i in 0 to 7 loop 
            v <= std_logic_vector(TO_UNSIGNED(i, 3));
            wait for 10 ns;
            
            if v(2) = '1' then 
                expected := v(1);
            else
                expected := v(0);
            end if;
            
            assert q1 = expected report "q1 wrong, i = " & integer'image(i) severity error;
            assert q2 = expected report "q2 wrong, i = " & integer'image(i) severity error;
            assert q3 = expected report "q3 wrong, i = " & integer'image(i) severity error;
        end loop;
        
        report "Test finished";
        wait;
    end process STIM; 
end Behavioral;






















