library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity JK_FF is
--  Port ( );
end JK_FF;

architecture Behavioral of JK_FF is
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
        
            

end Behavioral;
