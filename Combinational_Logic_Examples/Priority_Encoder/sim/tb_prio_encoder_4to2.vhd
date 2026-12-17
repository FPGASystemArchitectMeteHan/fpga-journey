----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineeirng
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 16.12.2026 15:40:38
-- Design Name: 
-- Module Name: tb_prio_encoder_4to2 - Behavioral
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

entity tb_prio_encoder_4to2 is
end tb_prio_encoder_4to2;

architecture Behavioral of tb_prio_encoder_4to2 is
    
    signal req      : std_logic_vector(3 downto 0) := (others => '0');
    signal code     : std_logic_vector(0 to 1);
    signal valid    : std_logic;

begin
    
    -- Device Under Test (DUT)
    dut : entity work.prio_encoder_4to2
        port map(
            req => req,
            code => code,
            valid => valid);
    
    -- Stimulus and self-checking process
    stim_proc : process
        variable expected_code : std_logic_vector(1 downto 0);
        variable expected_valid : std_logic;
    begin 
        for i in 0 to 15 loop
            req <= std_logic_vector(TO_UNSIGNED(i, 4));
            wait for 1 ns;
            
            -- Reference model (highest index wins)
            expected_valid := '1';
            if req(3) = '1' then 
                expected_code := "11";
            elsif req(2) = '1' then 
                expected_code := "10";
            elsif req(1) = '1' then 
                expected_code := "01";
            elsif req(0) = '1' then 
                expected_code := "00";
            else 
                expected_valid := '0';
                expected_code := "00";
            end if;   
            
            assert (code = expected_code) and (valid = expected_valid) 
                report "FAIL: req=" & integer'image(i) &
                        " expected valid=" & std_logic'image(expected_valid) &
                        " code=" & integer'image(TO_INTEGER(unsigned(expected_code))) &
                        " | got valid=" & std_logic'image(valid) &
                        " code=" & integer'image(to_integer(unsigned(code)))
                severity error;
        end loop;
        
        report "PASS: All 16 prio_encoder_4to2 vectors verified." severity note; 
        wait;
    end process stim_proc;

end Behavioral;




































