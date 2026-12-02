library ieee;
use ieee.std_logic_1164.all;

entity simon_key_step is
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
end entity simon_key_step;

architecture rtl of simon_key_step is
    constant SIMON_C : std_logic_vector(31 downto 0) := x"FFFFFFFC";
    signal rot3      : std_logic_vector(31 downto 0);
    signal tmp_xor   : std_logic_vector(31 downto 0);
    signal rot1      : std_logic_vector(31 downto 0);
    signal z_ext     : std_logic_vector(31 downto 0);
begin
    -- Nossa subchave da rodada atual
    round_key <= k0_in;

    -- Rotações à direita (concatenando) e XOR reaproveitado
    rot3    <= k3_in(2 downto 0) & k3_in(31 downto 3);
    tmp_xor <= rot3 xor k1_in;
    rot1    <= tmp_xor(0) & tmp_xor(31 downto 1);

    -- Extensão do z_bit (32 bits p/ outra operacao)
    z_ext <= (31 downto 1 => '0') & z_bit;

    -- Nova palavra k3 e deslocamento de k
    k3_out <= k0_in xor tmp_xor xor rot1 xor SIMON_C xor z_ext;
    k2_out <= k3_in;
    k1_out <= k2_in;
    k0_out <= k1_in;
end architecture rtl;
