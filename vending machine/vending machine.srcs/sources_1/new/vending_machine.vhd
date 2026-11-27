library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity vending_machine is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           coin : in STD_LOGIC;
           dispense : out STD_LOGIC);
end vending_machine;

architecture Behavioral of vending_machine is

type state_type is (no_coin, has_coin, dispanse, sold);
signal state: state_type:=no_coin;
signal count: integer range 0 to 1:=1;
signal dis: std_logic:='0';
 
begin
    process(clk)
        begin
       
        if (rising_edge(clk)) then
           if reset = '1' then
                state <= no_coin;
                dis <= '0';
            else
                if state= no_coin then
                    if coin='1' then
                        state<= has_coin;
                    end if;
                elsif state= has_coin then
                     if coin='1' then
                        state<= dispanse;
                        dis<='1';
                       
                     end if;
                  elsif state = dispanse then
                        if count = 0 then
                            state <= sold;
                            dis   <= '0';
                        else
                             count <= count - 1;
                        end if;
                  elsif state = sold then
                        state <= no_coin;
                        count <= 1;
                        dis   <= '0';
                 end if;
            end if;
        end if;
        
       
    end process;

    dispense <= dis;

end Behavioral;
         
         
         
                   
                        

