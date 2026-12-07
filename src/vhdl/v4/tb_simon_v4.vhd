library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_simon_v4 is
end tb_simon_v4;

architecture sim of tb_simon_v4 is
    signal clk_tb        : std_logic := '0';
    signal rst_tb        : std_logic := '0';
    signal start_tb      : std_logic := '0';
    signal key_we_tb     : std_logic := '0';
    signal key_addr_tb   : std_logic_vector(1 downto 0)  := (others => '0');
    signal key_in_tb     : std_logic_vector(31 downto 0) := (others => '0');
    signal plaintext_tb  : std_logic_vector(63 downto 0) := (others => '0');
    signal ciphertext_tb : std_logic_vector(63 downto 0);
    signal done_tb       : std_logic;

    component simon_top_v4 is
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
    dut: simon_top_v4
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

    clk_process : process
    begin
        clk_tb <= '0'; wait for 10 ns;
        clk_tb <= '1'; wait for 10 ns;
    end process;

    process
    begin
        report "--- INICIANDO TESTE DO SIMON-64/128 (V4 PIPELINE) ---" severity note;

        ----------------------------------------------------------------------------
        -- Reset
        ----------------------------------------------------------------------------
        rst_tb       <= '1';
        start_tb     <= '0';
        key_we_tb    <= '0';
        key_addr_tb  <= "00";
        key_in_tb    <= (others => '0');
        plaintext_tb <= (others => '0');
        wait until rising_edge(clk_tb); wait for 2 ns;

        assert (done_tb = '0' and ciphertext_tb = x"0000000000000000")
            report "ERRO: Circuito nao zerou apos o Reset!"
            severity failure;

        ----------------------------------------------------------------------------
        -- Vetor 1: SIMON64_128_OFFICIAL
        ----------------------------------------------------------------------------
        rst_tb       <= '0';
        plaintext_tb <= x"656B696C20646E75";
        key_we_tb    <= '1';
        key_addr_tb  <= "00"; key_in_tb <= x"03020100"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "01"; key_in_tb <= x"0B0A0908"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "10"; key_in_tb <= x"13121110"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "11"; key_in_tb <= x"1B1A1918"; wait until rising_edge(clk_tb); wait for 2 ns;

        key_we_tb <= '0';
        start_tb  <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;
        start_tb  <= '0';

        wait until done_tb = '1'; wait for 2 ns;
        assert (ciphertext_tb = x"44C8FC20B9DFA07A")
            report "[REPROVADO] SIMON64_128_OFFICIAL" severity error;
        if ciphertext_tb = x"44C8FC20B9DFA07A" then
            report "[APROVADO] SIMON64_128_OFFICIAL" severity note;
        end if;

        ----------------------------------------------------------------------------
        -- Vetor 2: SIMON64_128_ZERO_PLAIN
        ----------------------------------------------------------------------------
        rst_tb <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;
        rst_tb <= '0';

        plaintext_tb <= x"0000000000000000";
        key_we_tb    <= '1';
        key_addr_tb  <= "00"; key_in_tb <= x"03020100"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "01"; key_in_tb <= x"0B0A0908"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "10"; key_in_tb <= x"13121110"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "11"; key_in_tb <= x"1B1A1918"; wait until rising_edge(clk_tb); wait for 2 ns;

        key_we_tb <= '0';
        start_tb  <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;
        start_tb  <= '0';

        wait until done_tb = '1'; wait for 2 ns;
        assert (ciphertext_tb = x"97EEB55290AABC32")
            report "[REPROVADO] SIMON64_128_ZERO_PLAIN" severity error;
        if ciphertext_tb = x"97EEB55290AABC32" then
            report "[APROVADO] SIMON64_128_ZERO_PLAIN" severity note;
        end if;

        ----------------------------------------------------------------------------
        -- Vetor 3: SIMON64_128_ZERO_KEY
        ----------------------------------------------------------------------------
        rst_tb <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;
        rst_tb <= '0';

        plaintext_tb <= x"656B696C20646E75";
        key_we_tb    <= '1';
        key_addr_tb  <= "00"; key_in_tb <= x"00000000"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "01"; key_in_tb <= x"00000000"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "10"; key_in_tb <= x"00000000"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "11"; key_in_tb <= x"00000000"; wait until rising_edge(clk_tb); wait for 2 ns;

        key_we_tb <= '0';
        start_tb  <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;
        start_tb  <= '0';

        wait until done_tb = '1'; wait for 2 ns;
        assert (ciphertext_tb = x"2ADD22B74AAEDAC1")
            report "[REPROVADO] SIMON64_128_ZERO_KEY" severity error;
        if ciphertext_tb = x"2ADD22B74AAEDAC1" then
            report "[APROVADO] SIMON64_128_ZERO_KEY" severity note;
        end if;

        ----------------------------------------------------------------------------
        -- Vetor 4: SIMON64_128_ALT_PATTERN
        ----------------------------------------------------------------------------
        rst_tb <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;
        rst_tb <= '0';

        plaintext_tb <= x"55555555AAAAAAAA";
        key_we_tb    <= '1';
        key_addr_tb  <= "00"; key_in_tb <= x"55555555"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "01"; key_in_tb <= x"AAAAAAAA"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "10"; key_in_tb <= x"55555555"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "11"; key_in_tb <= x"AAAAAAAA"; wait until rising_edge(clk_tb); wait for 2 ns;

        key_we_tb <= '0';
        start_tb  <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;
        start_tb  <= '0';

        wait until done_tb = '1'; wait for 2 ns;
        assert (ciphertext_tb = x"1FF2AB25B0A01C4A")
            report "[REPROVADO] SIMON64_128_ALT_PATTERN" severity error;
        if ciphertext_tb = x"1FF2AB25B0A01C4A" then
            report "[APROVADO] SIMON64_128_ALT_PATTERN" severity note;
        end if;

        ----------------------------------------------------------------------------
        -- Vetor 5: SIMON64_128_RANDOM_1
        ----------------------------------------------------------------------------
        rst_tb <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;
        rst_tb <= '0';

        plaintext_tb <= x"0123456789ABCDEF";
        key_we_tb    <= '1';
        key_addr_tb  <= "00"; key_in_tb <= x"9ABCDEF0"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "01"; key_in_tb <= x"12345678"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "10"; key_in_tb <= x"CAFEBABE"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb  <= "11"; key_in_tb <= x"DEADBEEF"; wait until rising_edge(clk_tb); wait for 2 ns;

        key_we_tb <= '0';
        start_tb  <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;
        start_tb  <= '0';

        wait until done_tb = '1'; wait for 2 ns;
        assert (ciphertext_tb = x"3B707D90128C5400")
            report "[REPROVADO] SIMON64_128_RANDOM_1" severity error;
        if ciphertext_tb = x"3B707D90128C5400" then
            report "[APROVADO] SIMON64_128_RANDOM_1" severity note;
        end if;

        ----------------------------------------------------------------------------
        -- Teste 6: Fluxo Continuo (Vetores 1 e 2 em ciclos consecutivos)
        ----------------------------------------------------------------------------
        rst_tb <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;
        rst_tb <= '0';

        key_we_tb   <= '1';
        key_addr_tb <= "00"; key_in_tb <= x"03020100"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb <= "01"; key_in_tb <= x"0B0A0908"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb <= "10"; key_in_tb <= x"13121110"; wait until rising_edge(clk_tb); wait for 2 ns;
        key_addr_tb <= "11"; key_in_tb <= x"1B1A1918"; wait until rising_edge(clk_tb); wait for 2 ns;

        key_we_tb    <= '0';
        plaintext_tb <= x"656B696C20646E75";
        start_tb     <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;

        plaintext_tb <= x"0000000000000000";
        start_tb     <= '1'; wait until rising_edge(clk_tb); wait for 2 ns;

        start_tb <= '0';

        wait until done_tb = '1'; wait for 2 ns;
        assert (ciphertext_tb = x"44C8FC20B9DFA07A")
            report "[REPROVADO] PIPELINE_CONTINUO_BLOCO_1" severity error;
        if ciphertext_tb = x"44C8FC20B9DFA07A" then
            report "[APROVADO] PIPELINE_CONTINUO_BLOCO_1" severity note;
        end if;

        wait until rising_edge(clk_tb); wait for 2 ns;
        assert (done_tb = '1' and ciphertext_tb = x"97EEB55290AABC32")
            report "[REPROVADO] PIPELINE_CONTINUO_BLOCO_2" severity error;
        if (done_tb = '1' and ciphertext_tb = x"97EEB55290AABC32") then
            report "[APROVADO] PIPELINE_CONTINUO_BLOCO_2" severity note;
        end if;

        report "--- FIM DO TESTE DO SIMON-64/128 (V4) ---" severity note;
        wait;
    end process;

end sim;
