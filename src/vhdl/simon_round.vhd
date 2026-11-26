library ieee;
use ieee.std_logic_1164.all;

entity simon_round is
    port (
        x_in      : in  std_logic_vector(31 downto 0);
        y_in      : in  std_logic_vector(31 downto 0);
        round_key : in  std_logic_vector(31 downto 0);
        x_out     : out std_logic_vector(31 downto 0);
        y_out     : out std_logic_vector(31 downto 0)
    );
end entity simon_round;

architecture rtl of simon_round is
    signal rot1, rot8, rot2 : std_logic_vector(31 downto 0);
    signal f_out            : std_logic_vector(31 downto 0);
begin
    -- Rotações circulares à esquerda concatenando os bits
    rot1 <= x_in(30 downto 0) & x_in(31);
    rot8 <= x_in(23 downto 0) & x_in(31 downto 24);
    rot2 <= x_in(29 downto 0) & x_in(31 downto 30);

    -- Função F(x) e atualização Feistel
    f_out <= (rot1 and rot8) xor rot2;
    x_out <= y_in xor f_out xor round_key;
    y_out <= x_in;
end architecture rtl;