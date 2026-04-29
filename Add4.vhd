-- Library
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

-- Entity
entity Add4 is
    port (
        Data1, Data2 : in  std_logic_vector(3 downto 0);
        Cin          : in  std_logic;
        Sum          : out std_logic_vector(3 downto 0);
        Cout         : out std_logic
    );
end entity Add4;

-- Architecture
architecture RTL of Add4 is
    signal Out5bit : unsigned(4 downto 0);
begin

    -- Perform addition (5-bit result)
    Out5bit <= ('0' & unsigned(Data1)) +
               ('0' & unsigned(Data2)) +
               to_unsigned(to_integer(unsigned(Cin & "0"))/2, 5);

    -- Assign outputs
    Sum  <= std_logic_vector(Out5bit(3 downto 0));
    Cout <= Out5bit(4);

end architecture RTL;