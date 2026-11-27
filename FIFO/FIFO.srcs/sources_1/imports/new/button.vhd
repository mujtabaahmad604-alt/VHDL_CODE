library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity button is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           btn : in STD_LOGIC;
           seg : out std_logic_vector (6 downto 0);
            an : out std_logic_vector (3 downto 0);
            dp : out STD_LOGIC);
end button;

architecture Behavioral of button is

type svn_seg is array (0 to 9) of std_logic_vector (6 downto 0);
type int_array is array (natural range <>) of integer;
type digit_lut_type is array (0 to 9999) of int_array(0 to 3); --int array represent 4 digit of display

signal btn_cnt_arr: int_array (0 to 3) := (others=> 0);
signal btn_db: std_logic;    
signal btn_count: integer:=0;
signal btn_last: std_logic:='0';
signal cnt: integer:=0; -- clock cycle count 
signal idx: integer:=0; -- it control which anode is on




constant seg_val: svn_seg :=(
        0=> B"1000000",
        1=> B"1111001",
        2=> B"0100100",
        3=> B"0110000",
        4=> B"0011001",
        5=> B"0010010",
        6=> B"0000010",
        7=> B"1111000",
        8=> B"0000000",
        9=> B"0010000");

function generate_digit_lut return digit_lut_type is -- this function seperate the digit and return
    variable lut: digit_lut_type;
    variable temp: integer;
begin
    for i in 0 to 9999 loop
        temp:=i;
        lut(i)(0):= temp mod 10;
            temp := temp/10;
        lut(i)(1):= temp mod 10;
            temp := temp/10;
        lut(i)(2):= temp mod 10;
            temp := temp/10;
        lut(i)(3):= temp mod 10;
        
        
    end loop;
    return lut;
end function;

constant digit_lut: digit_lut_type :=generate_digit_lut;             
            


begin
btn_debounce: entity work.debounce 
            port map(
                clk=>clk,
                rst=>rst,
                btn=>btn,
                btn_db=>btn_db
                    );
    process (clk)
        begin
            if (rising_edge(clk)) then
                if rst='1' then
                    btn_count<=0;
                    btn_last<='0';
                else    
                    if (btn_db='1' and btn_last='0') then
                        if (btn_count<9999) then
                            btn_count<= btn_count+1;
                        end if;
                    end if;
                 btn_last<=btn_db;
                 end if;
             end if;
    end process;
    
digit_sep: process (clk) is -- this split the digit eg 1234 -> 1,2,3,4
    begin
        if (rising_edge(clk)) then
            if (rst='1') then
                btn_cnt_arr<= (others => 0);
            else
                btn_cnt_arr <= digit_lut (btn_count);
            end if;
        end if;
    end process;
                 

    
    
an_shift: process (clk) is 
    begin
        if (rising_edge (clk)) then 
            if (rst='1') then
                cnt<=0;
                idx<=0;
            else
                if (cnt=99999) then
                    cnt<=0;
                    if (idx=3) then
                        idx<=0;
                    else    
                        idx<=idx+1;
                    end if;
                end if;
            end if;
        end if;
    end process;
    
SegDisplay: process (clk) is 
    begin
    
        if (rising_edge(clk)) then
            if (rst='1') then
                an<=b"0000";
                seg<= seg_val(0);
            else
                case idx is
                    when 0=>
                        an<=B"1110";
                        seg<= seg_val(btn_cnt_arr(0));
                    when 1=>
                        an<=B"1110";
                        seg<= seg_val(btn_cnt_arr(1));
                    when 2=>
                        an<=B"1110";
                        seg<= seg_val(btn_cnt_arr(2));
                    when 3=>
                        an<=B"1110";
                        seg<= seg_val(btn_cnt_arr(3));
                    when others=>
                        an<=B"0000";
                        seg<=seg_val(0);
                end case;
            end if;
        end if;
    end process;                                                         
end Behavioral;                                        
                                                                                                    

                                                                   


