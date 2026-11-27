----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.10.2026 15:38:21
-- Design Name: 
-- Module Name: JK_TB - Behavioral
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

entity JK_TB is
--  Port ( );
end JK_TB;


architecture Behavioral of JK_TB is
    signal J     : STD_LOGIC := '0';
    signal K     : STD_LOGIC := '0';
    signal clk   : STD_LOGIC := '0';
    signal Q     : STD_LOGIC;
    signal Q_bar : STD_LOGIC;
begin   
    dut: entity work.JK_FF
        port map(
        J=>J,
        k=>k,
        clk=>clk,
        q=>q,
        q_bar=>q_bar);
    clk<= not clk after 12.5 ns;
    
    stimulus: process
    begin
    
    --hold
    j<= '0';
    k<='0';
    wait for 50ns;
        
     j<= '1';
    k<='0';
    wait for 50ns;
  
    
     j<= '0';
    k<='1';
    wait for 50ns;
    
  
     j<= '1';
    k<='1';
    wait for 50ns;
    
    
    
    end process;
        
            

end Behavioral;