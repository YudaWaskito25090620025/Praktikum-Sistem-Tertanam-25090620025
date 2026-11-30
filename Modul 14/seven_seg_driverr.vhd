library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

library work;
use work.bcd7seg_pkg.all;

entity seven_seg_driver is
    Port ( clk      : in  STD_LOGIC;                      -- clock sistem 100 MHz
           rst      : in  STD_LOGIC;                      -- reset synchronous
           digit0   : in  STD_LOGIC_VECTOR(3 downto 0);    -- digit paling kanan (BCD)
           digit1   : in  STD_LOGIC_VECTOR(3 downto 0);
           digit2   : in  STD_LOGIC_VECTOR(3 downto 0);
           digit3   : in  STD_LOGIC_VECTOR(3 downto 0);    -- digit paling kiri (BCD)
           seg      : out STD_LOGIC_VECTOR(6 downto 0);    -- a..g, aktif-LOW
           an       : out STD_LOGIC_VECTOR(3 downto 0) );  -- anode select, aktif-LOW
end seven_seg_driver;

architecture Behavioral of seven_seg_driver is

    signal refresh_cnt : unsigned(17 downto 0) := (others => '0'); -- pembagi untuk refresh ~1kHz/digit
    signal digit_sel    : STD_LOGIC_VECTOR(1 downto 0);
    signal current_bcd  : STD_LOGIC_VECTOR(3 downto 0);

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                refresh_cnt <= (others => '0');
            else
                refresh_cnt <= refresh_cnt + 1;
            end if;
        end if;
    end process;

    digit_sel <= std_logic_vector(refresh_cnt(17 downto 16));

    process(digit_sel, digit0, digit1, digit2, digit3)
    begin
        case digit_sel is
            when "00" =>
                an         <= "1110";   -- aktifkan digit0 (aktif-LOW)
                current_bcd <= digit0;
            when "01" =>
                an         <= "1101";
                current_bcd <= digit1;
            when "10" =>
                an         <= "1011";
                current_bcd <= digit2;
            when others =>
                an         <= "0111";
                current_bcd <= digit3;
        end case;
    end process;

    seg <= bcd_to_seg(current_bcd);

end Behavioral;
