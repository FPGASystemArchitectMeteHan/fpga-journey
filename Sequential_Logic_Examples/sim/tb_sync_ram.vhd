----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 24.12.2026 14:10:43
-- Design Name: 
-- Module Name: tb_sync_ram - Behavioral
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

entity tb_sync_ram is
end tb_sync_ram;

architecture Behavioral of tb_sync_ram is
    
    constant ADDR_WIDTH : natural := 4;
    constant DATA_WIDTH : natural := 8;
    constant DEPTH      : natural := 2 ** ADDR_WIDTH;
    constant CLK_PERIOD : time    := 10 ns;
    
    type ram_model_t is array (0 to DEPTH - 1) of std_logic_vector(DATA_WIDTH - 1 downto 0);
    
    signal clk      : std_logic := '0';
    signal we       : std_logic := '0';
    signal addr     : std_logic_vector(ADDR_WIDTH - 1 downto 0) := (others => '0');
    signal din      : std_logic_vector(DATA_WIDTH - 1 downto 0) := (others => '0');
    signal dout     : std_logic_vector(DATA_WIDTH - 1 downto 0);
    signal sim_done : boolean := false;
    
begin
    
    clk_proc : process begin 
        while not sim_done loop 
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process clk_proc;

    dut : entity work.sync_ram 
        generic map(
            ADDR_WIDTH => ADDR_WIDTH,
            DATA_WIDTH => DATA_WIDTH)
        port map(
            clk => clk,
            we => we,
            addr => addr,
            din => din, 
            dout => dout);
            
    stim_proc : process 
        variable mem_model : ram_model_t := (others => (others => '0'));
        variable v_addr : natural;
        variable v_data : std_logic_vector(DATA_WIDTH - 1 downto 0);
        
        ---------------------------------------------------------------------------------------------
        -- Write Section 
        procedure write_word (
            constant a_val : in natural;
            constant d_val : in std_logic_vector(DATA_WIDTH - 1 downto 0);
            variable model : inout ram_model_t
        ) is begin 
            wait until falling_edge(clk);
            we <= '1';
            addr <= std_logic_vector(TO_UNSIGNED(a_val, ADDR_WIDTH));
            din <= d_val;
            
            wait until rising_edge(clk);
            model(a_val) := d_val;
            wait for 1 ns;
        end procedure write_word;
        
        ----------------------------------------------------------------------------------------------
        -- Read Section 
        procedure check_read(
            constant a_val : in natural;
            variable model : inout ram_model_t
        ) is 
            variable exp_data : std_logic_vector(DATA_WIDTH - 1 downto 0);
        begin 
            wait until falling_edge(clk);
            we <= '0';
            addr <= std_logic_vector(TO_UNSIGNED(a_val, ADDR_WIDTH));
            exp_data := model(a_val);
            
            wait until rising_edge(clk);
            wait for 1 ns;
            
            assert dout = exp_data
                report "FAIL at " & time'image(now) & 
                        " addr=" & integer'image(a_val) & 
                        " expected=" & integer'image(TO_INTEGER(unsigned(exp_data))) & 
                        " got=" & integer'image(TO_INTEGER(unsigned(dout)))
                severity error; 
        end procedure check_read;
    begin 
    
        -- 1. Fill all 16 addresses with deterministic patterns 
        for i in 0 to DEPTH - 1 loop 
            v_data := std_logic_vector(TO_UNSIGNED((i * 17 + 5) mod 256, DATA_WIDTH));
            write_word(i, v_data, mem_model);
        end loop;        
        
        -- 2. Verify every address 
        for i in 0 to DEPTH - 1 loop 
            check_read(i, mem_model);
        end loop;
        
        -- 3. Overwrite even addresses and verify again 
        for i in 0 to DEPTH - 1 loop 
            if (i mod 2) = 0 then 
                v_addr := i;
                v_data := std_logic_vector(to_unsigned(255 - i, DATA_WIDTH));
                write_word(v_addr, v_data, mem_model);
            end if;
        end loop;
        
        for i in 0 to DEPTH - 1 loop 
            check_read(i, mem_model);
        end loop;
        
        report "PASS: All synh_ram read/write checks succeeded." severity note;
        sim_done <= true;
        wait;
    end process stim_proc;
end Behavioral;