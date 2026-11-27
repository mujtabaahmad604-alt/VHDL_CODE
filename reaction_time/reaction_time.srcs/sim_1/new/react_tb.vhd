
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_reaction_time is
end tb_reaction_time;

architecture Behavioral of tb_reaction_time is

    signal clk    : std_logic := '0';
    signal reset  : std_logic := '0';
    signal start  : std_logic := '0';
    signal button : std_logic := '0';
    signal led_r  : std_logic;

begin

    -- Instantiate reaction_time
    uut: entity work.reaction_time
        port map (
            clk    => clk,
            reset  => reset,
            start  => start,
            button => button,
            led_r  => led_r
        );

    -- Clock generation (10 ns period)
    clk <= not clk after 5 ns;

    -- Test sequence
    process
    begin

        -- Step 1: Reset
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        -- Step 2: Wait
        wait for 20 ns;

        -- Step 3: Press start
        start <= '1';
        wait for 10 ns;
        start <= '0';

        -- Step 4: Let the machine stay in w8
        wait for 500 ns;

        -- Step 5: Press reaction button
        button <= '1';
        wait for 10 ns;
        button <= '0';

        -- Step 6: Observe result
        wait for 100 ns;

        -- Step 7: Reset again
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        wait;
    end process;

end Behavioral;

