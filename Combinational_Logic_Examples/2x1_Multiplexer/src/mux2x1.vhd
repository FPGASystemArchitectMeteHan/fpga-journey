----------------------------------------------------------------------------------
-- Company: EmbeddedTech Solutions -- Great Engineering 
-- Engineer: Metehan GENCER 
-- 
-- Create Date: 30.11.2026 00:40:19
-- Design Name: 
-- Module Name: mux2x1 - Behavioral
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
--  Inputs gived the switches and outputs gives LEDs in the Nexys A100T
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

entity mux2x1 is
    Port ( 
      a_i   : in std_logic;  
      b_i   : in std_logic;  
      s1_i  : in std_logic;
      c_i   : in std_logic;  
      d_i   : in std_logic;  
      s2_i  : in std_logic;
      e_i   : in std_logic;  
      f_i   : in std_logic;  
      s3_i  : in std_logic;
      q1_o  : out std_logic;
      q2_o  : out std_logic;
      q3_o  : out std_logic);
end mux2x1;

architecture Behavioral of mux2x1 is

    signal temp1 : std_logic := '0';
    signal temp2 : std_logic := '0';
    
begin
   
    ------------------------------------------------------------------------------
    -- Gate Level Repreneantation -> Gate Level Combinational Design
    ------------------------------------------------------------------------------
    temp1 <= not(a_i and s1_i);
    temp2 <= not((not s1_i) and b_i);
    q1_o  <= not(temp1 and temp2);
    -- q1_o <= not ( (not (a_i and s1_i)) and (not (b_i and not s1_i )));       
    -------------------------------------------------------------------------------
    
    -------------------------------------------------------------------------------
    -- Concurrent Assignment Combinational Design -> When - Else 
    -------------------------------------------------------------------------------
    q2_o <= c_i when s2_i = '1' else 
            d_i;
            
    -------------------------------------------------------------------------------
    -- Process Combinational Design -> If - Else 
    -------------------------------------------------------------------------------
    P_LABEL : process(s3_i, e_i, f_i) begin 
        
        if(s3_i = '1') then 
            q3_o <= e_i;
        else 
            q3_o <= f_i;
        end if;
        
    end process P_LABEL;        
     
end Behavioral;
-- Metehan GENCER













