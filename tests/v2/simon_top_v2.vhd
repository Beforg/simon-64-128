library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity simon_top_v2 is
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
end entity simon_top_v2;

architecture structural of simon_top_v2 is
    ----------------------------------------------------------------------------
    component simon_ctrl_v2 is
        port (
            clk       : in  std_logic;
            rst       : in  std_logic;
            start     : in  std_logic;
            sel_init  : out std_logic;
            enable    : out std_logic;
            done      : out std_logic;
            round_blk : out unsigned(3 downto 0)
        );
    end component;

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

    type word32_chain_t is array (0 to 4) of std_logic_vector(31 downto 0);
    type word32_rk_t    is array (0 to 3) of std_logic_vector(31 downto 0);

    signal sel_init  : std_logic;
    signal enable    : std_logic;
    signal round_blk : unsigned(3 downto 0);
    signal z_bits    : std_logic_vector(0 to 3);

    signal reg_x, reg_y                   : std_logic_vector(31 downto 0);
    signal reg_k3, reg_k2, reg_k1, reg_k0 : std_logic_vector(31 downto 0);

    signal x_c, y_c                       : word32_chain_t;
    signal k3_c, k2_c, k1_c, k0_c         : word32_chain_t;
    signal rk_c                           : word32_rk_t;
begin
    ----------------------------------------------------------------------------
    u_ctrl : simon_ctrl_v2
        port map (
            clk       => clk,
            rst       => rst,
            start     => start,
            sel_init  => sel_init,
            enable    => enable,
            done      => done,
            round_blk => round_blk
        );

    ----------------------------------------------------------------------------
    x_c(0)  <= reg_x;
    y_c(0)  <= reg_y;
    k3_c(0) <= reg_k3;
    k2_c(0) <= reg_k2;
    k1_c(0) <= reg_k1;
    k0_c(0) <= reg_k0;

    ----------------------------------------------------------------------------
    gen_4x : for i in 0 to 3 generate
        z_bits(i) <= SIMON_Z3(to_integer(round_blk) * 4 + i);

        u_key : simon_key_step
            port map (
                k3_in     => k3_c(i),
                k2_in     => k2_c(i),
                k1_in     => k1_c(i),
                k0_in     => k0_c(i),
                z_bit     => z_bits(i),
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
    end generate gen_4x;

    ----------------------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            reg_x  <= (others => '0');
            reg_y  <= (others => '0');
            reg_k3 <= (others => '0');
            reg_k2 <= (others => '0');
            reg_k1 <= (others => '0');
            reg_k0 <= (others => '0');
        elsif rising_edge(clk) then
            if enable = '1' then
                if sel_init = '1' then
                    reg_x <= plaintext(63 downto 32);
                    reg_y <= plaintext(31 downto 0);
                    if key_we = '1' then
                        case key_addr is
                            when "00"   => reg_k0 <= key_in;
                            when "01"   => reg_k1 <= key_in;
                            when "10"   => reg_k2 <= key_in;
                            when others => reg_k3 <= key_in;
                        end case;
                    end if;
                else
                    reg_x  <= x_c(4);
                    reg_y  <= y_c(4);
                    reg_k3 <= k3_c(4);
                    reg_k2 <= k2_c(4);
                    reg_k1 <= k1_c(4);
                    reg_k0 <= k0_c(4);
                end if;
            end if;
        end if;
    end process;

    ----------------------------------------------------------------------------
    ciphertext <= reg_x & reg_y;
end architecture structural;