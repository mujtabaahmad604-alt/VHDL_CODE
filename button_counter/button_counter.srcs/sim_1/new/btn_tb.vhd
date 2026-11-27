
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity button_TB is
end button_TB;

architecture Behavioral of button_TB is

    signal clk : STD_LOGIC := '0';
    signal rst : STD_LOGIC := '0';
    signal btn : STD_LOGIC := '0';

    signal seg : STD_LOGIC_VECTOR(6 downto 0);
    signal an  : STD_LOGIC_VECTOR(3 downto 0);
    signal dp  : STD_LOGIC;

begin

    -- Design Under Test
    DUT: entity work.button
        port map (
            clk => clk,
            rst => rst,
            btn => btn,
            seg => seg,
            an  => an,
            dp  => dp
        );

    -- 100 MHz clock (10 ns period)
    clk <= not clk after 5 ns;

    -- Stimulus process
    stimulus: process
    begin

        -- Apply reset
        rst <= '1';
        wait for 30 ns;

        rst <= '0';
        wait for 20 ns;

        -- Button press 1
        wait until falling_edge(clk);
        btn <= '1';
        wait until falling_edge(clk);
        btn <= '0';
        wait for 20 ns;

        -- Button press 2
        wait until falling_edge(clk);
        btn <= '1';
        wait until falling_edge(clk);
        btn <= '0';
        wait for 20 ns;

        -- Button press 3
        wait until falling_edge(clk);
        btn <= '1';
        wait until falling_edge(clk);
        btn <= '0';
        wait for 20 ns;

        -- Button press 4
        wait until falling_edge(clk);
        btn <= '1';
        wait until falling_edge(clk);
        btn <= '0';
        wait for 20 ns;

        -- Button press 5
        wait until falling_edge(clk);
        btn <= '1';
        wait until falling_edge(clk);
        btn <= '0';
        wait for 20 ns;

        -- Finish simulation
        wait;

    end process;

end Behavioral;
