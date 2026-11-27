library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity adder_tb is
end entity adder_tb;

architecture sim of adder_tb is
  constant WIDTH : positive := 8;

  signal a    : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
  signal b    : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
  signal sum  : std_logic_vector(WIDTH - 1 downto 0);
  signal cout : std_logic;
begin
  dut : entity work.adder
    generic map (
      WIDTH => WIDTH
    )
    port map (
      a    => a,
      b    => b,
      sum  => sum,
      cout => cout
    );

  stim : process
    variable result : natural range 0 to 2 * (2 ** WIDTH - 1);
  begin
    for av in 0 to 2 ** WIDTH - 1 loop
      for bv in 0 to 2 ** WIDTH - 1 loop
        a <= std_logic_vector(to_unsigned(av, WIDTH));
        b <= std_logic_vector(to_unsigned(bv, WIDTH));
        wait for 1 ns;
        result := av + bv;
        assert to_integer(unsigned(sum)) = result mod 2 ** WIDTH
          report "sum mismatch: got "
          & integer'image(to_integer(unsigned(sum)))
          & " expected " & integer'image(result mod 2 ** WIDTH)
          severity failure;
        if result >= 2 ** WIDTH then
          assert cout = '1'
            report "cout mismatch: expected 1"
            severity failure;
        else
          assert cout = '0'
            report "cout mismatch: expected 0"
            severity failure;
        end if;
      end loop;
    end loop;

    report "adder_tb passed" severity note;
    wait;
  end process;
end architecture sim;
