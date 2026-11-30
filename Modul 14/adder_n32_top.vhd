
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_n32_top is
    Port ( a, b : in  STD_LOGIC_VECTOR(31 downto 0);
           cin  : in  STD_LOGIC;
           sum  : out STD_LOGIC_VECTOR(31 downto 0);
           cout : out STD_LOGIC );
end adder_n32_top;

architecture Structural of adder_n32_top is

    component ripple_adder_n is
        Generic ( N : integer := 8 );
        Port ( a, b : in  STD_LOGIC_VECTOR(N-1 downto 0);
               cin  : in  STD_LOGIC;
               sum  : out STD_LOGIC_VECTOR(N-1 downto 0);
               cout : out STD_LOGIC );
    end component;

begin

    INST: ripple_adder_n
        generic map ( N => 32 )
        port map ( a => a, b => b, cin => cin, sum => sum, cout => cout );

end Structural;
