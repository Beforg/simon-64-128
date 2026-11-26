library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity simon_ctrl is
    port (
        clk      : in  std_logic;
        rst      : in  std_logic;
        start    : in  std_logic;
        sel_init : out std_logic;
        enable   : out std_logic;
        done     : out std_logic;
        round    : out unsigned(5 downto 0)
    );
end entity simon_ctrl;

architecture rtl of simon_ctrl is
    type state_t is (INICIO, CALCULO, PRONTO);
    signal state, next_state : state_t;
    signal round_reg         : unsigned(5 downto 0);
    signal round_fim         : std_logic;
    signal s_sel_init        : std_logic;
    signal s_enable          : std_logic;
begin
    -- Comparador (= 43)
    round_fim <= '1' when round_reg = to_unsigned(43, 6) else '0';

    -- Registrador de Estado + Contador de Rodadas
    p_seq : process(clk, rst)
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
    end process p_seq;

    -- Lógica de Próximo Estado
    p_next_state : process(state, start, round_fim)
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
    end process p_next_state;

    -- Lógica de Saídas (Moore)
    p_outputs : process(state)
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
    end process p_outputs;

    sel_init <= s_sel_init;
    enable   <= s_enable;
    round    <= round_reg;
end architecture rtl;
