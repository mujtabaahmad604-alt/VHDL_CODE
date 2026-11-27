
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity vending_machine_tb is
end vending_machine_tb;

architecture Behavioral of vending_machine_tb is

    signal clk      : STD_LOGIC := '0';
    signal reset    : STD_LOGIC := '0';
    signal coin     : STD_LOGIC := '0';
    signal dispense : STD_LOGIC;

begin

    uut: entity work.vending_machine
        port map (
            clk      => clk,
            reset    => reset,
            coin     => coin,
            dispense => dispense
        );

    -- Clock generation: 10 ns period
    process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    -- Input test sequence
    process
    begin
        -- Reset the machine
        reset <= '1';
        coin  <= '0';
        wait for 20 ns;

        reset <= '0';
        wait for 20 ns;

        -- First ₹10 coin
        coin <= '1';
        wait for 10 ns;

        coin <= '0';
        wait for 20 ns;

        -- Second ₹10 coin
        coin <= '1';
        wait for 10 ns;

        coin <= '0';

        -- Allow dispensing countdown to finish
        wait for 1100 ns;

        -- Finish simulation
        wait;
    end process;

end Behavioral;
