library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity JK_FF is
    Port ( J : in STD_LOGIC;
           K : in STD_LOGIC;
           Q : out STD_LOGIC;
           Q_bar : out STD_LOGIC;
           clk : in STD_LOGIC);
end JK_FF;

architecture Behavioral of JK_FF is
    signal tem: std_logic :='0';
begin
   process(clk)
    begin
        if (rising_edge(clk)) then
            if( j='0' and k='0') then
                tem<=tem;
                elsif(j='1' and k='0') then
                    tem<='1';
                elsif(j='0' and k='1') then
                    tem<='0';
                else    
                    tem<= not tem;
            end if;
       end if;
       q<=tem;
       q_bar<= not tem;
    end process;
end Behavioral;
