----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering  
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 23.12.2026 12:42:05
-- Design Name: 
-- Module Name: sync_ram - Behavioral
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

entity sync_ram is
    generic (
        ADDR_WIDTH : natural := 4;
        DATA_WIDTH : natural := 8);
    Port ( 
        clk     : in std_logic;
        we      : in std_logic;
        addr    : in std_logic_vector(ADDR_WIDTH - 1 downto 0);
        din     : in std_logic_vector(DATA_WIDTH - 1 downto 0);
        dout    : out std_logic_vector(DATA_WIDTH - 1 downto 0));
end sync_ram;

architecture Behavioral of sync_ram is
    type mem_type is array (0 to (2 ** ADDR_WIDTH - 1)) of std_logic_vector(DATA_WIDTH - 1 downto 0);
    signal mem : mem_type := (others => (others => '0'));
begin
    process(clk) begin 
        if (clk'event and clk = '1') then 
            if we = '1' then 
                mem(TO_INTEGER(unsigned(addr))) <= din;
            end if;        
            dout <= mem(TO_INTEGER(unsigned(addr)));
        end if;
    end process;
end Behavioral;