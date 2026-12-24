library ieee;
use ieee.std_logic_1164.all;

entity seq_det_101 is
    port (
        clk   : in  std_logic;
        rst_n : in  std_logic;
        din   : in  std_logic;
        found : out std_logic
    );
end entity seq_det_101;

architecture rtl of seq_det_101 is
    type state_type is (S_IDLE, S_1, S_10);
    signal state : state_type := S_IDLE;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                state <= S_IDLE;
                found <= '0';
            else
                found <= '0';
                case state is
                    when S_IDLE =>
                        if din = '1' then
                            state <= S_1;
                        end if;

                    when S_1 =>
                        if din = '0' then
                            state <= S_10;
                        end if;

                    when S_10 =>
                        if din = '1' then
                            found <= '1';
                            state <= S_1; -- Overlapping detection
                        else
                            state <= S_IDLE;
                        end if;
                end case;
            end if;
        end if;
    end process;
end architecture rtl;