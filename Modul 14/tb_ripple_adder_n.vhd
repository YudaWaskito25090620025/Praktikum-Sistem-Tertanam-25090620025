library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_ripple_adder_n is
end tb_ripple_adder_n;

architecture Behavioral of tb_ripple_adder_n is

    component ripple_adder_n is
        Generic ( N : integer := 8 );
        Port ( a, b : in  STD_LOGIC_VECTOR(N-1 downto 0);
               cin  : in  STD_LOGIC;
               sum  : out STD_LOGIC_VECTOR(N-1 downto 0);
               cout : out STD_LOGIC );
    end component;

    -- ---------- Sinyal untuk instance N = 4 ----------
    signal a4, b4, sum4 : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal cin4, cout4  : STD_LOGIC := '0';

    -- ---------- Sinyal untuk instance N = 8 ----------
    signal a8, b8, sum8 : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal cin8, cout8  : STD_LOGIC := '0';

    -- ---------- Sinyal untuk instance N = 16 ----------
    signal a16, b16, sum16 : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal cin16, cout16   : STD_LOGIC := '0';

    signal sim_done : boolean := false;

begin

    -- ===================== DUT N = 4 =====================
    DUT_N4: ripple_adder_n
        generic map ( N => 4 )
        port map ( a => a4, b => b4, cin => cin4, sum => sum4, cout => cout4 );

    STIM_N4: process
        variable expected_full : unsigned(4 downto 0); -- 1 bit ekstra untuk carry
    begin
        wait for 0 ns;

        -- Vektor uji: termasuk kasus overflow (carry out = 1)
        for i in 0 to 3 loop
            case i is
                when 0 => a4 <= "0011"; b4 <= "0010"; cin4 <= '0'; -- 3+2=5
                when 1 => a4 <= "1111"; b4 <= "0001"; cin4 <= '0'; -- 15+1=16 -> overflow
                when 2 => a4 <= "1010"; b4 <= "0101"; cin4 <= '1'; -- 10+5+1=16 -> overflow
                when 3 => a4 <= "0000"; b4 <= "0000"; cin4 <= '0'; -- 0+0=0
            end case;
            wait for 10 ns;

            expected_full := ('0' & unsigned(a4)) + ('0' & unsigned(b4)) + unsigned'("" & cin4);
            assert sum4  = std_logic_vector(expected_full(3 downto 0))
                report "GAGAL (N=4): sum salah pada vektor " & integer'image(i)
                severity error;
            assert cout4 = expected_full(4)
                report "GAGAL (N=4): cout salah pada vektor " & integer'image(i)
                severity error;
        end loop;

        report "Pengujian ripple_adder_n N=4 SELESAI (tanpa error di atas berarti LULUS)";
        wait;
    end process;

    -- ===================== DUT N = 8 =====================
    DUT_N8: ripple_adder_n
        generic map ( N => 8 )
        port map ( a => a8, b => b8, cin => cin8, sum => sum8, cout => cout8 );

    STIM_N8: process
        variable expected_full : unsigned(8 downto 0);
    begin
        wait for 0 ns;

        for i in 0 to 3 loop
            case i is
                when 0 => a8 <= x"1A"; b8 <= x"05"; cin8 <= '0'; -- 26+5=31
                when 1 => a8 <= x"FF"; b8 <= x"01"; cin8 <= '0'; -- 255+1=256 -> overflow
                when 2 => a8 <= x"7F"; b8 <= x"80"; cin8 <= '1'; -- 127+128+1=256 -> overflow
                when 3 => a8 <= x"00"; b8 <= x"00"; cin8 <= '0'; -- 0+0=0
            end case;
            wait for 10 ns;

            expected_full := ('0' & unsigned(a8)) + ('0' & unsigned(b8)) + unsigned'("" & cin8);
            assert sum8  = std_logic_vector(expected_full(7 downto 0))
                report "GAGAL (N=8): sum salah pada vektor " & integer'image(i)
                severity error;
            assert cout8 = expected_full(8)
                report "GAGAL (N=8): cout salah pada vektor " & integer'image(i)
                severity error;
        end loop;

        report "Pengujian ripple_adder_n N=8 SELESAI (tanpa error di atas berarti LULUS)";
        wait;
    end process;

    -- ===================== DUT N = 16 =====================
    DUT_N16: ripple_adder_n
        generic map ( N => 16 )
        port map ( a => a16, b => b16, cin => cin16, sum => sum16, cout => cout16 );

    STIM_N16: process
        variable expected_full : unsigned(16 downto 0);
    begin
        wait for 0 ns;

        for i in 0 to 3 loop
            case i is
                when 0 => a16 <= x"1234"; b16 <= x"0ABC"; cin16 <= '0';
                when 1 => a16 <= x"FFFF"; b16 <= x"0001"; cin16 <= '0'; -- overflow
                when 2 => a16 <= x"7FFF"; b16 <= x"8000"; cin16 <= '1'; -- overflow
                when 3 => a16 <= x"0000"; b16 <= x"0000"; cin16 <= '0';
            end case;
            wait for 10 ns;

            expected_full := ('0' & unsigned(a16)) + ('0' & unsigned(b16)) + unsigned'("" & cin16);
            assert sum16  = std_logic_vector(expected_full(15 downto 0))
                report "GAGAL (N=16): sum salah pada vektor " & integer'image(i)
                severity error;
            assert cout16 = expected_full(16)
                report "GAGAL (N=16): cout salah pada vektor " & integer'image(i)
                severity error;
        end loop;

        report "Pengujian ripple_adder_n N=16 SELESAI (tanpa error di atas berarti LULUS)";
        sim_done <= true;
        wait;
    end process;

end Behavioral;
