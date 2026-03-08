LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity project_reti_logiche is
    port (
        i_clk   : in std_logic;
        i_rst   : in std_logic;
        i_start : in std_logic;
        i_add   : in std_logic_vector(15 downto 0);
        i_k     : in std_logic_vector(9 downto 0);

        o_done  : out std_logic;

        o_mem_addr : out std_logic_vector(15 downto 0);
        i_mem_data : in std_logic_vector(7 downto 0);
        o_mem_data : out std_logic_vector(7 downto 0);
        o_mem_we   : out std_logic;
        o_mem_en   : out std_logic
    );
end project_reti_logiche;

architecture behavioral of project_reti_logiche is

component modulo1 is
    port(
        i_clk   : in std_logic;
        i_rst   : in std_logic;

        i_mem_data : in std_logic_vector(7 downto 0);

        sel_mux5 : in std_logic_vector(1 downto 0);
        c_load : in std_logic;
        w_attuale_load: in std_logic;
        w_save : in std_logic;
        sel_mux6 : in std_logic;
        sel_mux7 : in std_logic;

        o_mem_data : out std_logic_vector(7 downto 0);
        o_w_is_0 : out std_logic;
        o_c_is_0 : out std_logic
    );
end component modulo1;

component modulo2 is
    port(
        i_clk   : in std_logic;
        i_rst   : in std_logic;

        i_add   : in std_logic_vector(15 downto 0);

        r1_load : in std_logic;
        sel_mux1: in std_logic;
        sel_mux2: in std_logic;

        o_mem_addr : out std_logic_vector(15 downto 0)
    );
end component modulo2;

component modulo3 is
    port(
        i_clk   : in std_logic;
        i_rst   : in std_logic;

        i_k     : in std_logic_vector(9 downto 0);

        sel_mux3 : in std_logic;
        r3_load: in std_logic;
        sel_mux4: in std_logic;

        o_k_is_0 : out std_logic
    );
end component modulo3;

component FSM is
    port(
        i_clk   : in std_logic;
        i_rst   : in std_logic;
        i_start : in std_logic;

        o_k_is_0 : in std_logic;
        o_w_is_0 : in std_logic;
        o_c_is_0 : in std_logic;

        r1_load : out std_logic;
        sel_mux1: out std_logic;
        sel_mux2: out std_logic;
        sel_mux3 : out std_logic;
        r3_load: out std_logic;
        sel_mux4: out std_logic;
        sel_mux5 : out std_logic_vector(1 downto 0);
        c_load : out std_logic;
        w_attuale_load: out std_logic;
        w_save : out std_logic;
        sel_mux6 : out std_logic;
        sel_mux7 : out std_logic;

        o_mem_en : out std_logic;
        o_mem_we : out std_logic;
        o_done   : out std_logic

    );
end component FSM;

signal r1_load : std_logic;
signal sel_mux1 : std_logic;
signal sel_mux2: std_logic;
signal sel_mux3 : std_logic;
signal r3_load : std_logic;
signal sel_mux4 : std_logic;
signal sel_mux5 :  std_logic_vector(1 downto 0);
signal c_load :  std_logic;
signal w_attuale_load : std_logic;
signal w_save : std_logic;
signal sel_mux6: std_logic;
signal sel_mux7: std_logic;

signal o_k_is_0 : std_logic;
signal o_w_is_0 :  std_logic;
signal o_c_is_0: std_logic;

begin
    M1: modulo1 port map(
        i_clk       => i_clk,
        i_rst       =>i_rst,

        i_mem_data  =>i_mem_data,

        sel_mux5    => sel_mux5,
        c_load      => c_load,
        w_attuale_load =>w_attuale_load,
        w_save      => w_save,
        sel_mux6    => sel_mux6,
        sel_mux7    => sel_mux7,

        o_mem_data  =>o_mem_data,
        o_c_is_0    => o_c_is_0,
        o_w_is_0    => o_w_is_0
    );

    M2: modulo2 port map(
        i_clk       => i_clk,
        i_rst       =>i_rst,

        i_add       =>i_add,

        r1_load     => r1_load,
        sel_mux1    => sel_mux1,
        sel_mux2    => sel_mux2,

        o_mem_addr  => o_mem_addr
    );

    M3: modulo3 port map(
        i_clk       => i_clk,
        i_rst       =>i_rst,

        i_k         =>i_k,

        sel_mux3    => sel_mux3,
        r3_load     => r3_load,
        sel_mux4    => sel_mux4,

        o_k_is_0    => o_k_is_0

    );

    FSM0: FSM port map(
        i_clk       => i_clk,
        i_rst       =>i_rst,
        i_start     => i_start,

        o_c_is_0    => o_c_is_0,
        o_k_is_0    => o_k_is_0,
        o_w_is_0    => o_w_is_0,

        r1_load     => r1_load,
        sel_mux1    => sel_mux1,
        sel_mux2    => sel_mux2,
        sel_mux3    => sel_mux3,
        r3_load     => r3_load,
        sel_mux4    => sel_mux4,
        sel_mux5    => sel_mux5,
        c_load      => c_load,
        w_attuale_load =>w_attuale_load,
        w_save      => w_save,
        sel_mux6    => sel_mux6,
        sel_mux7    => sel_mux7,

        o_done      => o_done,
        o_mem_en    => o_mem_en,
        o_mem_we    => o_mem_we
    );
end behavioral;

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity modulo1 is
    port(
        i_clk   : in std_logic;
        i_rst   : in std_logic;

        i_mem_data : in std_logic_vector(7 downto 0);

        sel_mux5 : in std_logic_vector(1 downto 0);
        c_load : in std_logic;
        w_attuale_load: in std_logic;
        w_save : in std_logic;
        sel_mux6 : in std_logic;
        sel_mux7 : in std_logic;

        o_mem_data : out std_logic_vector(7 downto 0);
        o_w_is_0 : out std_logic;
        o_c_is_0 : out std_logic
    );
end modulo1;

architecture behavioral of modulo1 is
signal out_mux5 : std_logic_vector(7 downto 0);
signal out_mux6 : std_logic_vector(7 downto 0);
signal out_mux7 : std_logic_vector(7 downto 0);
signal c_minus : std_logic_vector(7 downto 0);
signal o_c: std_logic_vector(7 downto 0);
signal o_wa: std_logic_vector(7 downto 0);
signal o_w: std_logic_vector(7 downto 0);
begin
    with sel_mux5 select
        out_mux5 <= i_mem_data when "00",
                    "00011111" when "01",
                    c_minus when "10",
                    "00000000" when others;
    process(i_clk,i_rst)
    begin
        if i_rst = '1' then
            o_c <= (others => '0');
        elsif rising_edge(i_clk) then
            if (c_load = '1') then
                o_c <= out_mux5;
            end if;
        end if;
    end process;

    process(i_clk,i_rst)
    begin
        if i_rst = '1' then
            o_wa <= (others => '0');
        elsif rising_edge(i_clk) then
            if (w_attuale_load = '1') then
                o_wa <= out_mux5;
            end if;
        end if;
    end process;

    process(i_clk,i_rst)
    begin
        if i_rst = '1' then
            o_w <= (others => '0');
        elsif rising_edge(i_clk) then
            if (w_save = '1') then
                o_w <= out_mux5;
            end if;
        end if;
    end process;

    with sel_mux6 select
        out_mux6 <= o_wa when '0',
                    o_w when '1',
                    "XXXXXXXX" when others;

    o_mem_data<=out_mux6;

    o_w_is_0 <= '1' when (o_wa = "00000000") else '0';

    with sel_mux7 select
        out_mux7 <= "00000000" when '0',
                    "00000001" when '1',
                    "XXXXXXXX" when others;
    c_minus <= o_c - out_mux7;

    o_c_is_0<= '1' when (o_c = "00000000") else '0';
end behavioral;

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity modulo2 is
    port(
        i_clk   : in std_logic;
        i_rst   : in std_logic;

        i_add   : in std_logic_vector(15 downto 0);

        r1_load : in std_logic;
        sel_mux1: in std_logic;
        sel_mux2: in std_logic;

        o_mem_addr : out std_logic_vector(15 downto 0)
    );
end modulo2;

architecture behavioral of modulo2 is
signal out_mux1 : std_logic_vector (15 downto 0);
signal o_r1 : std_logic_vector (15 downto 0);
signal out_mux2 : std_logic_vector (15 downto 0);
signal add : std_logic_vector (15 downto 0);
begin
    with sel_mux1 select
        out_mux1 <= add when '0',
                    i_add when '1',
                    "XXXXXXXXXXXXXXXX" when others;

    process(i_clk,i_rst)
    begin
        if i_rst = '1' then
            o_r1 <= (others => '0');
        elsif rising_edge(i_clk) then
            if (r1_load = '1') then
                o_r1 <= out_mux1;
            end if;
        end if;
    end process;

    with sel_mux2 select
        out_mux2 <= "0000000000000000" when '0',
                    "0000000000000001" when '1',
                    "XXXXXXXXXXXXXXXX" when others;

    add <= o_r1 + out_mux2;

    o_mem_addr <= add;
end behavioral;

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity modulo3 is
    port(
       i_clk   : in std_logic;
        i_rst   : in std_logic;

        i_k     : in std_logic_vector(9 downto 0);

        sel_mux3 : in std_logic;
        r3_load: in std_logic;
        sel_mux4: in std_logic;

        o_k_is_0 : out std_logic
    );
end modulo3;

architecture behavioral of modulo3 is
signal out_mux3 : std_logic_vector (9 downto 0);
signal o_r3 : std_logic_vector (9 downto 0);
signal out_mux4 : std_logic_vector (9 downto 0);
signal sub : std_logic_vector (9 downto 0);
begin
    with sel_mux3 select
        out_mux3 <= sub when '0',
                    i_k when '1',
                    "XXXXXXXXXX" when others;

    process(i_clk,i_rst)
    begin
        if i_rst = '1' then
            o_r3 <= (others => '0');
        elsif rising_edge(i_clk) then
            if (r3_load = '1') then
                o_r3 <= out_mux3;
            end if;
        end if;
    end process;

    with sel_mux4 select
        out_mux4 <= "0000000000" when '0',
                    "0000000001" when '1',
                    "XXXXXXXXXX" when others;

    sub <= o_r3 - out_mux4;

    o_k_is_0 <= '1' when (sub = "0000000000") else '0';
end behavioral;

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity FSM is
    port(
        i_clk   : in std_logic;
        i_rst   : in std_logic;
        i_start : in std_logic;

        o_k_is_0 : in std_logic;
        o_w_is_0 : in std_logic;
        o_c_is_0 : in std_logic;

        r1_load : out std_logic;
        sel_mux1: out std_logic;
        sel_mux2: out std_logic;
        sel_mux3 : out std_logic;
        r3_load: out std_logic;
        sel_mux4: out std_logic;
        sel_mux5 : out std_logic_vector(1 downto 0);
        c_load : out std_logic;
        w_attuale_load: out std_logic;
        w_save : out std_logic;
        sel_mux6 : out std_logic;
        sel_mux7 : out std_logic;

        o_mem_en : out std_logic;
        o_mem_we : out std_logic;
        o_done   : out std_logic
    );
end FSM;

architecture behavioral of FSM is
    type S is (S0,S1,S2,S3,S4,S5,S7,S8,S9,S10,S11,S12,S13,S14,S15,S16,S17,S18,S19,S20,S21,S22,S23,S24,S25,FINE);
    signal currstate,nextstate : S;
begin
    process(i_clk,i_rst)
    begin
        if(i_rst='1') then
            currstate<=S0;
        --aggiunto per gestire il caso in cui rst e start vengono buttati giù contemporaneamente
        elsif(i_start='0') then
            currstate<=S0;
        --fine aggiunta
        elsif rising_edge(i_clk) then
            currstate <= nextstate;
        end if;
    end process;

    process(currstate,i_start,o_k_is_0,o_w_is_0,o_c_is_0)
    begin
        nextstate<=currstate;
        case currstate is

            when S0 =>
                if i_start = '1' then
                    nextstate <= S1;
                else
                    nextstate <= S0;
                end if;

            when S1 =>
                nextstate <= S2;

            when S2 =>
                if o_k_is_0='0' then
                    nextstate <=S3;
                else
                    nextstate <=FINE;
                end if;

            when FINE =>
                if i_start = '0' then
                    nextstate <= S0;
                else
                    nextstate <=FINE;
                end if;

            when S3 =>
                nextstate <= S4;

            when S4 =>
                if(o_w_is_0='0') then
                    nextstate <= S5;
                else
                    nextstate <= S23;
                end if;

            when S5 =>
                nextstate<= S7;

            when S7 =>
                nextstate <= S8;

            when S8=>
                if o_k_is_0='0' then
                    nextstate<=S9;
                else
                    nextstate<=FINE;
                end if;

            when S9=>
                nextstate<=S10;

            when S10=>
                nextstate<=S11;

            when S11 =>
                if(o_w_is_0='0') then
                    nextstate <= S5;
                else
                    nextstate <= S12;
                end if;

             when S12 =>
                nextstate <= S13;

             when S13 =>
                nextstate <=S14;

             when S14 =>
                if o_c_is_0 ='0' then
                    nextstate <= S15;
                else
                    nextstate <=S16;
                end if;

             when S15 =>
                if o_k_is_0='0' then
                    nextstate<=S9;
                else
                    nextstate<=FINE;
                end if;

              when S16 =>
                if o_k_is_0='0' then
                    nextstate<=S17;
                else
                    nextstate<=FINE;
                end if;

              when S17 =>
                nextstate <= S18;

              when S18 =>
                nextstate <= S19;

              when S19 =>
                if(o_w_is_0='0') then
                    nextstate <= S5;
                else
                    nextstate <= S20;
                end if;

              when S20 =>
                nextstate<=S21;

              when S21 =>
                nextstate<=S22;

              when S22 =>
                nextstate<=S16;

              when S23 =>
                nextstate <= S24;

              when S24 =>
                if o_k_is_0='0' then
                    nextstate<=S25;
                else
                    nextstate<=FINE;
                end if;

             when S25 =>
                nextstate <= S3; --modificato

        end case;
    end process;

    process(currstate)
    begin
        o_done      <= '0';
        o_mem_en    <= '0';
        o_mem_we    <= '0';


        r1_load     <= '0';
        sel_mux1    <= '0';
        sel_mux2    <= '0';

        sel_mux3    <= '0';
        sel_mux4    <= '0';
        r3_load     <='0';

        sel_mux5    <="00";
        c_load      <= '0';
        w_attuale_load<= '0';
        w_save      <='0';
        sel_mux6    <='0';
        sel_mux7    <='0';

        case currstate is

            when S0 =>

            when S1 =>
                r1_load <='1';
                sel_mux1 <='1';
                r3_load<='1';
                sel_mux3<='1';

            when S2 =>
                o_mem_en<='1';

            when S3 =>
                w_attuale_load<='1';

            when S4 =>

            when S5 =>
                w_save <= '1';

            when S7 =>
                r1_load<='1';
                sel_mux2<='1';
                r3_load<='1';
                sel_mux4<='1';
                w_attuale_load<='1';
                sel_mux5<="01";
                c_load <= '1';

            when S8 =>
                o_mem_en<='1';
                o_mem_we<='1';

            when S9 =>
                r1_load<='1';
                sel_mux2<='1';
                o_mem_en<='1';

            when S10 =>
                w_attuale_load<='1';

            when S11 =>

            when S12 =>
                sel_mux6<='1';
                o_mem_en<='1';
                o_mem_we<='1';

            when S13 =>
                r1_load<='1';
                sel_mux2<='1';
                r3_load<='1';
                sel_mux4<='1';
                sel_mux5<="10";
                sel_mux7<='1';
                c_load<='1';
                w_attuale_load<='1';

            when S14 =>
                o_mem_en<='1';
                o_mem_we<='1';

            when S15 =>

            when S16 =>

            when S17 =>
                r1_load<='1';
                sel_mux2<='1';
                o_mem_en<='1';

            when S18 =>
                w_attuale_load<='1';

            when S19 =>

            when S20 =>
                sel_mux6<='1';
                o_mem_en<='1';
                o_mem_we<='1';

            when S21 =>
                r1_load<='1';
                sel_mux2<='1';
                sel_mux5<="11";
                w_attuale_load<='1';
                r3_load<='1';
                sel_mux4<='1';

            when S22 =>
                o_mem_we<='1';
                o_mem_en<='1';

            when S23 =>
                sel_mux5<="11";
                w_attuale_load <= '1';
                r1_load<='1';
                sel_mux2<='1';
                r3_load<='1';
                sel_mux4<='1';

            when S24 =>
                o_mem_en<='1';
                o_mem_we<='1';

            when S25 =>
                r1_load<='1';
                sel_mux2<='1';

                --non so se vada o meno
                o_mem_en<='1';

            when FINE =>
                o_done <= '1';
        end case;
    end process;
end behavioral;