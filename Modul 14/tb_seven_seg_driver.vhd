library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library work;
use work.bcd7seg_pkg.all;

entity tb_seven_seg_driver is
end tb_seven_seg_driver;

architecture Behavioral of tb_seven_seg_driver is

    component seven_seg_driver is
        Port ( clk    : in  STD_LOGIC;
               rst    : in  STD_LOGIC;
               digit0 : in  STD_LOGIC_VECTOR(3 downto 0);
               digit1 : in  STD_LOGIC_VECTOR(3 downto 0);
               digit2 : in  STD_LOGIC_VECTOR(3 downto 0);
               digit3 : in  STD_LOGIC_VECTOR(3 downto 0);
               seg    : out STD_LOGIC_VECTOR(6 downto 0);
               an     : out STD_LOGIC_VECTOR(3 downto 0) );
    end component;

    signal clk    : STD_LOGIC := '0';
    signal rst    : STD_LOGIC := '1';
    signal digit0 : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal digit1 : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal digit2 : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal digit3 : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal seg    : STD_LOGIC_VECTOR(6 downto 0);
    signal an     : STD_LOGIC_VECTOR(3 downto 0);

    constant CLK_PERIOD : time := 10 ns; -- 100 MHz

begin

    DUT: seven_seg_driver
        port map ( clk => clk, rst => rst,
                   digit0 => digit0, digit1 => digit1,
                   digit2 => digit2, digit3 => digit3,
                   seg => seg, an => an );

    -- Pembangkit clock 100 MHz
    CLK_GEN: process
    begin
        clk <= '0'; wait for CLK_PERIOD/2;
        clk <= '1'; wait for CLK_PERIOD/2;
    end process;

    -- Stimulus & verifikasi
    STIM: process
    begin
        -- Reset di awal
        rst <= '1';
        wait for 5 * CLK_PERIOD;
        rst <= '0';

        digit0 <= "0011"; -- 3 -> tampil saat an = "1110"
        digit1 <= "0111"; -- 7 -> tampil saat an = "1101"
        digit2 <= "1001"; -- 9 -> tampil saat an = "1011"
        digit3 <= "0000"; -- 0 -> tampil saat an = "0111"

        for cycle in 0 to 300000 loop
            wait until rising_edge(clk);

            case an is
                when "1110" =>
                    assert seg = bcd_to_seg(digit0)
                        report "GAGAL: seg tidak sesuai saat an aktifkan digit0"
                        severity error;
                when "1101" =>
                    assert seg = bcd_to_seg(digit1)
                        report "GAGAL: seg tidak sesuai saat an aktifkan digit1"
                        severity error;
                when "1011" =>
                    assert seg = bcd_to_seg(digit2)
                        report "GAGAL: seg tidak sesuai saat an aktifkan digit2"
                        severity error;
                when "0111" =>
                    assert seg = bcd_to_seg(digit3)
                        report "GAGAL: seg tidak sesuai saat an aktifkan digit3"
                        severity error;
                when others =>
                    null; 
            end case;
        end loop;

        report "Pengujian seven_seg_driver (pasca-refactor package) SELESAI tanpa error di atas = LULUS";
        wait;
    end process;

end Behavioral;
