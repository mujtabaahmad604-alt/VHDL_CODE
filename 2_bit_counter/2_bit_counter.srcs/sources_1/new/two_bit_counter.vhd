library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity three_BIT_counter is
    Port ( clk : in STD_LOGIC;
           Q0 : out STD_LOGIC;
           Q1 : out STD_LOGIC);
end two_BIT_counter;

architecture Behavioral of three_BIT_counter is

signal q_int0: std_logic ;
signal q_int1: std_logic;
signal q_int2: std_logic;


begin
    ff0: entity work.JK_FF 
        port map (
            j=>'1',
            k=>'1',
            clk=>clk,
            q=> q_int0,
            q_bar=>open);
            
    ff1: entity work.JK_FF
        port map(
            j=>'1',
            k=>'1',
            clk=> q_int0,
            q=> q_int1,
            q_bar=> open); 
      ff2: entity work.JK_FF
        port map(
            j=>'1',
            k=>'1',
            clk=> q_int1,
            q=> q_int2,
            q_bar=> open);   
     q0<= q_int1;
     q1<=q_int2;         
            
            
            
end Behavioral;



