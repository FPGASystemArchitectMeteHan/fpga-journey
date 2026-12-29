----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 27.12.2026 16:52:25
-- Design Name: 
-- Module Name: seq_det_1011 - Behavioral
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

entity seq_det_1011 is
    Port (
       clk : in std_logic;
       rst : in std_logic;
       din : in std_logic;
       detected : out std_logic);
end seq_det_1011;

architecture Behavioral of seq_det_1011 is
    
    type state_t is (S0, S1, S2, S3);
    signal state, next_state : state_t;
    
begin
    
    SEQUENTIAL_PROC : process(clk) begin 
        if rising_edge(clk) then 
            if rst = '1' then 
                state <= S0;
            else 
                state <= next_state;
            end if;
        end if;
    end process SEQUENTIAL_PROC;

    COMBINATIONAL_PROC : process(state, din) begin 
        next_state <= S0;
        detected <= '0';
        
        case state is 
            when S0 => 
                if din = '1' then 
                    next_state <= S1;
                else 
                    next_state <= S0;
                end if;
            when S1 => 
                if din = '1' then 
                    next_state <= S1;
                else 
                    next_state <= S2;
                end if;
                
            when S2 => 
                if din = '1' then 
                    next_state <= S3;
                else 
                    next_state <= S0;
                end if;

            when S3 => 
                if din = '1' then 
                    detected <= '1';
                    next_state <= S1;       -- overlap: trailing '1' starts new "1"
                else 
                    next_state <= S2;
                end if;
            
        end case;
    end process COMBINATIONAL_PROC;

end Behavioral;
