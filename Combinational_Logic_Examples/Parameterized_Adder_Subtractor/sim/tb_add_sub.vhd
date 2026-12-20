library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_add_sub is
end entity tb_add_sub;

architecture sim of tb_add_sub is

    constant WIDTH : natural := 8;

    signal a      : unsigned(WIDTH - 1 downto 0) := (others => '0');
    signal b      : unsigned(WIDTH - 1 downto 0) := (others => '0');
    signal sub    : std_logic := '0';
    signal result : unsigned(WIDTH downto 0);

    -- Helper procedure to apply one stimulus vector and check result
    procedure check_vec(
        constant a_val   : in natural;
        constant b_val   : in natural;
        constant sub_val : in std_logic;
        signal   s_a     : out unsigned(WIDTH - 1 downto 0);
        signal   s_b     : out unsigned(WIDTH - 1 downto 0);
        signal   s_sub   : out std_logic;
        signal   s_res   : in  unsigned(WIDTH downto 0)
    ) is
        variable exp_res : unsigned(WIDTH - 1 downto 0);
    begin
        s_a   <= to_unsigned(a_val, WIDTH);
        s_b   <= to_unsigned(b_val, WIDTH);
        s_sub <= sub_val;

        -- Wait for combinational propagation and delta cycles to settle
        wait for 1 ns;

        if sub_val = '1' then
            exp_res := to_unsigned(a_val, WIDTH) - to_unsigned(b_val, WIDTH);
        else
            exp_res := to_unsigned(a_val, WIDTH) + to_unsigned(b_val, WIDTH);
        end if;

        assert s_res = exp_res
            report "FAIL: sub=" & std_logic'image(sub_val) &
                   " a=" & integer'image(a_val) &
                   " b=" & integer'image(b_val) &
                   " expected=" & integer'image(to_integer(exp_res)) &
                   " got=" & integer'image(to_integer(s_res))
            severity error;
    end procedure check_vec;

begin

    -- Device Under Test (DUT)
    dut : entity work.add_sub
        generic map (
            WIDTH => WIDTH
        )
        port map (
            a      => a,
            b      => b,
            sub    => sub,
            result => result
        );

    -- Stimulus and self-check process
    stim_proc : process
        variable v_sub : std_logic;
    begin
        -- Basic addition & subtraction
        check_vec(15,  10, '0', a, b, sub, result); -- 25
        check_vec(40,  15, '1', a, b, sub, result); -- 25
        check_vec(25,  25, '1', a, b, sub, result); -- 0

        -- Unsigned addition overflow wrap-around (200 + 100 = 300 -> 44 mod 256)
        check_vec(200, 100, '0', a, b, sub, result);
        check_vec(255, 1,   '0', a, b, sub, result); -- 0 mod 256

        -- Unsigned subtraction wrap-around (10 - 25 -> 241 mod 256)
        check_vec(10,  25,  '1', a, b, sub, result);
        check_vec(0,   1,   '1', a, b, sub, result); -- 255 mod 256

        -- Alternating addition/subtraction sweep
        for i in 0 to 49 loop
            if (i mod 2) = 1 then
                v_sub := '1';
            else
                v_sub := '0';
            end if;

            check_vec(
                (i * 37 + 11) mod 256,
                (i * 73 + 29) mod 256,
                v_sub,
                a, b, sub, result
            );
        end loop;

        report "PASS: All add_sub test vectors verified." severity note;
        wait;
    end process stim_proc;

end architecture sim;