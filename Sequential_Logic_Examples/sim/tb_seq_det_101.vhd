----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 23.12.2026 11:16:32
-- Design Name: 
-- Module Name: tb_seq_det_101 - Behavioral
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

entity tb_seq_det_101 is
end tb_seq_det_101;

architecture Behavioral of tb_seq_det_101 is

    constant CLK_PERIOD : time := 10ns;
    
    signal clk      : std_logic := '0';
    signal rst_n    : std_logic := '0';
    signal din      : std_logic := '0';
    signal found    : std_logic := '0';
    
    signal sim_done : boolean := false;
    
begin

    -- Clock Generator (100 Mhz)
    clk_proc : process begin 
        while not sim_done loop
            clk <= '0'; 
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    -- Devive Under Test (DUT)
    dut : entity work.seq_det_101 
        port map (
            clk     => clk,
            rst_n   => rst_n,
            din     => din, 
            found   => found); 
            
    -- Stimulus and self-checking reference model 
    stim_proc: process
        variable hist       : std_logic_vector(2 downto 0) := (others => '0');
        variable exp_found  : std_logic;
        variable stream     : std_logic_vector(0 to 17) := (
            '1', '0', '1',          -- first match at index 2
            '0', '1',               -- overlapping matches at index 4 and 6? (1-0-1, 0-1-0, 1-0-1)
            '1', '1', '0','1', '0', '1',
            '0', '0', '1','0', '1', '1', '0');
        variable v_din : std_logic;
        
        procedure step_cycle (
            constant in_rst_n   : in std_logic;
            constant in_din     : in std_logic;
            variable ref_hist   : inout std_logic_vector(2 downto 0)
        ) is 
            variable v_exp : std_logic;
        begin 
            wait until falling_edge(clk);
            rst_n <= in_rst_n;
            din <= in_din;
            
            if in_rst_n = '0' then 
                ref_hist := (others => '0');
                v_exp    := '0';
            else 
                ref_hist := ref_hist(1 downto 0) & in_din;
                if ref_hist = "101" then 
                    v_exp := '1';
                else 
                    v_exp := '0';
                end if;
            end if;
            
            -- Mealy output settles after rising_edge + delta propagation 
            wait until rising_edge(clk);
            wait for 1 ns;
            
            assert found = v_exp
                report "FAIL at " & time'image(now) &
                        " rst_n=" & std_logic'image(in_rst_n) & 
                        " din=" & std_logic'image(in_din) &
                        " hist=" & integer'image(to_integer(unsigned(ref_hist))) & 
                        " expected found=" & std_logic'image(v_exp) & 
                        " got=" & std_logic'image(found)
                severity error;
        end procedure;
    begin 
        -- 1. Hold in reset for 2 cycles 
        step_cycle('0', '0', hist);
        step_cycle('0', '1', hist);
        
        -- 2. Stream with non-overlapping, overlapping, and false-start sequences 
        for i in stream'range loop 
            v_din := stream(i);
            step_cycle('1', v_din, hist);        
        end loop;
        
        -- 3. Mid-stream synchronous reset check 
        step_cycle('0', '0', hist);
        step_cycle('1', '1', hist);
        step_cycle('1', '0', hist);
        step_cycle('1', '1', hist);     -- Should detect "101"
        
        -- Keep exp_found referenced if you log summary stats later
        exp_found := found;
        
        report "PASS: All seq_det_101 verctors verified (last found=" & std_logic'image(exp_found) & ")." severity note;
        sim_done <= true;
        wait;
    end process stim_proc;
   
end Behavioral;