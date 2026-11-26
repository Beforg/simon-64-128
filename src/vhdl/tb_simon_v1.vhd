-- ============================================================================
-- Testbench para Validação Automatizada do SIMON-64/128 (Variação 1 - Iterativa)
-- ============================================================================
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_simon_v1 is
-- Entidade vazia para simulação independente
end tb_simon_v1;

architecture sim of tb_simon_v1 is
    -- Sinais locais para conectar o testbench ao componente (DUT)
    signal clk_tb        : std_logic := '0';
    signal rst_tb        : std_logic := '0';
    signal start_tb      : std_logic := '0';
    signal key_we_tb     : std_logic := '0';
    signal key_addr_tb   : std_logic_vector(1 downto 0)  := (others => '0');
    signal key_in_tb     : std_logic_vector(31 downto 0) := (others => '0');
    signal plaintext_tb  : std_logic_vector(63 downto 0) := (others => '0');
    signal ciphertext_tb : std_logic_vector(63 downto 0);
    signal done_tb       : std_logic;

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

begin

    -- Instanciação do Dispositivo Sob Teste (DUT)
    dut: simon_top_v1
        port map (
            clk        => clk_tb,
            rst        => rst_tb,
            start      => start_tb,
            key_we     => key_we_tb,
            key_addr   => key_addr_tb,
            key_in     => key_in_tb,
            plaintext  => plaintext_tb,
            ciphertext => ciphertext_tb,
            done       => done_tb
        );

    -- Gerador Concorrente de Relógio (Clock com período de 20 ns)
    clk_process : process
    begin
        clk_tb <= '0'; wait for 10 ns;
        clk_tb <= '1'; wait for 10 ns;
    end process;

    -- Processo Sequencial de Aplicação de Estímulos e Verificação
    stim_proc: process
    begin
        report "--- INICIANDO TESTE DO SIMON-64/128 (V1 ITERATIVA) ---" severity note;

        -- ====================================================================
        -- Passo 1: Validar Inicialização e Reset
        -- ====================================================================
        rst_tb       <= '1';
        start_tb     <= '0';
        key_we_tb    <= '0';
        key_addr_tb  <= "00";
        key_in_tb    <= (others => '0');
        plaintext_tb <= (others => '0');
        wait until rising_edge(clk_tb);
        wait for 2 ns;

        assert (done_tb = '0' and ciphertext_tb = x"0000000000000000")
            report "ERRO CRITICO: Circuito nao zerou apos o Reset!"
            severity failure;

        report "Reset validado com sucesso." severity note;

        -- ====================================================================
        -- Passo 2: Vetor 1 - SIMON64_128_OFFICIAL
        -- Chave:      1B1A1918 13121110 0B0A0908 03020100
        -- Plaintext:  656B696C20646E75
        -- Esperado:   44C8FC20B9DFA07A
        -- ====================================================================
        rst_tb       <= '0';
        plaintext_tb <= x"656B696C20646E75";

        -- Carga da chave em 4 ciclos (32 bits por ciclo)
        key_we_tb <= '1';

        key_addr_tb <= "00"; key_in_tb <= x"03020100"; -- k0
        wait until rising_edge(clk_tb); wait for 2 ns;

        key_addr_tb <= "01"; key_in_tb <= x"0B0A0908"; -- k1
        wait until rising_edge(clk_tb); wait for 2 ns;

        key_addr_tb <= "10"; key_in_tb <= x"13121110"; -- k2
        wait until rising_edge(clk_tb); wait for 2 ns;

        key_addr_tb <= "11"; key_in_tb <= x"1B1A1918"; -- k3
        wait until rising_edge(clk_tb); wait for 2 ns;

        -- Pulso de start para iniciar as 44 rodadas
        key_we_tb <= '0';
        start_tb  <= '1';
        wait until rising_edge(clk_tb); wait for 2 ns;
        start_tb  <= '0';

        -- Aguarda conclusão da cifragem
        wait until done_tb = '1';
        wait for 2 ns;

        assert (ciphertext_tb = x"44C8FC20B9DFA07A")
            report "[REPROVADO] SIMON64_128_OFFICIAL: ciphertext divergente!"
            severity error;

        if ciphertext_tb = x"44C8FC20B9DFA07A" then
            report "[APROVADO] SIMON64_128_OFFICIAL" severity note;
        end if;

        -- ====================================================================
        -- Passo 3 em diante: Copiar o bloco do Passo 2 para os 4 vetores extras
        -- (pulsar rst_tb <= '1' por 1 ciclo antes de carregar cada novo vetor)
        -- ====================================================================

        report "--- FIM DO TESTE DO SIMON-64/128 (V1 ITERATIVA) ---" severity note;
        wait;
    end process;

end sim;
