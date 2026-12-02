library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity simon_top_v1 is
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
end entity simon_top_v1;

architecture structural of simon_top_v1 is
    -- Componentes ----------------------------------------
    component simon_ctrl is
        port (
            clk      : in  std_logic;
            rst      : in  std_logic;
            start    : in  std_logic;
            sel_init : out std_logic;
            enable   : out std_logic;
            done     : out std_logic;
            round    : out unsigned(5 downto 0)
        );
    end component;
    -- Key Step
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
    -- Round
    component simon_round is
        port (
            x_in      : in  std_logic_vector(31 downto 0);
            y_in      : in  std_logic_vector(31 downto 0);
            round_key : in  std_logic_vector(31 downto 0);
            x_out     : out std_logic_vector(31 downto 0);
            y_out     : out std_logic_vector(31 downto 0)
        );
    end component;

    --------------------------------------------------------------------------------
    constant SIMON_Z3 : std_logic_vector(63 downto 0) := x"FC2CE51207A635DB";

    -- Sinais do controle
    signal sel_init : std_logic;
    signal enable   : std_logic;
    signal round    : unsigned(5 downto 0);
    signal z_bit    : std_logic;

    -- Regs de dados e próximos valores
    signal reg_x, reg_y     : std_logic_vector(31 downto 0);
    signal next_x, next_y   : std_logic_vector(31 downto 0);

    -- Regs de chave e próximos valores
    signal reg_k3, reg_k2, reg_k1, reg_k0     : std_logic_vector(31 downto 0);
    signal next_k3, next_k2, next_k1, next_k0 : std_logic_vector(31 downto 0);
    signal round_key                          : std_logic_vector(31 downto 0);
begin
    -- Unidade de Controle
    u_ctrl : simon_ctrl
        port map (
            clk      => clk,
            rst      => rst,
            start    => start,
            sel_init => sel_init,
            enable   => enable,
            done     => done,
            round    => round
        );

    -- MUX 64x1 para extração do z_bit
    z_bit <= SIMON_Z3(to_integer(round));

    -- Bloco combinacional Key Schedule
    u_key : simon_key_step
        port map (
            k3_in     => reg_k3,
            k2_in     => reg_k2,
            k1_in     => reg_k1,
            k0_in     => reg_k0,
            z_bit     => z_bit,
            round_key => round_key,
            k3_out    => next_k3,
            k2_out    => next_k2,
            k1_out    => next_k1,
            k0_out    => next_k0
        );

    -- Bloco combinacional Rodada
    u_round : simon_round
        port map (
            x_in      => reg_x,
            y_in      => reg_y,
            round_key => round_key,
            x_out     => next_x,
            y_out     => next_y
        );

    -- Regs da Parte Operativa e carga de chave 32 bits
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
                    reg_x  <= next_x;
                    reg_y  <= next_y;
                    reg_k3 <= next_k3;
                    reg_k2 <= next_k2;
                    reg_k1 <= next_k1;
                    reg_k0 <= next_k0;
                end if;
            end if;
        end if;
    end process;
    ciphertext <= reg_x & reg_y;
end architecture structural;
