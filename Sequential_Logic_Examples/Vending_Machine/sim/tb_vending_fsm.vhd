library ieee;
use ieee.std_logic_1164.all;

entity tb_vending_fsm is
end entity tb_vending_fsm;

architecture sim of tb_vending_fsm is
    signal clk      : std_logic := '0';
    signal rst      : std_logic := '1';
    signal coin     : std_logic_vector(1 downto 0) := "00";
    signal dispense : std_logic;
    signal chg_5    : std_logic;
    signal done     : boolean := false;
    shared variable errors : integer := 0;
begin
    dut : entity work.vending_fsm
        port map (
            clk      => clk,
            rst      => rst,
            coin     => coin,
            dispense => dispense,
            chg_5    => chg_5
        );

    clk <= not clk after 5 ns when not done else '0';

    process
        procedure insert_coin(constant c : std_logic_vector(1 downto 0)) is
        begin
            wait until rising_edge(clk);
            coin <= c;
            wait until rising_edge(clk);
            wait for 1 ns;
            coin <= "00";
        end procedure;

        procedure expect_vend(constant exp_chg : std_logic) is
        begin
            wait for 1 ns;
            if dispense /= '1' or chg_5 /= exp_chg then
                report "ERROR: dispense=" & std_logic'image(dispense) &
                       " chg_5=" & std_logic'image(chg_5) &
                       " expected chg_5=" & std_logic'image(exp_chg)
                    severity error;
                errors := errors + 1;
            end if;
            wait until rising_edge(clk);
            wait for 1 ns;
        end procedure;
    begin
        rst  <= '1';
        coin <= "00";
        wait for 20 ns;
        rst <= '0';

        -- Case 1: 5 + 10 = 15 (no change)
        insert_coin("01");
        insert_coin("10");
        expect_vend('0');

        -- Case 2: 10 + 10 = 20 (change = 5)
        insert_coin("10");
        insert_coin("10");
        expect_vend('1');

        if errors = 0 then
            report "PASS: tb_vending_fsm" severity note;
        else
            report "FAIL: tb_vending_fsm with " & integer'image(errors) & " errors" severity failure;
        end if;

        done <= true;
        wait;
    end process;
end architecture sim;