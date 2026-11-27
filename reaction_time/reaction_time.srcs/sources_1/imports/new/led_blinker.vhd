library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity led_blinker is
    generic( t_count: positive := 50000);
    Port ( clk : in STD_LOGIC;
           led : out STD_LOGIC);
end led_blinker;

architecture Behavioral of led_blinker is
    signal count : natural range 0 to t_count -1 :=0;
    signal led_reg: std_logic:='0';

begin
     process(clk)
    begin
        if rising_edge(clk) then
            if count = t_count - 1 then
                count <= 0;
                led_reg <= not led_reg;
            else
                count <= count + 1;
            end if;
        end if;
    end process;

    led <= led_reg;


end Behavioral;
