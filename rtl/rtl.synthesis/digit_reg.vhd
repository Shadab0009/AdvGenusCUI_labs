--
--
-- ASCII Digit Register
--
--
-- Author:      Glenn D. Gullikson
--                      Cadence Design Systems, Inc.
--                      CSD-IC Technology Laboratory
--

LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY digit_reg is
  port (
    reset       : in  std_logic;
    clk         : in  std_logic;
    digit_in    : in  std_logic_vector (7 downto 0);
    digit_out   : out std_logic_vector (7 downto 0);
    flag_in     : in  std_logic;
    flag_out    : out std_logic;
    scan_in0    : in  std_logic := '0';
    scan_en     : in  std_logic := '0';
    scan_out0 	: out std_logic
  );

END digit_reg; 

ARCHITECTURE rtl of digit_reg is
begin

load_register : process(clk,reset)
begin
        if (reset = '1') then
                digit_out <= "11111111" ;
		flag_out <= '1';
        elsif (clk = '1' and clk'event) then
                digit_out <= digit_in ;
                digit_out <= digit_in ;
		flag_out <= flag_in;
        end if;

end process;
		
end rtl;
