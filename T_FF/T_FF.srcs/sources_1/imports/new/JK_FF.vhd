library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity T_FF is
    Port ( t: in STD_LOGIC;
           Q : out STD_LOGIC;
           Q_bar : out STD_LOGIC;
           clk : in STD_LOGIC);
end T_FF;

architecture Behavioral of T_FF is
    signal tem: std_logic :='0';
begin
   process(clk)
    begin
     if rising_edge(clk) then
            if T = '0' then
                tem <= tem;
            else
                tem <= not tem;
            end if;
        end if;
       q<=tem;
       q_bar<= not tem;
    end process;
end Behavioral;
