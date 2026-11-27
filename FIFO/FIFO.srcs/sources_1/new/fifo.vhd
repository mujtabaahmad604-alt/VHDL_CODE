library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity fifo is
    generic(
        fifo_debt: integer := 8; -- kitna  memory hai (y axis)) 
        data_width: integer := 14 -- (ek memory mai kitna bit hai))
        );
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           wr_en : in STD_LOGIC;
           wr_data : in STD_LOGIC_VECTOR (data_width-1 downto 0);
           rd_en : in STD_LOGIC;
           rd_data : out STD_LOGIC_VECTOR (data_width-1 downto 0);
           full : out STD_LOGIC;
           empty : out STD_LOGIC);
end fifo;

architecture Behavioral of fifo is
    type mem is array (0 to fifo_debt-1) of std_logic_vector(data_width-1 downto 0);
    
    signal buf: mem:= (others=> (others=> '0' )); --2d array 
    
    signal wr_ptr : integer range 0 to fifo_debt-1 :=0;  --read and write pointers
    signal rd_ptr : integer range 0 to fifo_debt-1:=0;
    signal cnt : integer range 0 to fifo_debt:=0;
    
    signal full_i: std_logic:= '0';
    signal empty_i: std_logic:= '1';
     

begin
    process(clk) is
    begin
        if rising_edge(clk) then
            if (rst='1') then
                wr_ptr<=0;
                rd_ptr<=0;
                cnt<=0;
                buf<=(others=>(others=>'0'));
                rd_data<= (others=>'0');
            else
                if (wr_en='1' and full_i='0') then     --write logic  
                    buf(wr_ptr)<= wr_data;
                    if (wr_ptr= fifo_debt-1) then
                        wr_ptr<= 0;
                    else
                        wr_ptr<= wr_ptr+1;
                    end if;
                end if;
                
                if (rd_en='1' and empty_i='0') then      --read logic
                    rd_data<= buf(rd_ptr);
                    if (rd_ptr= fifo_debt-1) then
                        rd_ptr<= 0;
                    else
                        rd_ptr<= rd_ptr+1;
                    end if;
                end if;
                
                if (wr_en='1' and full_i='0') and (rd_en='1' or empty_i='1') then      -- write for updating logic counter
                    cnt<= cnt+1;
                elsif (rd_en='1' and empty_i='0') and (wr_en='0' or full_i='1') then
                    cnt<=cnt-1;
                end if;
                                    
            end if;
        end if;
    end process;
    
    full_i<= '1' when cnt = fifo_debt else '0';
    empty_i<= '1' when cnt=0 else '0';
    
    full<=full_i;
    empty<= empty_i;


end Behavioral;
