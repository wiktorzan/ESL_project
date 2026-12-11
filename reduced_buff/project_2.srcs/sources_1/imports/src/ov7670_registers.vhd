-- Company: 
-- Engineer: Mike Field <hamster@sanp.net.nz> 
-- 
-- Description: Register settings for the OV7670 Caamera (partially from OV7670.c
--              in the Linux Kernel
-- Edited by : Christopher Wilson <wilson@chrec.org>
------------------------------------------------------------------------------------
--
-- Notes:
-- 1) Regarding the WITH SELECT Statement:
--      WITH sreg(sel) SELECT
--           finished    <= '1' when x"FFFF",
--                        '0' when others;
-- This means the transfer is finished the first time sreg ends up as "FFFF",  
-- I.E. Need Sequential Addresses in the below case statements 
--
-- Common Debug Issues:
--
-- Red Appearing as Green / Green Appearing as Pink
-- Solution: Register Corrections Below
-- 
--
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ov7670_registers is
    Port ( clk      : in  STD_LOGIC;
           resend   : in  STD_LOGIC;
           advance  : in  STD_LOGIC;
           command  : out  std_logic_vector(15 downto 0);
           finished : out  STD_LOGIC);
end ov7670_registers;

architecture Behavioral of ov7670_registers is
   signal sreg   : std_logic_vector(15 downto 0);
   signal address : std_logic_vector(7 downto 0) := (others => '0');
begin
   command <= sreg;
   with sreg select finished  <= '1' when x"FFFF", '0' when others;
   
   process(clk)
   begin
      if rising_edge(clk) then
         if resend = '1' then 
            address <= (others => '0');
         elsif advance = '1' then
            address <= std_logic_vector(unsigned(address)+1);
         end if;

         case address is
            when x"00" => sreg <= x"1280"; -- COM7   Reset
            when x"01" => sreg <= x"1280"; -- COM7   Reset
            when x"02" => sreg <= x"1204"; -- COM7   Set output format to RGB
            when x"03" => sreg <= x"1100"; -- CLKRC  Prescaler - F_in/(Bit[5:0]+1), here = F_in/1
            when x"04" => sreg <= x"0C00"; -- COM3   Lots of stuff, enable scaling, all others off
            when x"05" => sreg <= x"3E00"; -- COM14  PCLK scaling off
            
            when x"06" => sreg <= x"8C00"; -- RGB444 Set RGB format	 bit[1]=1 enable, bit[0]=0 xR GB
            when x"07" => sreg <= x"0400"; -- COM1   no CCIR601
             when x"08" => sreg <= x"4010"; -- COM15  Full 0-255 output, RGB 56_____________________________overrided later
            when x"09" => sreg <= x"3a04"; -- TSLB   Set UV ordering,  do not auto-reset window
            when x"0A" => sreg <= x"1438"; -- COM9  - AGC Celling
            when x"0B" => sreg <= x"4f40"; --x"4fb3"; -- MTX1  - colour conversion matrix
            when x"0C" => sreg <= x"5034"; --x"50b3"; -- MTX2  - colour conversion matrix
            when x"0D" => sreg <= x"510C"; --x"5100"; -- MTX3  - colour conversion matrix
            when x"0E" => sreg <= x"5217"; --x"523d"; -- MTX4  - colour conversion matrix
            when x"0F" => sreg <= x"5329"; --x"53a7"; -- MTX5  - colour conversion matrix
            when x"10" => sreg <= x"5440"; --x"54e4"; -- MTX6  - colour conversion matrix
            when x"11" => sreg <= x"581e"; --x"589e"; -- MTXS  - Matrix sign and auto contrast
            when x"12" => sreg <= x"3dc0"; -- COM13 - Turn on GAMMA and UV Auto adjust
            when x"13" => sreg <= x"1100"; -- CLKRC  Prescaler - Fin/(1+1)
            when x"14" => sreg <= x"1711"; -- HSTART HREF start (high 8 bits)
            when x"15" => sreg <= x"1861"; -- HSTOP  HREF stop (high 8 bits)
            when x"16" => sreg <= x"32A4"; -- HREF   Edge offset and low 3 bits of HSTART and HSTOP
            when x"17" => sreg <= x"1903"; -- VSTART VSYNC start (high 8 bits)
            when x"18" => sreg <= x"1A7b"; -- VSTOP  VSYNC stop (high 8 bits) 
            when x"19" => sreg <= x"030a"; -- VREF   VSYNC low two bits
            when x"1A" => sreg <= x"0e61"; -- COM5(0x0E) 0x61		reserved?
            when x"1B" => sreg <= x"0f4b"; -- COM6(0x0F) 0x4B 		reserved?
            when x"1C" => sreg <= x"1602"; -- reserved?
            when x"1D" => sreg <= x"1e37"; -- MVFP (0x1E) 0x07  -- FLIP AND MIRROR IMAGE 0x3x
            when x"1E" => sreg <= x"2102"; -- reserved 02
            when x"1F" => sreg <= x"2291"; -- reserved 01
            when x"20" => sreg <= x"2907"; -- reserved xx
            when x"21" => sreg <= x"330b"; -- Array current control - reserved 08
            when x"22" => sreg <= x"350b"; -- reserved xx 
            when x"23" => sreg <= x"371d"; -- ADC control reserved 3f
            when x"24" => sreg <= x"3871"; -- ADC and Analog Common Mode Control - reserved 01
            when x"25" => sreg <= x"392a"; -- ADC Offdset Control - reserved 00
            when x"26" => sreg <= x"3c78"; -- COM12 (0x3C) 0x78	- reserved 68
            when x"27" => sreg <= x"4d40"; -- reserved xx
            when x"28" => sreg <= x"4e20"; -- reserved xx
            when x"29" => sreg <= x"6900"; -- GFIX (0x69) 0x00 Gains for channels
            when x"2A" => sreg <= x"6b4a"; -- PLL controll and regulator controll
            when x"2B" => sreg <= x"7410"; -- DG_Manu and Digital gain manual control
            when x"2C" => sreg <= x"8d4f"; -- reserved xx 
            when x"2D" => sreg <= x"8e00"; -- reserved xx
            when x"2E" => sreg <= x"8f00"; -- reserved xx
            when x"2F" => sreg <= x"9000"; -- reserved xx
            when x"30" => sreg <= x"9100"; -- reserved xx
            when x"31" => sreg <= x"9600"; -- reserved xx
            when x"32" => sreg <= x"9a00"; -- reserved xx
            when x"33" => sreg <= x"b084"; -- reserved xx
            when x"34" => sreg <= x"b10c"; -- ABLC enable
            when x"35" => sreg <= x"b20e"; -- reserved xx
            when x"36" => sreg <= x"b382"; -- ABLC Target
            when x"37" => sreg <= x"b80a"; -- reserved xx
			when x"38" => sreg <= x"1204";						 
			when x"39" => sreg <= x"8c02"; -- ENABLE RGB 444 IN xR GB format
			when x"3A" => sreg <= x"40d0"; -- ___________________1101___________bit[7:6]=11 - output range 00-FF, bit[5:4]=01 RGB 56, effective only when RGB444[1] is low (so not effective) 
			when x"3B" => sreg <= x"3a04"; -- Line buffer test option?
			when x"3C" => sreg <= x"1100"; --CLKRC  Prescaler - F_in/(Bit[5:0]+1), here = F_in/1
            when x"3D" => sreg <= x"13E0"; -- COM8: AEC/AGC/AWB off
			when x"3E" => sreg <= x"0000"; -- GAIN = 0
			when x"3F" => sreg <= x"1040"; -- AECH: ekspozycja
            when others => sreg <= x"ffff";
         end case;
      end if;
   end process;
end Behavioral;
