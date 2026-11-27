library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_light is
    Port ( clk : in STD_LOGIC;
           O : out STD_LOGIC_VECTOR (1 downto 0));
end traffic_light;


architecture Behavioral of traffic_light is
    signal q: std_logic_vector (1 downto 0):="00";
    signal t: std_logic_vector (1 downto 0);
    signal count: integer range 0 to 32 :=0;
    signal enable: std_logic:='0';
    
    

begin
    --T ff logic
    process (q)
    begin
        if q="10" then
        t<="10";
        else
            t(0)<='1';
            t(1)<= q(0);
        end if;
    end process;
    
    --t_ff used code 
     process(clk)
        begin
        if (rising_edge(clk)) then
            if enable='1' then
            q<= t xor q;
            end if;
        end if;
     end process;
     
     process(clk)
        begin
        if (rising_edge(clk)) then
            if q="00" then --for red light
                if count=32 then
                    count<=0;
                    enable<='1';
                else
                    count<= count+1;
                    enable<='0';
                end if ;
            elsif q="01" then --for green light
                  if count=16 then
                    count<=0;
                    enable<='1';
                  else
                    count<= count+1;
                    enable<='0';
                  end if  ;
             elsif q="10" then --for yellow light
                  if count=4 then
                    count<=0;
                    enable<='1';
                  else
                    count<= count+1;
                    enable<='0';
                  end if  ;
         else
          count<= 0;
          enable<='1';
             end if;
         end if ;
         end process;
            o<=q;
                
end Behavioral;
