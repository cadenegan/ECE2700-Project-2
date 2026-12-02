library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Addr_Unit_tb is
end Addr_Unit_tb;

architecture Behavioral of Addr_Unit_tb is
    component Addr_Unit is
        Port ( clk, rst, ld_mar, ld_pc, inc_pc, fetch : in std_logic;
               internal_bus : in std_logic_vector (7 downto 0);
               addr : out std_logic_vector (7 downto 0) );
    end component;

    signal clk, rst, ld_mar, ld_pc, inc_pc, fetch : std_logic := '0';
    signal internal_bus, addr : std_logic_vector(7 downto 0) := "00000000";
begin
    UUT: Addr_Unit port map (
        clk => clk, rst => rst, ld_mar => ld_mar, ld_pc => ld_pc,
        inc_pc => inc_pc, fetch => fetch, internal_bus => internal_bus, addr => addr );

    process
    begin
        for i in 1 to 10 loop
            clk <= '0'; wait for 5 ns; clk <= '1'; wait for 5 ns;
        end loop;
        wait;
    end process;

    process
    begin
        -- reset
        rst <= '1'; fetch <= '1';
        wait for 3 ns;
        rst <= '0';
        -- increment twice
        inc_pc <= '1';
        wait for 17 ns;
        inc_pc <= '0';
        -- load mar
        ld_mar <= '1'; internal_bus <= x"3F";
        wait for 10 ns;
        ld_mar <= '0';
        -- fetch is 0
        fetch <= '0';
        wait for 10 ns;
        -- fetch is 1 and ld_pc is 1
        fetch <= '1'; ld_pc <= '1'; internal_bus <= x"28";
        wait for 10 ns;
        ld_pc <= '0';

        wait;
    end process;
end Behavioral;
