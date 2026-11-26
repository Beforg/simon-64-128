library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_simon_v1 is
end entity tb_simon_v1;

architecture sim of tb_simon_v1 is
    component simon_top_v1 is
        port (
            clk        : in  std_logic;
            rst        : in  std_logic;
            start      : in  std_logic;
            key_we     : in  std_logic;
            key_addr   : in  std_logic_vector(1 downto 0);
            key_in     : in  std_logic_vector(31 downto 0);
            plaintext  : in  std_logic_vector(63 downto 0);
            ciphertext : out std_logic_vector(63 downto 0);
            done       : out std_logic
        );
    end component;

    constant CLK_PERIOD : time := 10 ns; -- 100 MHz na simulação

    signal clk        : std_logic := '0';
    signal rst        : std_logic := '1';
    signal start      : std_logic := '0';
    signal key_we     : std_logic := '0';
    signal key_addr   : std_logic_vector(1 downto 0)  := (others => '0');
    signal key_in     : std_logic_vector(31 downto 0) := (others => '0');
    signal plaintext  : std_logic_vector(63 downto 0) := (others => '0');
    signal ciphertext : std_logic_vector(63 downto 0);
    signal done       : std_logic;
    signal sim_done   : boolean := false;
begin
    -- Instância do DUT (Device Under Test)
    dut : simon_top_v1
        port map (
            clk        => clk,
            rst        => rst,
            start      => start,
            key_we     => key_we,
            key_addr   => key_addr,
            key_in     => key_in,
            plaintext  => plaintext,
            ciphertext => ciphertext,
            done       => done
        );

    -- Gerador de clock
    p_clk : process
    begin
        while not sim_done loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process p_clk;

    -- Processo de estímulos e verificação automática
    p_stim : process
        procedure run_vector (
            constant name_str  : in string;
            constant k3        : in std_logic_vector(31 downto 0);
            constant k2        : in std_logic_vector(31 downto 0);
            constant k1        : in std_logic_vector(31 downto 0);
            constant k0        : in std_logic_vector(31 downto 0);
            constant pt        : in std_logic_vector(63 downto 0);
            constant expected  : in std_logic_vector(63 downto 0)
        ) is
        begin
            -- 1. Reset para garantir estado INICIO
            rst      <= '1';
            start    <= '0';
            key_we   <= '0';
            plaintext <= pt;
            wait for 2 * CLK_PERIOD;
            wait until falling_edge(clk);
            rst <= '0';

            -- 2. Carga da chave em 4 ciclos (k0 -> k3)
            key_we <= '1';

            key_addr <= "00"; key_in <= k0;
            wait until rising_edge(clk);

            key_addr <= "01"; key_in <= k1;
            wait until rising_edge(clk);

            key_addr <= "10"; key_in <= k2;
            wait until rising_edge(clk);

            key_addr <= "11"; key_in <= k3;
            wait until rising_edge(clk);

            -- 3. Desativa escrita da chave e dá pulso de start
            wait until falling_edge(clk);
            key_we <= '0';
            start  <= '1';
            wait until rising_edge(clk);
            wait until falling_edge(clk);
            start  <= '0';

            -- 4. Aguarda o fim das 44 rodadas
            wait until done = '1';
            wait for 1 ns;

            -- 5. Comparação automática com o Golden Vector
            if ciphertext = expected then
                report "[APROVADO] " & name_str severity note;
            else
                report "[REPROVADO] " & name_str &
                       " - Saida obtida difere do esperado!" severity error;
            end if;

            wait for 2 * CLK_PERIOD;
        end procedure run_vector;
    begin
        -- Vetor oficial do SIMON-64/128 (golden_vectors.txt)
        run_vector(
            name_str => "SIMON64_128_OFFICIAL",
            k3       => x"1B1A1918",
            k2       => x"13121110",
            k1       => x"0B0A0908",
            k0       => x"03020100",
            pt       => x"656B696C20646E75",
            expected => x"44C8FC20B9DFA07A"
        );

        report "Fim da simulacao." severity note;
        sim_done <= true;
        wait;
    end process p_stim;
end architecture sim;
