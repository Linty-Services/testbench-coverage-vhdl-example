library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity adder is
  generic (
    WIDTH : positive := 8
  );
  port (
    a    : in  std_logic_vector(WIDTH - 1 downto 0);
    b    : in  std_logic_vector(WIDTH - 1 downto 0);
    sum  : out std_logic_vector(WIDTH - 1 downto 0);
    cout : out std_logic
  );
end entity adder;

architecture rtl of adder is
  signal total : unsigned(WIDTH downto 0);
begin
  total <= resize(unsigned(a), WIDTH + 1) + resize(unsigned(b), WIDTH + 1);
  sum   <= std_logic_vector(total(WIDTH - 1 downto 0));
  cout  <= total(WIDTH);
end architecture rtl;
