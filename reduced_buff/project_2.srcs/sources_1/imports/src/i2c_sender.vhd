----------------------------------------------------------------------------------
-- Engineer: <mfield@concepts.co.nz
-- 
-- Description: Send the commands to the OV7670 over an I2C-like interface
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity i2c_sender is
    port (
        clk   : in    std_logic;
        siod  : inout std_logic;
        sioc  : out   std_logic;
        taken : out   std_logic;
        send  : in    std_logic;
        id    : in    std_logic_vector(7 downto 0);
        regi   : in    std_logic_vector(7 downto 0);
        value : in    std_logic_vector(7 downto 0)
    );
end i2c_sender;

architecture behavioral of i2c_sender is
    signal divider  : unsigned(7 downto 0) := "00000001";
    signal busy_sr  : std_logic_vector(31 downto 0) := (others => '0');
    signal data_sr  : std_logic_vector(31 downto 0) := (others => '1');

    -- STATIC case key (FIX)
    signal state_key : std_logic_vector(5 downto 0);
begin

    state_key <= busy_sr(31 downto 29) & busy_sr(2 downto 0);

    process(busy_sr, data_sr(31))
    begin
        if busy_sr(11 downto 10) = "10" or
           busy_sr(20 downto 19) = "10" or
           busy_sr(29 downto 28) = "10" then
            siod <= 'Z';
        else
            siod <= data_sr(31);
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            taken <= '0';
            sioc  <= '1'; -- default (IMPORTANT)

            if busy_sr(31) = '0' then
                if send = '1' then
                    if divider = "00000000" then
                        data_sr <= "100" & id & '0' & regi & '0' & value & '0' & "01";
                        busy_sr <= "111" & "111111111" & "111111111" & "111111111" & "11";
                        taken   <= '1';
                    else
                        divider <= divider + 1;
                    end if;
                end if;
            else

                case state_key is
                    when "111111" => -- start #1
                        sioc <= '1';

                    when "111110" => -- start #2
                        sioc <= '1';

                    when "111100" => -- start #3
                        sioc <= '0';

                    when "110000" => -- stop #1
                        if divider(7 downto 6) = "00" then
                            sioc <= '0';
                        else
                            sioc <= '1';
                        end if;

                    when "100000" => -- stop #2
                        sioc <= '1';

                    when "000000" => -- idle
                        sioc <= '1';

                    when others =>
                        if divider(7 downto 6) = "00" or divider(7 downto 6) = "11" then
                            sioc <= '0';
                        else
                            sioc <= '1';
                        end if;
                end case;

                if divider = "11111111" then
                    busy_sr <= busy_sr(30 downto 0) & '0';
                    data_sr <= data_sr(30 downto 0) & '1';
                    divider <= (others => '0');
                else
                    divider <= divider + 1;
                end if;
            end if;
        end if;
    end process;

end behavioral;
