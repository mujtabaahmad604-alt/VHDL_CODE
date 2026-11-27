

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_fifo is
    Port (
        clk: in std_logic;
        rst: in std_logic;
        sw: in std_logic_vector (13 downto 0);
        rd: in std_logic;
        wr: in std_logic;
        led: out std_logic_vector(15 downto 0);
        seg: out std_logic_vector(6 downto 0);
        dp: out std_logic;
        an: out std_logic_vector (3 downto 0)
        
     );
end entity;

architecture rtl of top_fifo is
    signal rd_db: std_logic;
    signal wr_db: std_logic;
    
    signal rd_prev: std_logic:='0';
    signal wr_prev: std_logic:='0';
    
    signal wr_en: std_logic;
    signal rd_en: std_logic;
    signal rd_data: std_logic_vector (13 downto 0) := (others => '0');
    signal full: std_logic;
    signal empty: std_logic;

begin
    rd_debounce: entity work.debounce
    port map(
        clk => clk,
        rst => rst,
        btn=> rd,
        btn_db=> rd_db
        );
    
    wr_debounce: entity work.debounce
    port map(
        clk => clk,
        rst => rst,
        btn=> wr,
        btn_db=> wr_db
        );
    
    edge_detect: process (clk) is  --this is to check when out button is transition
    begin
        if rising_edge(clk) then
            if (rst='1') then
                rd_prev<='0';
                wr_prev<= '0';
            else
                rd_prev<= rd_db;
                rd_prev<= wr_db;
            end if;
         end if;
     end process;
        
rd_en <= rd_db and (not rd_prev); -- to check db  wasnt high last clock cycle
wr_en <= wr_db and (not wr_prev);

fifo_inst: entity work.fifo  -- connecting with fifo
port map(
    clk=> clk,
    rst=> rst,
    wr_en=> wr_en,
    wr_data=> sw,
    rd_en=> rd_en,
    rd_data=> rd_data,
    full=>full,
    empty=>empty
);

seg_inst: entity work.seg_driver -- connecting with 7 segment
port map(
    clk=>clk,
    rst=>rst,
    data_in=>rd_data,
    seg => seg,
    dp => dp,
    an => an 
);

led(13 downto 0) <= sw;
led(14) <= full;
led (15) <= empty;

end architecture;
