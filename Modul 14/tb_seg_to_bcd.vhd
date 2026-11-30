library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

library work;
use work.bcd7seg_pkg.all;

entity tb_seg_to_bcd is
end tb_seg_to_bcd;

architecture Behavioral of tb_seg_to_bcd is
begin

    STIM: process
        variable digit_in   : STD_LOGIC_VECTOR(3 downto 0);
        variable seg_pola   : STD_LOGIC_VECTOR(6 downto 0);
        variable digit_out  : STD_LOGIC_VECTOR(3 downto 0);
    begin
        for d in 0 to 9 loop
            digit_in := std_logic_vector(to_unsigned(d, 4));

            -- Dapatkan pola segmen dari fungsi yang sudah ada (bcd_to_seg)
            seg_pola := bcd_to_seg(digit_in);

            -- Lalu uji fungsi baru: seg_to_bcd harus mengembalikan digit semula
            digit_out := seg_to_bcd(seg_pola);

            assert digit_out = digit_in
                report "GAGAL: seg_to_bcd salah untuk digit " & integer'image(d)
                severity error;

            report "Digit " & integer'image(d) &
                   " -> pola segmen -> seg_to_bcd -> digit " &
                   integer'image(to_integer(unsigned(digit_out))) & " (OK)";

            wait for 10 ns;
        end loop;

        report "Pengujian seg_to_bcd SELESAI tanpa error di atas = LULUS (Tugas Praktikum No.1)";
        wait;
    end process;

end Behavioral;
