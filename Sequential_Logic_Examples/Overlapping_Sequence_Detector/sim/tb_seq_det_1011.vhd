----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 29.12.2026 13:05:11
-- Design Name: 
-- Module Name: tb_seq_det_1011 - Behavioral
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

entity tb_seq_det_1011 is
end tb_seq_det_1011;

architecture Behavioral of tb_seq_det_1011 is

    signal clk      : std_logic := '0';
    signal rst      : std_logic := '1';
    signal din      : std_logic := '0';
    signal detected : std_logic;
    signal done     : boolean := false;
    shared variable errors : integer := 0;

begin
    
    dut : entity work.seq_det_1011
        port map (
            clk => clk, 
            rst => rst, 
            din => din, 
            detected => detected);
            
    -- Clock Generation 
    clk <= not clk after 5 ns when not done else '0';
    
    process 
        procedure send_bit(constant b : std_logic; constant exp_det : std_logic) is 
        begin 
             din <= b;
             wait for 1 ns; -- allow Mealy combinational output to settle 
             if detected /= exp_det then 
                report "ERROR: din=" & std_logic'image(b) & 
                        " detected=" & std_logic'image(detected) &
                        " expected=" & std_logic'image(exp_det)
                    severity error;
                errors := errors + 1;
             end if;
             wait until rising_edge(clk);
             wait for 1 ns;
        end procedure;
    begin 
        rst <= '1';
        din <= '0';
        wait for 20 ns;
        rst <= '0';
        wait for 1 ns;
        
        -- Stream: 1, 0, 1, 1 (match #1), 0, 1, 1 (match #2), 0
        send_bit('1', '0');
        send_bit('0', '0');
        send_bit('1', '0');
        send_bit('1', '1');
        send_bit('0', '0');
        send_bit('1', '0');
        send_bit('1', '1');
        send_bit('0', '0');
        
        if errors = 0 then 
            report "PASS: tb_seq_det_1011" severity note;
        else 
            report "FAIL: tb_det_1011 with " & integer'image(errors) & " errors" severity failure;
        end if;
        
        done <= true;
        wait;
        
    end process;     

end Behavioral;

























