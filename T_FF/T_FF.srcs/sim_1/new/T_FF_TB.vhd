
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity T_FF_TB is
end T_FF_TB;

architecture Behavioral of T_FF_TB is

    signal T     : STD_LOGIC := '0';
    signal clk   : STD_LOGIC := '0';
    signal Q     : STD_LOGIC;
    signal Q_bar : STD_LOGIC;

begin

    -- Instantiate the T Flip-Flop
    uut: entity work.T_FF
        port map (
            T     => T,
            clk   => clk,
            Q     => Q,
            Q_bar => Q_bar
        );

    -- Clock generation: 10 ns period
    clk_process: process
    begin
        while true loop
            clk <= '0';
            wait for 5 ns;
            clk <= '1';
            wait for 5 ns;
        end loop;
    end process;

    -- Input stimulus
   
stim_proc: process
begin
    T <= '0';
    wait for 12 ns;

    T <= '1';
    wait for 40 ns;

    T <= '0';
    wait for 20 ns;

    T <= '1';
    wait for 30 ns;

    wait;
end process;

end Behavioral;
