library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity SR_FF is
    Port ( S : in STD_LOGIC;
           clk : in STD_LOGIC;
           R : in STD_LOGIC;
           Q : out STD_LOGIC;
           Q_bar : out STD_LOGIC);
end SR_FF;
architecture Behavioral of SR_FF is
  signal tem: std_logic :='0';
begin
    process(clk)
    begin
        if (rising_edge (clk)) then
            if (s='0' and r='0') then
                tem<=tem;
                elsif (s='1' and r='0') then
                    tem<= '1';
                elsif (s='0' and r='1') then
                    tem<= '0'; 
                else
                    tem <= 'X';
            end if;
         end if;
         q<= tem;
         q_bar<= not tem;
     end process;

end Behavioral;
