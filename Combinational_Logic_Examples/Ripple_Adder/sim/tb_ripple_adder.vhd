----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER
-- 
-- Create Date: 01.12.2026 15:06:19
-- Design Name: 
-- Module Name: tb_ripple_adder - Behavioral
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
--      Self-checking testbench for ripple adder (and so for full_adder and half adder)
-- 
--      Tries every input combination of the 4-bit adder (16 x 16 x 2 = 512 vectors)
--      and compares {carry_o, suo} with a_i + b_i + carry_i.

--      "TEST PASSED" appears in the Tcl Console when every check is OK.
--      The test takes 512 ns, inside Vivado's default 100 ns simulation run. 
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

entity tb_ripple_adder is
--  Port ( );
end tb_ripple_adder;

architecture Behavioral of tb_ripple_adder is
    
    -- Constants 
    constant WIDTH : positive := 4;
    constant STEP : time  := 1 ns;  -- time given to the adder per test vector 
    
    -- Signals 
    -- Inputs 
    signal a_i : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
    signal b_i : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
    signal carry_i : std_logic := '1';
    
    -- Outputs 
    signal sum_o : std_logic_vector(WIDTH - 1 downto 0);
    signal carry_o : std_logic;
    
begin

    dut: entity work.ripple_adder 
        port map(
            a_i => a_i,
            b_i => b_i,
            carry_i => carry_i,
            sum_o => sum_o,
            carry_o => carry_o);
            
    --------------------------------------------------------------------------------
    -- Stimulus and checking 
    --------------------------------------------------------------------------------
    stimulus: process 
        
        variable got        : std_logic_vector(WIDTH downto 0);
        variable expected   : std_logic_vector(WIDTH downto 0);
        variable vectors    : natural := 0;
        variable errors     : natural := 0;
        
    begin 
        for a in 0 to 2**WIDTH - 1 loop
            for b in 0 to 2**WIDTH - 1 loop 
                for c in 0 to 1 loop 
                    
                    a_i <= std_logic_vector(TO_UNSIGNED(a, WIDTH)); 
                    b_i <= std_logic_vector(TO_UNSIGNED(b, WIDTH));
                    if c = 1 then 
                        carry_i <= '1';
                    else 
                        carry_i <= '0';
                    end if;
                    wait for STEP; 
                    
                    got := carry_o & sum_o;
                    expected := std_logic_vector(TO_UNSIGNED(a + b + c, WIDTH +1));
                    vectors := vectors + 1;
                    
                    if got /= expected then 
                        errors := errors + 1;
                        report "FAIL - " & integer'image(a) & " + " & integer'image(b) &
                                " + " & integer'image(c) &
                                ": ecpected " & integer'image(a + b + c) & 
                                ", got " & integer'image(to_integer(unsigned(got)))
                            severity error;
                    end if;
                end loop;      
            end loop;
        end loop;
        
        if errors = 0 then 
            report "TEST PASSED: " & integer'image(vectors) & " vectors" severity note;
        else 
            report "TEST FAILED: " & integer'image(errors) & " mismatch(es)" severity failure;
        end if;
        wait;
        
    end process stimulus;
end Behavioral;



















































