----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 29.12.2026 15:10:44
-- Design Name: 
-- Module Name: vending_fsm - Behavioral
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

entity vending_fsm is
    Port ( 
        clk         : in std_logic;
        rst         : in std_logic;
        coin        : in std_logic_vector(1 downto 0);     -- 0: none, 1: +5, 2: +10
        dispense    : out std_logic;
        chg_5       : out std_logic);
end vending_fsm;

architecture Behavioral of vending_fsm is
    
    type state_t is (IDLE, SUM_5, SUM_10, VEND);
    signal state, next_state        : state_t;
    signal chg_reg, next_chg_reg    : std_logic;
        
begin
   SEQ_PROC : process(clk) begin 
        if rising_edge(clk) then 
            if rst = '1' then 
                state <= IDLE;
                chg_reg <= '0';
            else 
                state <= next_state;
                chg_reg <= next_chg_reg;
            end if;
        end if;
    end process SEQ_PROC;

    COMB_PROC : process(all) begin 
        next_state      <= state;
        next_chg_reg    <= '0';
        dispense        <= '0';
        chg_5           <= '0';
        
        case state is 
            when IDLE => 
                if coin = "01" then 
                    next_state <= SUM_5;
                elsif coin = "10" then 
                    next_state <= SUM_10;
                end if;
            when SUM_5 => 
                if coin = "01" then 
                    next_state <= SUM_10;
                elsif coin = "10" then 
                    next_state <= VEND;
                end if;
            when SUM_10 => 
                if coin = "01" then 
                    next_state <= VEND;
                elsif coin = "10" then 
                    next_state <= VEND;
                    next_chg_reg <= '1';
                end if;
            when VEND => 
                dispense <= '1';
                chg_5 <= chg_reg;
                next_state <= IDLE;
            when others =>   
                next_state <= IDLE;
        end case;
    end process COMB_PROC;
end Behavioral;


















