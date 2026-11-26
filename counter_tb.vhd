library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_tb is
end entity counter_tb;

architecture sim of counter_tb is
  constant WIDTH      : positive := 8;
  constant CLK_PERIOD : time := 10 ns;

  signal clk   : std_logic := '0';
  signal rst_n : std_logic := '0';
  signal en    : std_logic := '1';
  signal count : std_logic_vector(WIDTH - 1 downto 0);
  signal stop  : boolean := false;
begin
  clk <= not clk after CLK_PERIOD / 2 when not stop else '0';

  dut : entity work.counter
    generic map (
      WIDTH => WIDTH
    )
    port map (
      clk   => clk,
      rst_n => rst_n,
      en    => en,
      count => count
    );

  stim : process
  begin
    rst_n <= '0';
    wait for 25 ns;
    wait for 1 ns;
    assert unsigned(count) = 0
      report "count not cleared by reset"
      severity failure;

    rst_n <= '1';
    for i in 1 to 2 ** WIDTH loop
      wait until rising_edge(clk);
      wait for 1 ns;
      assert to_integer(unsigned(count)) = i mod 2 ** WIDTH
        report "count mismatch: got "
        & integer'image(to_integer(unsigned(count)))
        & " expected " & integer'image(i mod 2 ** WIDTH)
        severity failure;
    end loop;

    rst_n <= '0';
    wait until rising_edge(clk);
    wait for 1 ns;
    assert unsigned(count) = 0
      report "count not cleared by reset"
      severity failure;

    report "counter_tb passed" severity note;
    stop <= true;
    wait;
  end process;
end architecture sim;
