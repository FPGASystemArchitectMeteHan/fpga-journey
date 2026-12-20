----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 20.12.2026 14:46:20
-- Design Name: 
-- Module Name: tb_shift_reg_4bit - Behavioral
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

entity tb_shift_reg_4bit is
end tb_shift_reg_4bit;

architecture Behavioral of tb_shift_reg_4bit is
    
    constant CLK_PERIOD : time := 10 ns;
    -- Signals 
    signal clk      : std_logic := '0';
    signal rst_n    : std_logic := '0';
    signal enable   : std_logic := '0';
    signal serial_i : std_logic := '0';
    signal q_out    : std_logic_vector(3 downto 0);

    signal sim_done : boolean := false;
    
begin
    
    -- Clock Generator (100 Mhz)
    clk_proc : process
    begin 
        while not sim_done loop 
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process clk_proc;

    -- Device Under Test (DUT)
    dut : entity work.shift_reg_4bit
        port map (
            clk         => clk,
            rst_n       => rst_n,
            enable      => enable,
            serial_i    => serial_i, 
            q_out       => q_out);
            
     -- Stimulus and self-checking reference model
     stim_proc : process  
        variable exp_q      : std_logic_vector(3 downto 0) := (others => '0');
        variable pattern    : std_logic_vector(7 downto 0) := "10110100";
        variable v_serial_i : std_logic;
        variable v_enable   : std_logic;
        
        -- Applies stimulus on falling_edge, waits for rising_edge + delta settle, checks q_out
        procedure step_cycle(
            constant in_rst_n   : in std_logic;
            constant in_enable  : in std_logic;
            constant in_serial  : in std_logic;
            variable ref_q      : inout std_logic_vector(3 downto 0)
        ) is 
     begin 
        wait until falling_edge(clk);
        rst_n       <= in_rst_n;
        enable      <= in_enable;
        serial_i    <= in_serial;
        
        -- Update golden reference model to match DUt's next-state logic
        if in_rst_n = '0' then
            ref_q := (others => '0');
        elsif in_enable = '1' then 
            ref_q := ref_q(2 downto 0) & in_serial;
        end if;
        
        -- Wait for active clock edge and signal/delta-cycle propagation
        wait until rising_edge(clk);
        wait for 1 ns;
        
        assert q_out = ref_q 
            report "FAIL at " & time'image(now) & 
                    " rst_n=" & std_logic'image(in_rst_n) &
                    " enable=" & std_logic'image(in_enable) & 
                    " serial_i=" & std_logic'image(in_serial) &
                    " expected=" & integer'image(TO_INTEGER(unsigned(ref_q))) & 
                    " got=" & integer'image(TO_INTEGER(unsigned(q_out)))
            severity error; 
     end procedure step_cycle;
     begin 
        -- 1. Synchronous reset check
        step_cycle('0', '1', '1', exp_q);
        step_cycle('0', '0', '1', exp_q);
        
        -- 2. Shift in 8-bit pattern with enable assert
        for i in pattern'range loop 
            v_serial_i := pattern(i);
            step_cycle('1', '1', v_serial_i, exp_q);
        end loop; 
        
        -- 3. Hold / stall check (enable = '0' must preserve q_out even as serþal_i toggles) 
        for i in 0 to 3 loop 
            v_serial_i := '1' when (i mod 2) = 0 else '0';
            step_cycle('1', '0', v_serial_i, exp_q);
        end loop;
        
        -- 4. Mixed enable & reset stress sweep 
        for i in 0 to 15 loop
            v_enable := '1' when (i mod 3) /= 0 else '0';
            v_serial_i := '1' when ((i / 2) mod 2) = 1 else '0';
            if i = 9 then 
                step_cycle('0', v_enable, v_serial_i, exp_q);   -- mid-run synchronous reset 
            else 
                step_cycle('1', v_enable, v_serial_i, exp_q);
            end if;
        end loop;        
        
        report "PASS: All shift_reg_4bit verification cycles succeeded." severity note;
        sim_done <= true;
        wait;
     end process stim_proc;       
end Behavioral;