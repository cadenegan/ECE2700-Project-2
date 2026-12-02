library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Mem_Interface_tb is
end Mem_Interface_tb;

architecture Behavioral of Mem_Interface_tb is
    component Mem_Interface is
        Port ( read, write : in std_logic;
               acc_in : in std_logic_vector (7 downto 0);
               databus : inout std_logic_vector (7 downto 0);
               internal_bus : out std_logic_vector (7 downto 0) );
    end component;

    signal read, write : std_logic := '0';
    signal acc_in, databus, internal_bus : std_logic_vector(7 downto 0);
begin

    UUT: Mem_Interface port map (
        read => read, write => write, acc_in => acc_in,
        databus => databus, internal_bus => internal_bus );

    process
    begin
        -- read
        read <= '1'; write <= '0'; acc_in <= x"48"; databus <= x"9E";
        wait for 10 ns;

        -- write
        read <= '0'; write <= '1'; databus <= "ZZZZZZZZ";
        wait for 10 ns;

        -- invalid
        read <= '1'; write <= '1'; databus <= "ZZZZZZZZ";
        wait for 10 ns;

        wait;
    end process;

end Behavioral;
