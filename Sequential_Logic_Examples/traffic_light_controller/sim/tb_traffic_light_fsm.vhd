----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 29.12.2026 14:28:02
-- Design Name: 
-- Module Name: tb_traffic_light_fsm - Behavioral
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

entity tb_traffic_light_fsm is
end tb_traffic_light_fsm;

architecture Behavioral of tb_traffic_light_fsm is

    signal clk        : std_logic := '0';  
    signal rst        : std_logic := '0';
    signal ped_req    : std_logic := '0';
    signal light      : std_logic_vector(2 downto 0);
    signal done       : boolean := false;
    shared variable errors : integer := 0;

begin
    
    dut : entity work.traffic_light_fsm
        port map (
          clk => clk,
          rst => rst, 
          ped_req => ped_req,
          light => light); 
   
    clk <= not clk after 5 ns when not done else '0';
    
    process 
        procedure check_cycles(constant n : integer; constant exp_light : std_logic_vector(2 downto 0)) is 
        begin 
            for i in 1 to n loop 
                wait for 1 ns;
                if light /= exp_light then 
                    report "ERROR: light=" & std_logic'image(light(2)) & std_logic'image(light(1)) & std_logic'image(light(0))
                    severity error;
                    errors := errors + 1;
                end if;
                wait until rising_edge(clk);
            end loop;
        end procedure;
    begin 
        
        rst     <= '1';
        ped_req <= '0';
        wait for 20 ns;
        rst     <= '0';
        
        -- RED (3) -> GREEN (4) -> YELLOW (2) -> RED (3)
        check_cycles(3, "100");
        check_cycles(4, "001");
        check_cycles(2, "010");
        check_cycles(3, "100");
        
        -- Enter GREEN, assert ped_req after 1 cycle -> early transition to YELLOW
        wait for 1 ns;
        if light /= "001" then 
            errors := errors + 1;
        end if;
        wait until rising_edge(clk);
        ped_req <= '1';
        wait until rising_edge(clk);
        ped_req <= '0';
        check_cycles(2, "010");
        
        if errors = 0 then 
            report "PASS: tb_traffic_light_fsm" severity note;
        else 
            report "FAIL: tb_traffic_light_fsm with " & integer'image(errors) & " errors" severity failure;
        end if;
        
        done <= true;
        wait;
    end process;
    
end Behavioral;





































