library ieee;
use ieee.std_logic_1164.all;

entity simon_v4 is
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
end entity simon_v4;

architecture structural of simon_v4 is
    ----------------------------------------------------------------------------
    component simon_key_step is
        port (
            k3_in     : in  std_logic_vector(31 downto 0);
            k2_in     : in  std_logic_vector(31 downto 0);
            k1_in     : in  std_logic_vector(31 downto 0);
            k0_in     : in  std_logic_vector(31 downto 0);
            z_bit     : in  std_logic;
            round_key : out std_logic_vector(31 downto 0);
            k3_out    : out std_logic_vector(31 downto 0);
            k2_out    : out std_logic_vector(31 downto 0);
            k1_out    : out std_logic_vector(31 downto 0);
            k0_out    : out std_logic_vector(31 downto 0)
        );
    end component;

    component simon_round is
        port (
            x_in      : in  std_logic_vector(31 downto 0);
            y_in      : in  std_logic_vector(31 downto 0);
            round_key : in  std_logic_vector(31 downto 0);
            x_out     : out std_logic_vector(31 downto 0);
            y_out     : out std_logic_vector(31 downto 0)
        );
    end component;

    ----------------------------------------------------------------------------
    constant SIMON_Z3 : std_logic_vector(63 downto 0) := x"FC2CE51207A635DB";

    type word32_reg_t  is array (1 to 44) of std_logic_vector(31 downto 0);
    type word32_comb_t is array (0 to 43) of std_logic_vector(31 downto 0);

    signal x_pipe, y_pipe             : word32_reg_t;
    signal x_in_s, y_in_s             : word32_comb_t;

    signal k3_pipe, k2_pipe           : word32_comb_t;
    signal k1_pipe, k0_pipe           : word32_comb_t;

    signal c_x, c_y                   : word32_comb_t;
    signal c_k3, c_k2, c_k1, c_k0     : word32_comb_t;
    signal c_rk                       : word32_comb_t;

    signal v_pipe                     : std_logic_vector(1 to 44);
begin
    ----------------------------------------------------------------------------
    x_in_s(0) <= plaintext(63 downto 32);
    y_in_s(0) <= plaintext(31 downto 0);

    gen_wires : for i in 1 to 43 generate
        x_in_s(i) <= x_pipe(i);
        y_in_s(i) <= y_pipe(i);
    end generate gen_wires;

    ----------------------------------------------------------------------------
    gen_pipeline : for i in 0 to 43 generate
        u_key : simon_key_step
            port map (
                k3_in     => k3_pipe(i),
                k2_in     => k2_pipe(i),
                k1_in     => k1_pipe(i),
                k0_in     => k0_pipe(i),
                z_bit     => SIMON_Z3(i),
                round_key => c_rk(i),
                k3_out    => c_k3(i),
                k2_out    => c_k2(i),
                k1_out    => c_k1(i),
                k0_out    => c_k0(i)
            );

        u_round : simon_round
            port map (
                x_in      => x_in_s(i),
                y_in      => y_in_s(i),
                round_key => c_rk(i),
                x_out     => c_x(i),
                y_out     => c_y(i)
            );
    end generate gen_pipeline;

    ----------------------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            v_pipe <= (others => '0');

            for i in 1 to 44 loop
                x_pipe(i) <= (others => '0');
                y_pipe(i) <= (others => '0');
            end loop;

            for i in 0 to 43 loop
                k3_pipe(i) <= (others => '0');
                k2_pipe(i) <= (others => '0');
                k1_pipe(i) <= (others => '0');
                k0_pipe(i) <= (others => '0');
            end loop;
        elsif rising_edge(clk) then
            v_pipe(1) <= start;
            for i in 1 to 43 loop
                v_pipe(i + 1) <= v_pipe(i);
            end loop;

            for i in 0 to 43 loop
                x_pipe(i + 1) <= c_x(i);
                y_pipe(i + 1) <= c_y(i);
            end loop;

            for i in 0 to 42 loop
                k3_pipe(i + 1) <= c_k3(i);
                k2_pipe(i + 1) <= c_k2(i);
                k1_pipe(i + 1) <= c_k1(i);
                k0_pipe(i + 1) <= c_k0(i);
            end loop;

            if key_we = '1' then
                case key_addr is
                    when "00"   => k0_pipe(0) <= key_in;
                    when "01"   => k1_pipe(0) <= key_in;
                    when "10"   => k2_pipe(0) <= key_in;
                    when others => k3_pipe(0) <= key_in;
                end case;
            end if;
        end if;
    end process;

    ----------------------------------------------------------------------------
    ciphertext <= x_pipe(44) & y_pipe(44);
    done       <= v_pipe(44);
end architecture structural;
