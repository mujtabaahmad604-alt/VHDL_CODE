library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity custom_counter is
    Port ( clk : in STD_LOGIC;
           Q : out STD_LOGIC_VECTOR (2 downto 0));
end custom_counter;

architecture Behavioral of custom_counter is
    signal q2,q1,q0: std_logic:='0';
    signal t2,t1,t0:std_logic;
    

begin
--input
    t2<=q2 xor q1;
    t1<=q1 xor q0;
    t0<=not (q2 xor q0);
    
process (clk)
begin 
--t FF
    if (rising_edge(clk)) then
        q2<= q2 xor t2;
        q1<= q1 xor t1;
        q0<= q0 xor t0;
    end if; 
end process;

--output
Q(2)<=q2;
Q(1)<=q1;
Q(0)<=q0;


    
end Behavioral;
