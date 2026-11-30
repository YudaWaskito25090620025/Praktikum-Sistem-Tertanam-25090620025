library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package bcd7seg_pkg is

    -- Mengonversi digit BCD (0-9) menjadi pola segmen 7-bit
    function bcd_to_seg(digit : STD_LOGIC_VECTOR(3 downto 0)) return STD_LOGIC_VECTOR;

    -- Kebalikan dari bcd_to_seg: menerima pola segmen 7-bit yang VALID
    -- (sesuai salah satu dari 10 pola digit 0-9) dan mengembalikan digit BCD 4-bit
    function seg_to_bcd(seg_pattern : STD_LOGIC_VECTOR(6 downto 0)) return STD_LOGIC_VECTOR;

end package bcd7seg_pkg;

package body bcd7seg_pkg is

    function bcd_to_seg(digit : STD_LOGIC_VECTOR(3 downto 0)) return STD_LOGIC_VECTOR is
    begin
        case digit is
            when "0000" => return "1000000";  -- 0
            when "0001" => return "1111001";  -- 1
            when "0010" => return "0100100";  -- 2
            when "0011" => return "0110000";  -- 3
            when "0100" => return "0011001";  -- 4
            when "0101" => return "0010010";  -- 5
            when "0110" => return "0000010";  -- 6
            when "0111" => return "1111000";  -- 7
            when "1000" => return "0000000";  -- 8
            when "1001" => return "0010000";  -- 9
            when others => return "0111111";  -- tampilan default/error: hanya segmen 'a' nyala
        end case;
    end function;

    function seg_to_bcd(seg_pattern : STD_LOGIC_VECTOR(6 downto 0)) return STD_LOGIC_VECTOR is
    begin
        case seg_pattern is
            when "1000000" => return "0000";  -- 0
            when "1111001" => return "0001";  -- 1
            when "0100100" => return "0010";  -- 2
            when "0110000" => return "0011";  -- 3
            when "0011001" => return "0100";  -- 4
            when "0010010" => return "0101";  -- 5
            when "0000010" => return "0110";  -- 6
            when "1111000" => return "0111";  -- 7
            when "0000000" => return "1000";  -- 8
            when "0010000" => return "1001";  -- 9
            
            when others    => return "0000";
        end case;
    end function;

end package body bcd7seg_pkg;
