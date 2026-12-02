library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Acc_Reg_tb is
end Acc_Reg_tb;

architecture Behavioral of Acc_Reg_tb is
    component Acc_Reg is
        Port ( clk, rst, Cin : in std_logic;
               alu_in : in std_logic_vector (7 downto 0);
               Cout : out std_logic;
               acc_out : out std_logic_vector (7 downto 0) );
    end component;

    signal clk, rst, Cin, Cout : std_logic := '0';
    signal alu_in, acc_out : std_logic_vector(7 downto 0) := "00000000";
begin
    UUT: Acc_Reg port map (
        clk => clk, rst => rst, Cin => Cin,
        alu_in => alu_in, Cout => Cout, acc_out => acc_out );

    process
    begin
        for i in 1 to 6 loop
            clk <= '0'; wait for 5 ns; clk <= '1'; wait for 5 ns;
        end loop;
        wait;
    end process;

    process
    begin
        -- asynchronous reset
        rst <= '1'; alu_in <= x"9E"; Cin <= '1';
        wait for 3 ns;
        rst <= '0';
        wait for 7 ns;
        -- load 48 and carry 0
        alu_in <= x"48"; Cin <= '0';
        wait for 10 ns;
        -- reset again
        rst <= '1';
        wait for 10 ns;
        wait;
    end process;

end Behavioral;
