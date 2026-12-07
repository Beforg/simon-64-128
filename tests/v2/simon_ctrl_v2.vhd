library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity simon_ctrl_v2 is
    port (
        clk       : in  std_logic;
        rst       : in  std_logic;
        start     : in  std_logic;
        sel_init  : out std_logic;
        enable    : out std_logic;
        done      : out std_logic;
        round_blk : out unsigned(3 downto 0)
    );
end entity simon_ctrl_v2;

architecture rtl of simon_ctrl_v2 is
    type state_t is (INICIO, CALCULO, PRONTO);
    signal state, next_state : state_t;
    signal round_reg         : unsigned(3 downto 0);
    signal round_fim         : std_logic;
    signal s_sel_init        : std_logic;
    signal s_enable          : std_logic;
begin
    ----------------------------------------------------------------------------
    round_fim <= '1' when round_reg = to_unsigned(10, 4) else '0';

    ----------------------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            state     <= INICIO;
            round_reg <= (others => '0');
        elsif rising_edge(clk) then
            state <= next_state;
            if s_enable = '1' then
                if s_sel_init = '1' then
                    round_reg <= (others => '0');
                else
                    round_reg <= round_reg + 1;
                end if;
            end if;
        end if;
    end process;

    ----------------------------------------------------------------------------
    process(state, start, round_fim)
    begin
        next_state <= state;

        case state is
            when INICIO =>
                if start = '1' then
                    next_state <= CALCULO;
                end if;

            when CALCULO =>
                if round_fim = '1' then
                    next_state <= PRONTO;
                end if;

            when PRONTO =>
                if start = '1' then
                    next_state <= INICIO;
                end if;
        end case;
    end process;

    ----------------------------------------------------------------------------
    process(state)
    begin
        s_sel_init <= '0';
        s_enable   <= '0';
        done       <= '0';

        case state is
            when INICIO =>
                s_sel_init <= '1';
                s_enable   <= '1';
                done       <= '0';

            when CALCULO =>
                s_sel_init <= '0';
                s_enable   <= '1';
                done       <= '0';

            when PRONTO =>
                s_sel_init <= '0';
                s_enable   <= '0';
                done       <= '1';
        end case;
    end process;

    ----------------------------------------------------------------------------
    sel_init  <= s_sel_init;
    enable    <= s_enable;
    round_blk <= round_reg;
end architecture rtl;