----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 29.12.2026 13:32:32
-- Design Name: 
-- Module Name: traffic_light_fsm - Behavioral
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

entity traffic_light_fsm is
    Port ( 
        clk     : in std_logic;
        rst     : in std_logic;
        ped_req : in std_logic;
        light   : out std_logic_vector(2 downto 0)    --  {R, Y, G}
    );
end traffic_light_fsm;

architecture Behavioral of traffic_light_fsm is

        type state_t is (GREEN, YELLOW, RED);
        signal state, next_state : state_t := RED;
        signal cnt, next_cnt : unsigned(3 downto 0);
        
begin
    
    SEQ_PROC : process(clk) begin 
        if rising_edge(clk) then 
            if rst = '1' then 
                state <= RED;
                cnt <= (others => '0');
            else 
                state <= next_state;
                cnt <= next_cnt;
            end if;
        end if;
    end process SEQ_PROC; 
    
    COMB_PROC : process(state, cnt, ped_req) begin 
        next_state <= state;
        next_cnt <= cnt + 1;
        light <= "100";     -- RED default
        
        case state is 
            when GREEN => 
                light <= "001";
                if cnt = 3 or (ped_req = '1' and cnt >= 1) then 
                    next_state <= YELLOW;
                    next_cnt <= (others => '0'); 
                end if;
            when YELLOW => 
                light <= "010";
                if cnt = 1 then 
                    next_state <= RED;
                    next_cnt <= (others => '0');
                end if;
            when RED => 
                light <= "100";
                if cnt = 2 then 
                    next_state <= GREEN;
                    next_cnt <= (others => '0');
                end if;
        end case;
    end process COMB_PROC;

end Behavioral;