library ieee;
use ieee.std_logic_1164.all;

entity simon_top_v3 is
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
end entity simon_top_v3;

architecture structural of simon_top_v3 is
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

    type word32_chain_t is array (0 to 44) of std_logic_vector(31 downto 0);
    type word32_rk_t    is array (0 to 43) of std_logic_vector(31 downto 0);

    signal reg_x, reg_y                   : std_logic_vector(31 downto 0);
    signal reg_k3, reg_k2, reg_k1, reg_k0 : std_logic_vector(31 downto 0);
    signal reg_ct_x, reg_ct_y             : std_logic_vector(31 downto 0);
    signal v_reg, done_reg                : std_logic;

    signal x_c, y_c                       : word32_chain_t;
    signal k3_c, k2_c, k1_c, k0_c         : word32_chain_t;
    signal rk_c                           : word32_rk_t;
begin
    ----------------------------------------------------------------------------
    x_c(0)  <= reg_x;
    y_c(0)  <= reg_y;
    k3_c(0) <= reg_k3;
    k2_c(0) <= reg_k2;
    k1_c(0) <= reg_k1;
    k0_c(0) <= reg_k0;

    ----------------------------------------------------------------------------
    gen_44x : for i in 0 to 43 generate
        u_key : simon_key_step
            port map (
                k3_in     => k3_c(i),
                k2_in     => k2_c(i),
                k1_in     => k1_c(i),
                k0_in     => k0_c(i),
                z_bit     => SIMON_Z3(i),
                round_key => rk_c(i),
                k3_out    => k3_c(i + 1),
                k2_out    => k2_c(i + 1),
                k1_out    => k1_c(i + 1),
                k0_out    => k0_c(i + 1)
            );

        u_round : simon_round
            port map (
                x_in      => x_c(i),
                y_in      => y_c(i),
                round_key => rk_c(i),
                x_out     => x_c(i + 1),
                y_out     => y_c(i + 1)
            );
    end generate gen_44x;

    ----------------------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            reg_x    <= (others => '0');
            reg_y    <= (others => '0');
            reg_k3   <= (others => '0');
            reg_k2   <= (others => '0');
            reg_k1   <= (others => '0');
            reg_k0   <= (others => '0');
            reg_ct_x <= (others => '0');
            reg_ct_y <= (others => '0');
            v_reg    <= '0';
            done_reg <= '0';
        elsif rising_edge(clk) then
            if key_we = '1' then
                case key_addr is
                    when "00"   => reg_k0 <= key_in;
                    when "01"   => reg_k1 <= key_in;
                    when "10"   => reg_k2 <= key_in;
                    when others => reg_k3 <= key_in;
                end case;
            end if;

            if start = '1' then
                reg_x <= plaintext(63 downto 32);
                reg_y <= plaintext(31 downto 0);
            end if;

            v_reg    <= start;
            reg_ct_x <= x_c(44);
            reg_ct_y <= y_c(44);
            done_reg <= v_reg;
        end if;
    end process;

    ----------------------------------------------------------------------------
    ciphertext <= reg_ct_x & reg_ct_y;
    done       <= done_reg;
end architecture structural;