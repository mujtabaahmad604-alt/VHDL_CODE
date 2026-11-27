library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SR_TB is
--  Port ( );
end SR_TB;

architecture Behavioral of SR_TB is
    signal S     : STD_LOGIC := '0';
    signal R     : STD_LOGIC := '0';
    signal clk   : STD_LOGIC := '0';
    signal Q     : STD_LOGIC;
    signal Q_bar : STD_LOGIC;
        
begin
    dut: entity work.SR_FF
        port map(
            S=>S,
            clk=>clk,
            r=>r,
            q=>q,
            q_bar=>q_bar);
     
    
    clk <= not clk after 25ns;
    
    stimulus: process
    begin
    
        --HOLD
        s<= '0';
        r<='0';
        wait for 100 ns;
        
        --SET
        s<='1';
        r<='0';
        wait for 100 ns;
        
        --HOLD
        s<= '0';
        r<='0';
        wait for 100 ns;
        
        --reset
        s<= '0';
        r<='1';
        wait for 100 ns;
        
        --HOLD
        s<= '0';
        r<='0';
        wait for 100 ns;
        
        --invalid
        s<='1';
        r<='1';
        wait for 100 ns;
        
        --HOLD
        s<= '0';
        r<='0';
        wait for 100 ns;
        
        --finish sim
        wait ;
    end process;
        


end Behavioral;
