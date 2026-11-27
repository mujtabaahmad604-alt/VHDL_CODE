
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_vending_machine is
end tb_vending_machine;

architecture Behavioral of tb_vending_machine is

    signal clk      : std_logic := '0';
    signal reset    : std_logic := '1';
    signal coin     : std_logic := '0';
    signal dispense : std_logic;

begin

    uut: entity work.vending_machine
        port map (
            clk      => clk,
            reset    => reset,
            coin     => coin,
            dispense => dispense
        );

    -- Generate a clock with a 10 ns period
    process
    begin
        while true loop
            clk <= '0';
            wait for 5 ns;
            clk <= '1';
            wait for 5 ns;
        end loop;
    end process;

    -- Apply reset and insert two coins
    process
    begin
        reset <= '1';
        coin  <= '0';
        wait for 20 ns;

        reset <= '0';
        wait for 15 ns;

        -- First ₹10 coin
        coin <= '1';
        wait for 10 ns;
        coin <= '0';

        wait for 20 ns;

        -- Second ₹10 coin
        coin <= '1';
        wait for 10 ns;
        coin <= '0';

        -- Allow time for dispensing to finish
        wait for 1200 ns;

        wait;
    end process;

end Behavioral;

