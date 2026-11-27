
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reaction_time is
    Port (
        clk    : in STD_LOGIC;
        reset  : in STD_LOGIC;
        start  : in STD_LOGIC;
        button : in STD_LOGIC;
        led_r  : out STD_LOGIC
    );
end reaction_time;

architecture Behavioral of reaction_time is

    type state_type is (idle, w8, react, result);

    signal state : state_type := idle;
    signal light : std_logic := '0';

    signal seconds_count : integer range 0 to 10 := 0;
    signal tick_count : integer range 0 to 99 := 0;

    signal blink_led : std_logic;

begin

    blinker1: entity work.led_blinker
        generic map (
            t_count => 5
        )
        port map (
            clk => clk,
            led => blink_led
        );

    process(clk)
    begin
        if rising_edge(clk) then

            if reset = '1' then
                state <= idle;
                light <= '1';
                seconds_count <= 0;
                tick_count <= 0;

            else

                if state = idle then

                    light <= '1';

                    if start = '1' then
                        state <= w8;
                        light <= '0';
                        seconds_count <= 0;
                        tick_count <= 0;
                    end if;

                elsif state = w8 then

                    light <= '0';

                    if button = '1' then
                        state <= result;

                    elsif seconds_count = 5 then
                        state <= react;
                        light <= '1';

                    elsif tick_count = 99 then
                        tick_count <= 0;
                        seconds_count <= seconds_count + 1;

                    else
                        tick_count <= tick_count + 1;
                    end if;

                elsif state = react then

                    light <= '1';

                    if button = '1' then
                        state <= result;
                    end if;

                elsif state = result then

                    light <= '0';

                end if;

            end if;
        end if;
    end process;

    led_r <= blink_led when state = w8 else light;

end Behavioral;
