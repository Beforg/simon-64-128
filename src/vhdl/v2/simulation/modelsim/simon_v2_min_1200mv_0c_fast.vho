-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.0.0 Build 156 04/24/2013 SJ Web Edition"

-- DATE "12/07/2026 14:55:22"

-- 
-- Device: Altera EP3C25F324C6 Package FBGA324
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	simon_top_v2 IS
    PORT (
	clk : IN std_logic;
	rst : IN std_logic;
	start : IN std_logic;
	key_we : IN std_logic;
	key_addr : IN std_logic_vector(1 DOWNTO 0);
	key_in : IN std_logic_vector(31 DOWNTO 0);
	plaintext : IN std_logic_vector(63 DOWNTO 0);
	ciphertext : OUT std_logic_vector(63 DOWNTO 0);
	done : OUT std_logic
	);
END simon_top_v2;

-- Design Ports Information
-- ciphertext[0]	=>  Location: PIN_A1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[1]	=>  Location: PIN_L4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[2]	=>  Location: PIN_N11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[3]	=>  Location: PIN_A4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[4]	=>  Location: PIN_T18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[5]	=>  Location: PIN_K18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[6]	=>  Location: PIN_L2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[7]	=>  Location: PIN_H17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[8]	=>  Location: PIN_M14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[9]	=>  Location: PIN_F10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[10]	=>  Location: PIN_U5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[11]	=>  Location: PIN_H15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[12]	=>  Location: PIN_U7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[13]	=>  Location: PIN_U4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[14]	=>  Location: PIN_T8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[15]	=>  Location: PIN_M18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[16]	=>  Location: PIN_L1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[17]	=>  Location: PIN_M3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[18]	=>  Location: PIN_P11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[19]	=>  Location: PIN_U6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[20]	=>  Location: PIN_H2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[21]	=>  Location: PIN_B1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[22]	=>  Location: PIN_R11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[23]	=>  Location: PIN_D5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[24]	=>  Location: PIN_U16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[25]	=>  Location: PIN_E7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[26]	=>  Location: PIN_L16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[27]	=>  Location: PIN_K1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[28]	=>  Location: PIN_G17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[29]	=>  Location: PIN_U11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[30]	=>  Location: PIN_C3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[31]	=>  Location: PIN_L17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[32]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[33]	=>  Location: PIN_B15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[34]	=>  Location: PIN_B12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[35]	=>  Location: PIN_G14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[36]	=>  Location: PIN_A11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[37]	=>  Location: PIN_C10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[38]	=>  Location: PIN_E17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[39]	=>  Location: PIN_E12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[40]	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[41]	=>  Location: PIN_E11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[42]	=>  Location: PIN_A12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[43]	=>  Location: PIN_D18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[44]	=>  Location: PIN_V12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[45]	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[46]	=>  Location: PIN_H14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[47]	=>  Location: PIN_B7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[48]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[49]	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[50]	=>  Location: PIN_V7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[51]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[52]	=>  Location: PIN_C1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[53]	=>  Location: PIN_D10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[54]	=>  Location: PIN_B11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[55]	=>  Location: PIN_F9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[56]	=>  Location: PIN_U8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[57]	=>  Location: PIN_F11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[58]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[59]	=>  Location: PIN_C12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[60]	=>  Location: PIN_U12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[61]	=>  Location: PIN_E10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[62]	=>  Location: PIN_U13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ciphertext[63]	=>  Location: PIN_A8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- done	=>  Location: PIN_C9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[0]	=>  Location: PIN_U10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_F2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_F1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[1]	=>  Location: PIN_V10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[2]	=>  Location: PIN_P12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[3]	=>  Location: PIN_C16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[4]	=>  Location: PIN_T17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[5]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[6]	=>  Location: PIN_R2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[7]	=>  Location: PIN_M1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[8]	=>  Location: PIN_E13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[9]	=>  Location: PIN_V13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[10]	=>  Location: PIN_R8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[11]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[12]	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[13]	=>  Location: PIN_P18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[14]	=>  Location: PIN_G18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[15]	=>  Location: PIN_R18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[16]	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[17]	=>  Location: PIN_L3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[18]	=>  Location: PIN_D12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[19]	=>  Location: PIN_V4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[20]	=>  Location: PIN_P1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[21]	=>  Location: PIN_P10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[22]	=>  Location: PIN_V15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[23]	=>  Location: PIN_F13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[24]	=>  Location: PIN_L18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[25]	=>  Location: PIN_K2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[26]	=>  Location: PIN_L14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[27]	=>  Location: PIN_K17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[28]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[29]	=>  Location: PIN_V6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[30]	=>  Location: PIN_J13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[31]	=>  Location: PIN_R17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[32]	=>  Location: PIN_V14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[33]	=>  Location: PIN_V11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[34]	=>  Location: PIN_M17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[35]	=>  Location: PIN_A3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[36]	=>  Location: PIN_C18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[37]	=>  Location: PIN_H6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[38]	=>  Location: PIN_U15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[39]	=>  Location: PIN_N16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[40]	=>  Location: PIN_L6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[41]	=>  Location: PIN_F8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[42]	=>  Location: PIN_H1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[43]	=>  Location: PIN_L15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[44]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[45]	=>  Location: PIN_M2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[46]	=>  Location: PIN_H13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[47]	=>  Location: PIN_K5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[48]	=>  Location: PIN_U14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[49]	=>  Location: PIN_H16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[50]	=>  Location: PIN_H18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[51]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[52]	=>  Location: PIN_N9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[53]	=>  Location: PIN_A2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[54]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[55]	=>  Location: PIN_B2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[56]	=>  Location: PIN_G13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[57]	=>  Location: PIN_P17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[58]	=>  Location: PIN_T11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[59]	=>  Location: PIN_L13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[60]	=>  Location: PIN_U9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[61]	=>  Location: PIN_V9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[62]	=>  Location: PIN_N10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- plaintext[63]	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- start	=>  Location: PIN_B3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[0]	=>  Location: PIN_E9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_addr[1]	=>  Location: PIN_C5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_we	=>  Location: PIN_A5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_addr[0]	=>  Location: PIN_B5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[28]	=>  Location: PIN_G6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[24]	=>  Location: PIN_C7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[23]	=>  Location: PIN_P9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[16]	=>  Location: PIN_A6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[22]	=>  Location: PIN_F3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[30]	=>  Location: PIN_C14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[31]	=>  Location: PIN_D7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[29]	=>  Location: PIN_D2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[25]	=>  Location: PIN_B6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[17]	=>  Location: PIN_V8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[1]	=>  Location: PIN_F6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[18]	=>  Location: PIN_C2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[26]	=>  Location: PIN_E6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[2]	=>  Location: PIN_P8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[19]	=>  Location: PIN_N18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[27]	=>  Location: PIN_N17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[3]	=>  Location: PIN_D9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[20]	=>  Location: PIN_F18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[4]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[21]	=>  Location: PIN_D3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[5]	=>  Location: PIN_E8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[6]	=>  Location: PIN_V5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[7]	=>  Location: PIN_D14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[8]	=>  Location: PIN_B4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[9]	=>  Location: PIN_L5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[10]	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[11]	=>  Location: PIN_A7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[12]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[13]	=>  Location: PIN_F7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[14]	=>  Location: PIN_B8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key_in[15]	=>  Location: PIN_D16,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF simon_top_v2 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_start : std_logic;
SIGNAL ww_key_we : std_logic;
SIGNAL ww_key_addr : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_key_in : std_logic_vector(31 DOWNTO 0);
SIGNAL ww_plaintext : std_logic_vector(63 DOWNTO 0);
SIGNAL ww_ciphertext : std_logic_vector(63 DOWNTO 0);
SIGNAL ww_done : std_logic;
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rst~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \gen_4x:2:u_round|x_out[7]~28_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[8]~29_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[18]~50_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[30]~75_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[0]~17_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[0]~18_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out[1]~6_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[7]~36_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[8]~39_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[11]~46_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[12]~48_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[12]~49_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[14]~53_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[16]~57_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[17]~60_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[19]~65_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[20]~67_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[20]~68_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[20]~69_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[23]~77_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[24]~80_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[25]~82_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[26]~85_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[27]~88_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[29]~94_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[28]~96_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out[0]~29_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out[0]~30_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[15]~5_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~58_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~74_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~46_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~50_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[8]~28_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~53_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~58_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~60_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~101_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~74_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~89_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~94_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~101_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~110_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~126_combout\ : std_logic;
SIGNAL \Mux3~0_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[1]~16_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~20_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~27_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~123_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~39_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~40_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~41_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~42_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~50_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~63_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~67_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~78_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~80_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~83_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~95_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~101_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~102_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~108_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~114_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~115_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[8]~97_combout\ : std_logic;
SIGNAL \plaintext[5]~input_o\ : std_logic;
SIGNAL \plaintext[8]~input_o\ : std_logic;
SIGNAL \plaintext[9]~input_o\ : std_logic;
SIGNAL \plaintext[13]~input_o\ : std_logic;
SIGNAL \plaintext[17]~input_o\ : std_logic;
SIGNAL \plaintext[21]~input_o\ : std_logic;
SIGNAL \start~input_o\ : std_logic;
SIGNAL \key_addr[1]~input_o\ : std_logic;
SIGNAL \key_we~input_o\ : std_logic;
SIGNAL \ciphertext[0]~output_o\ : std_logic;
SIGNAL \ciphertext[1]~output_o\ : std_logic;
SIGNAL \ciphertext[2]~output_o\ : std_logic;
SIGNAL \ciphertext[3]~output_o\ : std_logic;
SIGNAL \ciphertext[4]~output_o\ : std_logic;
SIGNAL \ciphertext[5]~output_o\ : std_logic;
SIGNAL \ciphertext[6]~output_o\ : std_logic;
SIGNAL \ciphertext[7]~output_o\ : std_logic;
SIGNAL \ciphertext[8]~output_o\ : std_logic;
SIGNAL \ciphertext[9]~output_o\ : std_logic;
SIGNAL \ciphertext[10]~output_o\ : std_logic;
SIGNAL \ciphertext[11]~output_o\ : std_logic;
SIGNAL \ciphertext[12]~output_o\ : std_logic;
SIGNAL \ciphertext[13]~output_o\ : std_logic;
SIGNAL \ciphertext[14]~output_o\ : std_logic;
SIGNAL \ciphertext[15]~output_o\ : std_logic;
SIGNAL \ciphertext[16]~output_o\ : std_logic;
SIGNAL \ciphertext[17]~output_o\ : std_logic;
SIGNAL \ciphertext[18]~output_o\ : std_logic;
SIGNAL \ciphertext[19]~output_o\ : std_logic;
SIGNAL \ciphertext[20]~output_o\ : std_logic;
SIGNAL \ciphertext[21]~output_o\ : std_logic;
SIGNAL \ciphertext[22]~output_o\ : std_logic;
SIGNAL \ciphertext[23]~output_o\ : std_logic;
SIGNAL \ciphertext[24]~output_o\ : std_logic;
SIGNAL \ciphertext[25]~output_o\ : std_logic;
SIGNAL \ciphertext[26]~output_o\ : std_logic;
SIGNAL \ciphertext[27]~output_o\ : std_logic;
SIGNAL \ciphertext[28]~output_o\ : std_logic;
SIGNAL \ciphertext[29]~output_o\ : std_logic;
SIGNAL \ciphertext[30]~output_o\ : std_logic;
SIGNAL \ciphertext[31]~output_o\ : std_logic;
SIGNAL \ciphertext[32]~output_o\ : std_logic;
SIGNAL \ciphertext[33]~output_o\ : std_logic;
SIGNAL \ciphertext[34]~output_o\ : std_logic;
SIGNAL \ciphertext[35]~output_o\ : std_logic;
SIGNAL \ciphertext[36]~output_o\ : std_logic;
SIGNAL \ciphertext[37]~output_o\ : std_logic;
SIGNAL \ciphertext[38]~output_o\ : std_logic;
SIGNAL \ciphertext[39]~output_o\ : std_logic;
SIGNAL \ciphertext[40]~output_o\ : std_logic;
SIGNAL \ciphertext[41]~output_o\ : std_logic;
SIGNAL \ciphertext[42]~output_o\ : std_logic;
SIGNAL \ciphertext[43]~output_o\ : std_logic;
SIGNAL \ciphertext[44]~output_o\ : std_logic;
SIGNAL \ciphertext[45]~output_o\ : std_logic;
SIGNAL \ciphertext[46]~output_o\ : std_logic;
SIGNAL \ciphertext[47]~output_o\ : std_logic;
SIGNAL \ciphertext[48]~output_o\ : std_logic;
SIGNAL \ciphertext[49]~output_o\ : std_logic;
SIGNAL \ciphertext[50]~output_o\ : std_logic;
SIGNAL \ciphertext[51]~output_o\ : std_logic;
SIGNAL \ciphertext[52]~output_o\ : std_logic;
SIGNAL \ciphertext[53]~output_o\ : std_logic;
SIGNAL \ciphertext[54]~output_o\ : std_logic;
SIGNAL \ciphertext[55]~output_o\ : std_logic;
SIGNAL \ciphertext[56]~output_o\ : std_logic;
SIGNAL \ciphertext[57]~output_o\ : std_logic;
SIGNAL \ciphertext[58]~output_o\ : std_logic;
SIGNAL \ciphertext[59]~output_o\ : std_logic;
SIGNAL \ciphertext[60]~output_o\ : std_logic;
SIGNAL \ciphertext[61]~output_o\ : std_logic;
SIGNAL \ciphertext[62]~output_o\ : std_logic;
SIGNAL \ciphertext[63]~output_o\ : std_logic;
SIGNAL \done~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \reg_k3[8]~feeder_combout\ : std_logic;
SIGNAL \key_in[8]~input_o\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \rst~inputclkctrl_outclk\ : std_logic;
SIGNAL \u_ctrl|round_reg~0_combout\ : std_logic;
SIGNAL \u_ctrl|Selector1~0_combout\ : std_logic;
SIGNAL \u_ctrl|Selector1~1_combout\ : std_logic;
SIGNAL \u_ctrl|state.CALCULO~q\ : std_logic;
SIGNAL \u_ctrl|Selector2~0_combout\ : std_logic;
SIGNAL \u_ctrl|state.PRONTO~q\ : std_logic;
SIGNAL \u_ctrl|Add0~0_combout\ : std_logic;
SIGNAL \u_ctrl|Add0~2_combout\ : std_logic;
SIGNAL \u_ctrl|Selector0~0_combout\ : std_logic;
SIGNAL \u_ctrl|Selector0~1_combout\ : std_logic;
SIGNAL \u_ctrl|state.INICIO~4_combout\ : std_logic;
SIGNAL \u_ctrl|state.INICIO~q\ : std_logic;
SIGNAL \key_addr[0]~input_o\ : std_logic;
SIGNAL \reg_k1[30]~0_combout\ : std_logic;
SIGNAL \reg_k3[0]~0_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~70_combout\ : std_logic;
SIGNAL \key_in[26]~input_o\ : std_logic;
SIGNAL \reg_k1[30]~1_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~115_combout\ : std_logic;
SIGNAL \reg_k0[2]~feeder_combout\ : std_logic;
SIGNAL \key_in[2]~input_o\ : std_logic;
SIGNAL \reg_k0[28]~0_combout\ : std_logic;
SIGNAL \reg_k0[28]~1_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~57_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out[0]~128_combout\ : std_logic;
SIGNAL \reg_k1[0]~feeder_combout\ : std_logic;
SIGNAL \key_in[0]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[1]~11_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~85_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~86_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~84_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~87_combout\ : std_logic;
SIGNAL \reg_k3[21]~feeder_combout\ : std_logic;
SIGNAL \key_in[21]~input_o\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~89_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~124_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out[1]~139_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out[1]~32_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~51_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[17]~17_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~135_combout\ : std_logic;
SIGNAL \reg_k1[13]~feeder_combout\ : std_logic;
SIGNAL \key_in[13]~input_o\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~94_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~72_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~117_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~118_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~119_combout\ : std_logic;
SIGNAL \reg_k2[28]~feeder_combout\ : std_logic;
SIGNAL \key_in[28]~input_o\ : std_logic;
SIGNAL \reg_k2[0]~0_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[31]~14_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~111_combout\ : std_logic;
SIGNAL \key_in[31]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[12]~25_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~126_combout\ : std_logic;
SIGNAL \key_in[12]~input_o\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[1]~14_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~109_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~129_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~110_combout\ : std_logic;
SIGNAL \reg_k3[28]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[24]~15_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~102_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~110_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~117_combout\ : std_logic;
SIGNAL \key_in[22]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[20]~24_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~120_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~135_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~134_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~90_combout\ : std_logic;
SIGNAL \reg_k2[18]~feeder_combout\ : std_logic;
SIGNAL \key_in[18]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~78_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~80_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~81_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~82_combout\ : std_logic;
SIGNAL \reg_k2[15]~feeder_combout\ : std_logic;
SIGNAL \key_in[15]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~116_combout\ : std_logic;
SIGNAL \key_in[19]~input_o\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~104_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~105_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~130_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~74_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~138_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~76_combout\ : std_logic;
SIGNAL \reg_k3[18]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~96_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~18_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[14]~27_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~2_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~47_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~119_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~118_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[9]~20_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~125_combout\ : std_logic;
SIGNAL \key_in[9]~input_o\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[0]~8_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[0]~9_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~120_combout\ : std_logic;
SIGNAL \reg_k3[31]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~131_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~118_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~136_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~5_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~109_combout\ : std_logic;
SIGNAL \key_in[17]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~110_combout\ : std_logic;
SIGNAL \key_in[24]~input_o\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~92_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[3]~10_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~7_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~93_combout\ : std_logic;
SIGNAL \reg_k3[23]~feeder_combout\ : std_logic;
SIGNAL \key_in[23]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~76_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~126_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~107_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~120_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~121_combout\ : std_logic;
SIGNAL \key_in[5]~input_o\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out[1]~73_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~121_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~122_combout\ : std_logic;
SIGNAL \reg_k2[29]~feeder_combout\ : std_logic;
SIGNAL \key_in[29]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~127_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~54_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~111_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~115_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~53_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~55_combout\ : std_logic;
SIGNAL \reg_k3[12]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out[0]~26_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out[0]~31_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~98_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~99_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~100_combout\ : std_logic;
SIGNAL \reg_k3[25]~feeder_combout\ : std_logic;
SIGNAL \key_in[25]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[21]~7_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~75_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~77_combout\ : std_logic;
SIGNAL \reg_k2[14]~feeder_combout\ : std_logic;
SIGNAL \key_in[14]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~112_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~57_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~30_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~31_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~26_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~32_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~137_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~111_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[0]~10_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[0]~11_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[0]~12_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[0]~13_combout\ : std_logic;
SIGNAL \reg_k3[0]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~53_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~102_combout\ : std_logic;
SIGNAL \reg_k2[22]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~62_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~75_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~112_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~115_combout\ : std_logic;
SIGNAL \reg_k2[27]~feeder_combout\ : std_logic;
SIGNAL \key_in[27]~input_o\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~77_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~79_combout\ : std_logic;
SIGNAL \reg_k3[19]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~129_combout\ : std_logic;
SIGNAL \reg_k0[15]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~48_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~59_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~82_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~132_combout\ : std_logic;
SIGNAL \reg_k2[6]~feeder_combout\ : std_logic;
SIGNAL \key_in[6]~input_o\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~19_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~21_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~80_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~81_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~96_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~97_combout\ : std_logic;
SIGNAL \reg_k2[20]~feeder_combout\ : std_logic;
SIGNAL \key_in[20]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~106_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~79_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~86_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~87_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~88_combout\ : std_logic;
SIGNAL \reg_k2[17]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~57_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~58_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~6_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~113_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~141_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~56_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~59_combout\ : std_logic;
SIGNAL \reg_k3[13]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~71_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~100_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~73_combout\ : std_logic;
SIGNAL \reg_k2[13]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~91_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~61_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~133_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~62_combout\ : std_logic;
SIGNAL \reg_k2[10]~feeder_combout\ : std_logic;
SIGNAL \key_in[10]~input_o\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~86_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~97_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~49_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~52_combout\ : std_logic;
SIGNAL \reg_k2[7]~feeder_combout\ : std_logic;
SIGNAL \key_in[7]~input_o\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~71_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[0]~3_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~89_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~116_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~117_combout\ : std_logic;
SIGNAL \key_in[30]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~123_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~125_combout\ : std_logic;
SIGNAL \reg_k2[30]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~83_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~88_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~90_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~91_combout\ : std_logic;
SIGNAL \reg_k3[22]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~98_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~99_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~100_combout\ : std_logic;
SIGNAL \reg_k2[21]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~106_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~116_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~137_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~67_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~68_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[19]~21_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~69_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~70_combout\ : std_logic;
SIGNAL \reg_k2[12]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~98_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~132_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~133_combout\ : std_logic;
SIGNAL \reg_k1[11]~feeder_combout\ : std_logic;
SIGNAL \key_in[11]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~104_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[16]~6_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~55_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~54_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~56_combout\ : std_logic;
SIGNAL \reg_k2[8]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[0]~4_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~90_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~43_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~44_combout\ : std_logic;
SIGNAL \reg_k3[9]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[5]~1_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~122_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~77_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~78_combout\ : std_logic;
SIGNAL \key_in[3]~input_o\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~121_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[1]~15_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out[1]~17_combout\ : std_logic;
SIGNAL \reg_k3[1]~feeder_combout\ : std_logic;
SIGNAL \key_in[1]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[29]~8_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[27]~2_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~63_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~71_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~72_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~70_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~73_combout\ : std_logic;
SIGNAL \reg_k3[17]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~128_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~22_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~28_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~29_combout\ : std_logic;
SIGNAL \key_in[4]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~40_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~41_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~42_combout\ : std_logic;
SIGNAL \reg_k2[4]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~65_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~125_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~100_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~127_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~128_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~129_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~105_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~106_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~107_combout\ : std_logic;
SIGNAL \reg_k3[27]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[23]~4_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~114_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~51_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~49_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~52_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[7]~23_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~123_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~37_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~122_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~36_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~38_combout\ : std_logic;
SIGNAL \reg_k3[7]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~117_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out[0]~56_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out[0]~60_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~64_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out[1]~34_combout\ : std_logic;
SIGNAL \reg_k2[1]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~94_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~96_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~97_combout\ : std_logic;
SIGNAL \reg_k3[24]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~103_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~104_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~105_combout\ : std_logic;
SIGNAL \reg_k2[23]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~103_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~79_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~106_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~108_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~109_combout\ : std_logic;
SIGNAL \reg_k2[24]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~119_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~120_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~136_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~118_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~83_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~84_combout\ : std_logic;
SIGNAL \reg_k2[16]~feeder_combout\ : std_logic;
SIGNAL \key_in[16]~input_o\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~107_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[18]~19_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~108_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~61_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~124_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~60_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~62_combout\ : std_logic;
SIGNAL \reg_k3[14]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~105_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~76_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~37_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~38_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~39_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~130_combout\ : std_logic;
SIGNAL \reg_k1[2]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~84_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~131_combout\ : std_logic;
SIGNAL \reg_k1[29]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~101_combout\ : std_logic;
SIGNAL \u_ctrl|Add0~1_combout\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out[0]~27_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out[0]~28_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~121_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~111_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~23_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~112_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~113_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[25]~18_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~113_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~85_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~91_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~92_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~93_combout\ : std_logic;
SIGNAL \reg_k2[19]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~64_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~65_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~66_combout\ : std_logic;
SIGNAL \reg_k3[15]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[11]~22_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~44_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~43_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~45_combout\ : std_logic;
SIGNAL \reg_k2[5]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~124_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~52_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~87_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[4]~16_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~119_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out[0]~61_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~116_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~103_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~104_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[22]~3_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~112_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~114_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~102_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~103_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[13]~26_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~95_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~88_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~24_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~25_combout\ : std_logic;
SIGNAL \reg_k3[3]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out[1]~33_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~35_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~36_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out[1]~66_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out[1]~67_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[0]~13_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~113_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~114_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~68_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~81_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~82_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~99_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~134_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~47_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~45_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~46_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~48_combout\ : std_logic;
SIGNAL \reg_k3[10]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[6]~0_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~72_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~85_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~127_combout\ : std_logic;
SIGNAL \reg_k1[31]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[30]~9_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~109_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~69_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~75_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~54_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~55_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~95_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~68_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~69_combout\ : std_logic;
SIGNAL \reg_k3[16]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~92_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~93_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~34_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~140_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~33_combout\ : std_logic;
SIGNAL \gen_4x:3:u_key|k3_out~35_combout\ : std_logic;
SIGNAL \reg_k3[6]~feeder_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|rot1[2]~12_combout\ : std_logic;
SIGNAL \gen_4x:1:u_key|k3_out~59_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[17]~48_combout\ : std_logic;
SIGNAL \plaintext[3]~input_o\ : std_logic;
SIGNAL \plaintext[1]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[30]~4_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[30]~6_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[31]~4_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[1]~11_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[1]~12_combout\ : std_logic;
SIGNAL \reg_y~1_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[1]~12_combout\ : std_logic;
SIGNAL \plaintext[26]~input_o\ : std_logic;
SIGNAL \plaintext[16]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[0]~17_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[4]~18_combout\ : std_logic;
SIGNAL \plaintext[20]~input_o\ : std_logic;
SIGNAL \plaintext[10]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[10]~33_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[10]~34_combout\ : std_logic;
SIGNAL \reg_y~10_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[10]~34_combout\ : std_logic;
SIGNAL \plaintext[27]~input_o\ : std_logic;
SIGNAL \reg_y~27_combout\ : std_logic;
SIGNAL \plaintext[11]~input_o\ : std_logic;
SIGNAL \reg_y~11_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[11]~35_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~63_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~64_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~65_combout\ : std_logic;
SIGNAL \gen_4x:2:u_key|k3_out~66_combout\ : std_logic;
SIGNAL \reg_k2[11]~feeder_combout\ : std_logic;
SIGNAL \plaintext[7]~input_o\ : std_logic;
SIGNAL \reg_y~7_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out[2]~7_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[0]~80_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out[24]~1_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[9]~32_combout\ : std_logic;
SIGNAL \reg_y~9_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[9]~32_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~16_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[17]~61_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~12_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[12]~12_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[11]~11_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[13]~39_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out[10]~8_combout\ : std_logic;
SIGNAL \plaintext[31]~input_o\ : std_logic;
SIGNAL \reg_y~31_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[30]~97_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[30]~98_combout\ : std_logic;
SIGNAL \reg_x[30]~feeder_combout\ : std_logic;
SIGNAL \plaintext[62]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[31]~8_combout\ : std_logic;
SIGNAL \plaintext[24]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[15]~43_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[3]~5_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[11]~88_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[12]~39_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[13]~14_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[13]~51_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[13]~52_combout\ : std_logic;
SIGNAL \reg_x[13]~feeder_combout\ : std_logic;
SIGNAL \plaintext[45]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[21]~25_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~7_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[5]~23_combout\ : std_logic;
SIGNAL \reg_y~5_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[5]~22_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[5]~28_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~9_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[15]~44_combout\ : std_logic;
SIGNAL \plaintext[15]~input_o\ : std_logic;
SIGNAL \reg_y~15_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[15]~40_combout\ : std_logic;
SIGNAL \plaintext[22]~input_o\ : std_logic;
SIGNAL \reg_y~22_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~108_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[22]~3_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~21_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[21]~47_combout\ : std_logic;
SIGNAL \plaintext[14]~input_o\ : std_logic;
SIGNAL \reg_y~14_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[14]~38_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~20_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[24]~63_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[8]~30_combout\ : std_logic;
SIGNAL \reg_y~8_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[8]~30_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~15_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[14]~41_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[24]~64_combout\ : std_logic;
SIGNAL \reg_y~24_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[24]~7_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~2_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[2]~13_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[2]~14_combout\ : std_logic;
SIGNAL \plaintext[2]~input_o\ : std_logic;
SIGNAL \reg_y~2_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[2]~16_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~11_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[10]~44_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[10]~45_combout\ : std_logic;
SIGNAL \reg_x[10]~feeder_combout\ : std_logic;
SIGNAL \plaintext[42]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[18]~51_combout\ : std_logic;
SIGNAL \plaintext[18]~input_o\ : std_logic;
SIGNAL \reg_y~18_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[18]~15_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[18]~43_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[22]~58_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[19]~44_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~19_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[22]~59_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[15]~98_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[15]~91_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~18_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[13]~13_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[19]~15_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[21]~56_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[23]~78_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[23]~79_combout\ : std_logic;
SIGNAL \reg_x[23]~feeder_combout\ : std_logic;
SIGNAL \plaintext[55]~input_o\ : std_logic;
SIGNAL \plaintext[25]~input_o\ : std_logic;
SIGNAL \reg_y~25_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[25]~14_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[25]~19_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[29]~73_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[29]~74_combout\ : std_logic;
SIGNAL \plaintext[29]~input_o\ : std_logic;
SIGNAL \reg_y~29_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[28]~91_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out[24]~0_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[26]~67_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[28]~92_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[28]~93_combout\ : std_logic;
SIGNAL \plaintext[60]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[29]~5_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~8_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[13]~40_combout\ : std_logic;
SIGNAL \reg_y~13_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[13]~37_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~13_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[16]~45_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[16]~99_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out[15]~5_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[16]~92_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[17]~62_combout\ : std_logic;
SIGNAL \reg_x[17]~feeder_combout\ : std_logic;
SIGNAL \plaintext[49]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[15]~42_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[25]~65_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[25]~66_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~4_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[26]~86_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[26]~87_combout\ : std_logic;
SIGNAL \reg_x[26]~feeder_combout\ : std_logic;
SIGNAL \plaintext[58]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[0]~7_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out[31]~2_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~0_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[0]~8_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[2]~22_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[2]~23_combout\ : std_logic;
SIGNAL \reg_x[2]~feeder_combout\ : std_logic;
SIGNAL \plaintext[34]~input_o\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[6]~9_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[6]~34_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[20]~45_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[20]~46_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[28]~16_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[30]~76_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[30]~83_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[6]~35_combout\ : std_logic;
SIGNAL \reg_x[6]~feeder_combout\ : std_logic;
SIGNAL \plaintext[38]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[7]~29_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[11]~35_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[11]~36_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[19]~66_combout\ : std_logic;
SIGNAL \reg_x[19]~feeder_combout\ : std_logic;
SIGNAL \plaintext[51]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[27]~17_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[24]~10_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[24]~11_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[27]~70_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[3]~24_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[3]~25_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[3]~26_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[3]~27_combout\ : std_logic;
SIGNAL \plaintext[35]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[4]~24_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[4]~19_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[12]~50_combout\ : std_logic;
SIGNAL \plaintext[44]~input_o\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~14_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[15]~55_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[13]~90_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[15]~56_combout\ : std_logic;
SIGNAL \reg_x[15]~feeder_combout\ : std_logic;
SIGNAL \plaintext[47]~input_o\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~17_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[20]~54_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[20]~55_combout\ : std_logic;
SIGNAL \reg_y~20_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[20]~23_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[28]~6_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[4]~82_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[31]~13_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~3_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[3]~15_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[5]~30_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[5]~31_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[5]~32_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[5]~33_combout\ : std_logic;
SIGNAL \reg_x[5]~feeder_combout\ : std_logic;
SIGNAL \plaintext[37]~input_o\ : std_logic;
SIGNAL \plaintext[6]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[6]~24_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[6]~25_combout\ : std_logic;
SIGNAL \reg_y~6_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[6]~26_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[6]~31_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[16]~46_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[16]~47_combout\ : std_logic;
SIGNAL \reg_y~16_combout\ : std_logic;
SIGNAL \gen_4x:0:u_key|k3_out~107_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[16]~1_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[16]~2_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[26]~68_combout\ : std_logic;
SIGNAL \reg_y~26_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[26]~18_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~5_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[3]~16_combout\ : std_logic;
SIGNAL \reg_y~3_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[3]~21_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[3]~26_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[4]~8_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[4]~28_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[2]~81_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[4]~29_combout\ : std_logic;
SIGNAL \reg_x[4]~feeder_combout\ : std_logic;
SIGNAL \plaintext[36]~input_o\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[4]~7_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[12]~37_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[12]~89_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[6]~84_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[14]~54_combout\ : std_logic;
SIGNAL \reg_x[14]~feeder_combout\ : std_logic;
SIGNAL \plaintext[46]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[22]~95_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[23]~61_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[23]~62_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[23]~94_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[24]~81_combout\ : std_logic;
SIGNAL \reg_x[24]~feeder_combout\ : std_logic;
SIGNAL \plaintext[56]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[0]~9_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~10_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out[6]~4_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[7]~27_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[7]~85_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[8]~40_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[8]~41_combout\ : std_logic;
SIGNAL \reg_x[8]~feeder_combout\ : std_logic;
SIGNAL \plaintext[40]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[14]~41_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[14]~42_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[22]~74_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[22]~75_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[20]~93_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[22]~76_combout\ : std_logic;
SIGNAL \reg_x[22]~feeder_combout\ : std_logic;
SIGNAL \plaintext[54]~input_o\ : std_logic;
SIGNAL \plaintext[23]~input_o\ : std_logic;
SIGNAL \reg_y~23_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[23]~0_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[31]~99_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[31]~100_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[31]~101_combout\ : std_logic;
SIGNAL \reg_x[31]~feeder_combout\ : std_logic;
SIGNAL \plaintext[63]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[8]~33_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[9]~10_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[9]~42_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[9]~43_combout\ : std_logic;
SIGNAL \reg_x[9]~feeder_combout\ : std_logic;
SIGNAL \plaintext[41]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[17]~49_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out[25]~3_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[25]~83_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[25]~84_combout\ : std_logic;
SIGNAL \reg_x[25]~feeder_combout\ : std_logic;
SIGNAL \plaintext[57]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[27]~22_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[5]~20_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[5]~21_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[7]~37_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[7]~38_combout\ : std_logic;
SIGNAL \reg_x[7]~feeder_combout\ : std_logic;
SIGNAL \plaintext[39]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[19]~52_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[23]~60_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[21]~71_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[21]~72_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[21]~73_combout\ : std_logic;
SIGNAL \reg_x[21]~feeder_combout\ : std_logic;
SIGNAL \plaintext[53]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[27]~69_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[21]~57_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[29]~95_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[29]~96_combout\ : std_logic;
SIGNAL \reg_x[29]~feeder_combout\ : std_logic;
SIGNAL \plaintext[61]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[31]~77_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[31]~79_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[1]~20_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[1]~21_combout\ : std_logic;
SIGNAL \reg_x[1]~feeder_combout\ : std_logic;
SIGNAL \plaintext[33]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[9]~31_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[9]~87_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[11]~47_combout\ : std_logic;
SIGNAL \reg_x[11]~feeder_combout\ : std_logic;
SIGNAL \plaintext[43]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[12]~36_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[19]~53_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[20]~70_combout\ : std_logic;
SIGNAL \reg_x[20]~feeder_combout\ : std_logic;
SIGNAL \plaintext[52]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[28]~6_combout\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[28]~27_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[31]~78_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[0]~19_combout\ : std_logic;
SIGNAL \reg_x[0]~feeder_combout\ : std_logic;
SIGNAL \plaintext[32]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[8]~86_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[16]~58_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[16]~59_combout\ : std_logic;
SIGNAL \reg_x[16]~feeder_combout\ : std_logic;
SIGNAL \plaintext[48]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[17]~9_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out[18]~9_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[18]~63_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[18]~64_combout\ : std_logic;
SIGNAL \reg_x[18]~feeder_combout\ : std_logic;
SIGNAL \plaintext[50]~input_o\ : std_logic;
SIGNAL \gen_4x:0:u_round|x_out[19]~20_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~6_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[27]~89_combout\ : std_logic;
SIGNAL \gen_4x:3:u_round|x_out[27]~90_combout\ : std_logic;
SIGNAL \reg_x[27]~feeder_combout\ : std_logic;
SIGNAL \plaintext[59]~input_o\ : std_logic;
SIGNAL \gen_4x:1:u_round|f_out~1_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[0]~10_combout\ : std_logic;
SIGNAL \plaintext[0]~input_o\ : std_logic;
SIGNAL \reg_y~0_combout\ : std_logic;
SIGNAL \plaintext[4]~input_o\ : std_logic;
SIGNAL \reg_y~4_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[12]~38_combout\ : std_logic;
SIGNAL \plaintext[12]~input_o\ : std_logic;
SIGNAL \reg_y~12_combout\ : std_logic;
SIGNAL \reg_y~17_combout\ : std_logic;
SIGNAL \plaintext[19]~input_o\ : std_logic;
SIGNAL \reg_y~19_combout\ : std_logic;
SIGNAL \reg_y~21_combout\ : std_logic;
SIGNAL \plaintext[28]~input_o\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[28]~71_combout\ : std_logic;
SIGNAL \gen_4x:2:u_round|x_out[28]~72_combout\ : std_logic;
SIGNAL \reg_y~28_combout\ : std_logic;
SIGNAL \plaintext[30]~input_o\ : std_logic;
SIGNAL \reg_y~30_combout\ : std_logic;
SIGNAL \gen_4x:1:u_round|x_out\ : std_logic_vector(31 DOWNTO 0);
SIGNAL reg_y : std_logic_vector(31 DOWNTO 0);
SIGNAL reg_x : std_logic_vector(31 DOWNTO 0);
SIGNAL reg_k3 : std_logic_vector(31 DOWNTO 0);
SIGNAL reg_k2 : std_logic_vector(31 DOWNTO 0);
SIGNAL reg_k1 : std_logic_vector(31 DOWNTO 0);
SIGNAL reg_k0 : std_logic_vector(31 DOWNTO 0);
SIGNAL \u_ctrl|round_reg\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \gen_4x:0:u_key|k3_out\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \ALT_INV_rst~inputclkctrl_outclk\ : std_logic;
SIGNAL \u_ctrl|ALT_INV_state.INICIO~q\ : std_logic;
SIGNAL \u_ctrl|ALT_INV_state.PRONTO~q\ : std_logic;

BEGIN

ww_clk <= clk;
ww_rst <= rst;
ww_start <= start;
ww_key_we <= key_we;
ww_key_addr <= key_addr;
ww_key_in <= key_in;
ww_plaintext <= plaintext;
ciphertext <= ww_ciphertext;
done <= ww_done;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

\rst~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rst~input_o\);
\ALT_INV_rst~inputclkctrl_outclk\ <= NOT \rst~inputclkctrl_outclk\;
\u_ctrl|ALT_INV_state.INICIO~q\ <= NOT \u_ctrl|state.INICIO~q\;
\u_ctrl|ALT_INV_state.PRONTO~q\ <= NOT \u_ctrl|state.PRONTO~q\;

-- Location: LCCOMB_X29_Y28_N6
\gen_4x:1:u_round|x_out[25]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(25) = reg_x(25) $ (\gen_4x:0:u_round|x_out[23]~0_combout\ $ (reg_x(21) $ (\gen_4x:1:u_round|x_out[25]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(25),
	datab => \gen_4x:0:u_round|x_out[23]~0_combout\,
	datac => reg_x(21),
	datad => \gen_4x:1:u_round|x_out[25]~3_combout\,
	combout => \gen_4x:1:u_round|x_out\(25));

-- Location: LCCOMB_X28_Y25_N22
\gen_4x:2:u_round|x_out[7]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[7]~28_combout\ = \gen_4x:2:u_round|x_out[7]~27_combout\ $ (((\gen_4x:1:u_round|x_out\(6) & (\gen_4x:1:u_round|x_out[31]~2_combout\ $ (\gen_4x:3:u_round|x_out[31]~4_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110001101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out[31]~2_combout\,
	datab => \gen_4x:2:u_round|x_out[7]~27_combout\,
	datac => \gen_4x:1:u_round|x_out\(6),
	datad => \gen_4x:3:u_round|x_out[31]~4_combout\,
	combout => \gen_4x:2:u_round|x_out[7]~28_combout\);

-- Location: LCCOMB_X31_Y26_N6
\gen_4x:2:u_round|x_out[8]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[8]~29_combout\ = \gen_4x:0:u_round|x_out[4]~24_combout\ $ (reg_k2(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \gen_4x:0:u_round|x_out[4]~24_combout\,
	datad => reg_k2(8),
	combout => \gen_4x:2:u_round|x_out[8]~29_combout\);

-- Location: LCCOMB_X31_Y24_N30
\gen_4x:2:u_round|x_out[18]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[18]~50_combout\ = reg_k1(16) $ (\gen_4x:0:u_round|x_out[14]~41_combout\ $ (reg_k2(18) $ (\gen_4x:1:u_round|f_out~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(16),
	datab => \gen_4x:0:u_round|x_out[14]~41_combout\,
	datac => reg_k2(18),
	datad => \gen_4x:1:u_round|f_out~15_combout\,
	combout => \gen_4x:2:u_round|x_out[18]~50_combout\);

-- Location: LCCOMB_X25_Y24_N10
\gen_4x:2:u_round|x_out[30]~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[30]~75_combout\ = reg_k2(30) $ (\gen_4x:0:u_round|x_out[26]~18_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(30),
	datac => \gen_4x:0:u_round|x_out[26]~18_combout\,
	combout => \gen_4x:2:u_round|x_out[30]~75_combout\);

-- Location: LCCOMB_X29_Y23_N4
\gen_4x:3:u_round|x_out[0]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[0]~17_combout\ = reg_k3(0) $ (reg_x(28))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k3(0),
	datad => reg_x(28),
	combout => \gen_4x:3:u_round|x_out[0]~17_combout\);

-- Location: LCCOMB_X29_Y23_N30
\gen_4x:3:u_round|x_out[0]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[0]~18_combout\ = \gen_4x:1:u_round|f_out~2_combout\ $ (reg_x(0) $ (\gen_4x:3:u_round|x_out[0]~17_combout\ $ (reg_k1(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|f_out~2_combout\,
	datab => reg_x(0),
	datac => \gen_4x:3:u_round|x_out[0]~17_combout\,
	datad => reg_k1(0),
	combout => \gen_4x:3:u_round|x_out[0]~18_combout\);

-- Location: LCCOMB_X27_Y26_N24
\gen_4x:1:u_round|x_out[1]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out[1]~6_combout\ = reg_k1(1) $ (reg_x(1) $ (\gen_4x:1:u_round|f_out~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(1),
	datac => reg_x(1),
	datad => \gen_4x:1:u_round|f_out~3_combout\,
	combout => \gen_4x:1:u_round|x_out[1]~6_combout\);

-- Location: LCCOMB_X30_Y25_N26
\gen_4x:3:u_round|x_out[7]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[7]~36_combout\ = reg_x(7) $ (reg_k1(7) $ (reg_x(3) $ (reg_k3(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(7),
	datab => reg_k1(7),
	datac => reg_x(3),
	datad => reg_k3(7),
	combout => \gen_4x:3:u_round|x_out[7]~36_combout\);

-- Location: LCCOMB_X30_Y27_N16
\gen_4x:3:u_round|x_out[8]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[8]~39_combout\ = reg_k3(8) $ (reg_x(4) $ (reg_x(8) $ (reg_k1(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(8),
	datab => reg_x(4),
	datac => reg_x(8),
	datad => reg_k1(8),
	combout => \gen_4x:3:u_round|x_out[8]~39_combout\);

-- Location: LCCOMB_X31_Y27_N8
\gen_4x:3:u_round|x_out[11]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[11]~46_combout\ = reg_x(11) $ (reg_x(7) $ (reg_k3(11) $ (\gen_4x:3:u_round|x_out[11]~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(11),
	datab => reg_x(7),
	datac => reg_k3(11),
	datad => \gen_4x:3:u_round|x_out[11]~11_combout\,
	combout => \gen_4x:3:u_round|x_out[11]~46_combout\);

-- Location: LCCOMB_X30_Y24_N0
\gen_4x:3:u_round|x_out[12]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[12]~48_combout\ = reg_x(8) $ (reg_k3(12) $ (\gen_4x:3:u_round|x_out[12]~12_combout\ $ (reg_x(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(8),
	datab => reg_k3(12),
	datac => \gen_4x:3:u_round|x_out[12]~12_combout\,
	datad => reg_x(12),
	combout => \gen_4x:3:u_round|x_out[12]~48_combout\);

-- Location: LCCOMB_X30_Y24_N30
\gen_4x:3:u_round|x_out[12]~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[12]~49_combout\ = \gen_4x:3:u_round|x_out[12]~48_combout\ $ (\gen_4x:2:u_round|x_out[10]~33_combout\ $ (((\gen_4x:1:u_round|x_out\(9) & \gen_4x:1:u_round|x_out\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(9),
	datab => \gen_4x:3:u_round|x_out[12]~48_combout\,
	datac => \gen_4x:1:u_round|x_out\(2),
	datad => \gen_4x:2:u_round|x_out[10]~33_combout\,
	combout => \gen_4x:3:u_round|x_out[12]~49_combout\);

-- Location: LCCOMB_X31_Y25_N26
\gen_4x:3:u_round|x_out[14]~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[14]~53_combout\ = reg_k3(14) $ (reg_x(10) $ (reg_x(14) $ (\gen_4x:2:u_round|x_out[16]~45_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(14),
	datab => reg_x(10),
	datac => reg_x(14),
	datad => \gen_4x:2:u_round|x_out[16]~45_combout\,
	combout => \gen_4x:3:u_round|x_out[14]~53_combout\);

-- Location: LCCOMB_X31_Y23_N26
\gen_4x:3:u_round|x_out[16]~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[16]~57_combout\ = reg_x(16) $ (reg_k3(16) $ (reg_x(12) $ (reg_k1(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(16),
	datab => reg_k3(16),
	datac => reg_x(12),
	datad => reg_k1(16),
	combout => \gen_4x:3:u_round|x_out[16]~57_combout\);

-- Location: LCCOMB_X31_Y24_N22
\gen_4x:3:u_round|x_out[17]~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[17]~60_combout\ = reg_x(13) $ (reg_k3(17))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_x(13),
	datac => reg_k3(17),
	combout => \gen_4x:3:u_round|x_out[17]~60_combout\);

-- Location: LCCOMB_X30_Y26_N12
\gen_4x:3:u_round|x_out[19]~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[19]~65_combout\ = reg_x(19) $ (reg_x(15) $ (reg_k3(19) $ (\gen_4x:3:u_round|x_out[19]~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(19),
	datab => reg_x(15),
	datac => reg_k3(19),
	datad => \gen_4x:3:u_round|x_out[19]~15_combout\,
	combout => \gen_4x:3:u_round|x_out[19]~65_combout\);

-- Location: LCCOMB_X32_Y24_N20
\gen_4x:3:u_round|x_out[20]~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[20]~67_combout\ = reg_x(16) $ (reg_k3(20))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(16),
	datad => reg_k3(20),
	combout => \gen_4x:3:u_round|x_out[20]~67_combout\);

-- Location: LCCOMB_X31_Y24_N10
\gen_4x:3:u_round|x_out[20]~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[20]~68_combout\ = reg_k1(20) $ (reg_x(20) $ (\gen_4x:3:u_round|x_out[20]~67_combout\ $ (\gen_4x:1:u_round|f_out~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(20),
	datab => reg_x(20),
	datac => \gen_4x:3:u_round|x_out[20]~67_combout\,
	datad => \gen_4x:1:u_round|f_out~18_combout\,
	combout => \gen_4x:3:u_round|x_out[20]~68_combout\);

-- Location: LCCOMB_X31_Y24_N12
\gen_4x:3:u_round|x_out[20]~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[20]~69_combout\ = \gen_4x:2:u_round|x_out[18]~50_combout\ $ (\gen_4x:3:u_round|x_out[20]~68_combout\ $ (((\gen_4x:1:u_round|x_out\(17) & \gen_4x:1:u_round|x_out\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[18]~50_combout\,
	datab => \gen_4x:1:u_round|x_out\(17),
	datac => \gen_4x:1:u_round|x_out\(10),
	datad => \gen_4x:3:u_round|x_out[20]~68_combout\,
	combout => \gen_4x:3:u_round|x_out[20]~69_combout\);

-- Location: LCCOMB_X32_Y26_N4
\gen_4x:3:u_round|x_out[23]~77\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[23]~77_combout\ = reg_x(19) $ (reg_k3(23) $ (reg_x(23) $ (reg_k1(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(19),
	datab => reg_k3(23),
	datac => reg_x(23),
	datad => reg_k1(23),
	combout => \gen_4x:3:u_round|x_out[23]~77_combout\);

-- Location: LCCOMB_X24_Y26_N10
\gen_4x:3:u_round|x_out[24]~80\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[24]~80_combout\ = reg_x(24) $ (reg_k3(24) $ (\gen_4x:1:u_round|x_out[24]~0_combout\ $ (reg_x(20))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(24),
	datab => reg_k3(24),
	datac => \gen_4x:1:u_round|x_out[24]~0_combout\,
	datad => reg_x(20),
	combout => \gen_4x:3:u_round|x_out[24]~80_combout\);

-- Location: LCCOMB_X29_Y23_N8
\gen_4x:3:u_round|x_out[25]~82\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[25]~82_combout\ = reg_x(25) $ (reg_k3(25))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_x(25),
	datad => reg_k3(25),
	combout => \gen_4x:3:u_round|x_out[25]~82_combout\);

-- Location: LCCOMB_X30_Y23_N12
\gen_4x:3:u_round|x_out[26]~85\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[26]~85_combout\ = reg_k3(26) $ (reg_x(22) $ (reg_k1(26) $ (reg_x(26))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(26),
	datab => reg_x(22),
	datac => reg_k1(26),
	datad => reg_x(26),
	combout => \gen_4x:3:u_round|x_out[26]~85_combout\);

-- Location: LCCOMB_X26_Y28_N6
\gen_4x:3:u_round|x_out[27]~88\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[27]~88_combout\ = reg_x(23) $ (reg_k1(27) $ (reg_x(27) $ (reg_k3(27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(23),
	datab => reg_k1(27),
	datac => reg_x(27),
	datad => reg_k3(27),
	combout => \gen_4x:3:u_round|x_out[27]~88_combout\);

-- Location: LCCOMB_X26_Y27_N8
\gen_4x:3:u_round|x_out[29]~94\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[29]~94_combout\ = reg_x(25) $ (reg_k1(29) $ (reg_k3(29) $ (reg_x(29))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(25),
	datab => reg_k1(29),
	datac => reg_k3(29),
	datad => reg_x(29),
	combout => \gen_4x:3:u_round|x_out[29]~94_combout\);

-- Location: LCCOMB_X27_Y26_N14
\gen_4x:2:u_round|x_out[28]~96\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[28]~96_combout\ = \gen_4x:2:u_round|x_out[28]~71_combout\ $ (((\gen_4x:1:u_round|x_out\(27) & \gen_4x:1:u_round|x_out\(20))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:2:u_round|x_out[28]~71_combout\,
	datac => \gen_4x:1:u_round|x_out\(27),
	datad => \gen_4x:1:u_round|x_out\(20),
	combout => \gen_4x:2:u_round|x_out[28]~96_combout\);

-- Location: LCCOMB_X30_Y27_N6
\gen_4x:2:u_key|k3_out[0]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out[0]~29_combout\ = reg_k1(8) $ (reg_k3(0) $ (reg_k1(3) $ (reg_k3(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(8),
	datab => reg_k3(0),
	datac => reg_k1(3),
	datad => reg_k3(11),
	combout => \gen_4x:2:u_key|k3_out[0]~29_combout\);

-- Location: LCCOMB_X23_Y28_N30
\gen_4x:2:u_key|k3_out[0]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out[0]~30_combout\ = \gen_4x:0:u_key|rot1[6]~0_combout\ $ (\gen_4x:0:u_key|rot1[5]~1_combout\ $ (\gen_4x:2:u_key|k3_out[0]~28_combout\ $ (\gen_4x:2:u_key|k3_out[0]~29_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[6]~0_combout\,
	datab => \gen_4x:0:u_key|rot1[5]~1_combout\,
	datac => \gen_4x:2:u_key|k3_out[0]~28_combout\,
	datad => \gen_4x:2:u_key|k3_out[0]~29_combout\,
	combout => \gen_4x:2:u_key|k3_out[0]~30_combout\);

-- Location: LCCOMB_X25_Y25_N30
\gen_4x:0:u_key|rot1[15]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[15]~5_combout\ = reg_k1(16) $ (reg_k3(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(16),
	datad => reg_k3(19),
	combout => \gen_4x:0:u_key|rot1[15]~5_combout\);

-- Location: LCCOMB_X24_Y24_N26
\gen_4x:1:u_key|k3_out~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~58_combout\ = reg_k2(30) $ (reg_k1(1) $ (reg_k0(1) $ (reg_k3(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(30),
	datab => reg_k1(1),
	datac => reg_k0(1),
	datad => reg_k3(4),
	combout => \gen_4x:1:u_key|k3_out~58_combout\);

-- Location: LCCOMB_X23_Y26_N30
\gen_4x:1:u_key|k3_out~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~74_combout\ = reg_k0(31) $ (reg_k1(0) $ (reg_k3(3) $ (reg_k2(28))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(31),
	datab => reg_k1(0),
	datac => reg_k3(3),
	datad => reg_k2(28),
	combout => \gen_4x:1:u_key|k3_out~74_combout\);

-- Location: LCCOMB_X25_Y23_N22
\gen_4x:2:u_key|k3_out~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~46_combout\ = reg_k3(6) $ (reg_k1(10) $ (reg_k3(7) $ (reg_k2(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(6),
	datab => reg_k1(10),
	datac => reg_k3(7),
	datad => reg_k2(6),
	combout => \gen_4x:2:u_key|k3_out~46_combout\);

-- Location: LCCOMB_X26_Y29_N14
\gen_4x:2:u_key|k3_out~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~50_combout\ = reg_k3(19) $ (reg_k3(7) $ (reg_k1(16) $ (reg_k3(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(19),
	datab => reg_k3(7),
	datac => reg_k1(16),
	datad => reg_k3(8),
	combout => \gen_4x:2:u_key|k3_out~50_combout\);

-- Location: LCCOMB_X25_Y26_N16
\gen_4x:0:u_key|rot1[8]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[8]~28_combout\ = reg_k3(12) $ (reg_k1(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(12),
	datad => reg_k1(9),
	combout => \gen_4x:0:u_key|rot1[8]~28_combout\);

-- Location: LCCOMB_X25_Y24_N28
\gen_4x:2:u_key|k3_out~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~53_combout\ = reg_k3(9) $ (reg_k1(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(9),
	datad => reg_k1(12),
	combout => \gen_4x:2:u_key|k3_out~53_combout\);

-- Location: LCCOMB_X26_Y23_N12
\gen_4x:2:u_key|k3_out~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~58_combout\ = \gen_4x:2:u_key|k3_out~53_combout\ $ (reg_k3(10) $ (\gen_4x:1:u_key|k3_out~94_combout\ $ (\gen_4x:0:u_key|rot1[16]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~53_combout\,
	datab => reg_k3(10),
	datac => \gen_4x:1:u_key|k3_out~94_combout\,
	datad => \gen_4x:0:u_key|rot1[16]~6_combout\,
	combout => \gen_4x:2:u_key|k3_out~58_combout\);

-- Location: LCCOMB_X26_Y23_N22
\gen_4x:2:u_key|k3_out~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~60_combout\ = reg_k1(14) $ (reg_k3(11) $ (reg_k2(10) $ (reg_k3(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(14),
	datab => reg_k3(11),
	datac => reg_k2(10),
	datad => reg_k3(10),
	combout => \gen_4x:2:u_key|k3_out~60_combout\);

-- Location: LCCOMB_X25_Y27_N24
\gen_4x:1:u_key|k3_out~101\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~101_combout\ = reg_k0(16) $ (reg_k2(13) $ (reg_k2(14) $ (reg_k0(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(16),
	datab => reg_k2(13),
	datac => reg_k2(14),
	datad => reg_k0(17),
	combout => \gen_4x:1:u_key|k3_out~101_combout\);

-- Location: LCCOMB_X27_Y28_N22
\gen_4x:2:u_key|k3_out~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~74_combout\ = reg_k1(18) $ (reg_k3(14) $ (reg_k3(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(18),
	datac => reg_k3(14),
	datad => reg_k3(15),
	combout => \gen_4x:2:u_key|k3_out~74_combout\);

-- Location: LCCOMB_X25_Y29_N30
\gen_4x:2:u_key|k3_out~89\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~89_combout\ = reg_k2(18) $ (reg_k3(19) $ (reg_k3(18) $ (reg_k1(21))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(18),
	datab => reg_k3(19),
	datac => reg_k3(18),
	datad => reg_k1(21),
	combout => \gen_4x:2:u_key|k3_out~89_combout\);

-- Location: LCCOMB_X26_Y28_N10
\gen_4x:2:u_key|k3_out~94\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~94_combout\ = reg_k0(23) $ (reg_k2(20))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k0(23),
	datac => reg_k2(20),
	combout => \gen_4x:2:u_key|k3_out~94_combout\);

-- Location: LCCOMB_X24_Y26_N0
\gen_4x:2:u_key|k3_out~101\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~101_combout\ = reg_k3(1) $ (reg_k3(23) $ (reg_k2(22) $ (reg_k1(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(1),
	datab => reg_k3(23),
	datac => reg_k2(22),
	datad => reg_k1(30),
	combout => \gen_4x:2:u_key|k3_out~101_combout\);

-- Location: LCCOMB_X32_Y25_N22
\gen_4x:2:u_key|k3_out~110\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~110_combout\ = reg_k3(26) $ (reg_k1(28) $ (reg_k3(25) $ (reg_k1(29))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(26),
	datab => reg_k1(28),
	datac => reg_k3(25),
	datad => reg_k1(29),
	combout => \gen_4x:2:u_key|k3_out~110_combout\);

-- Location: LCCOMB_X23_Y24_N22
\gen_4x:2:u_key|k3_out~126\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~126_combout\ = \gen_4x:1:u_key|k3_out[1]~73_combout\ $ (\gen_4x:1:u_key|k3_out~65_combout\ $ (\gen_4x:0:u_key|rot1[5]~1_combout\ $ (\gen_4x:0:u_key|rot1[6]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out[1]~73_combout\,
	datab => \gen_4x:1:u_key|k3_out~65_combout\,
	datac => \gen_4x:0:u_key|rot1[5]~1_combout\,
	datad => \gen_4x:0:u_key|rot1[6]~0_combout\,
	combout => \gen_4x:2:u_key|k3_out~126_combout\);

-- Location: LCCOMB_X23_Y27_N16
\Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~0_combout\ = (\u_ctrl|round_reg\(0) & ((\u_ctrl|round_reg\(3) $ (\u_ctrl|round_reg\(1))))) # (!\u_ctrl|round_reg\(0) & ((\u_ctrl|round_reg\(2) & (!\u_ctrl|round_reg\(3))) # (!\u_ctrl|round_reg\(2) & ((\u_ctrl|round_reg\(3)) # 
-- (\u_ctrl|round_reg\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111110110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|round_reg\(0),
	datab => \u_ctrl|round_reg\(2),
	datac => \u_ctrl|round_reg\(3),
	datad => \u_ctrl|round_reg\(1),
	combout => \Mux3~0_combout\);

-- Location: LCCOMB_X26_Y24_N0
\gen_4x:3:u_key|k3_out[1]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[1]~16_combout\ = reg_k3(1) $ (reg_k2(4) $ (reg_k1(1) $ (reg_k0(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(1),
	datab => reg_k2(4),
	datac => reg_k1(1),
	datad => reg_k0(1),
	combout => \gen_4x:3:u_key|k3_out[1]~16_combout\);

-- Location: LCCOMB_X25_Y23_N12
\gen_4x:3:u_key|k3_out~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~20_combout\ = reg_k1(4) $ (reg_k1(2) $ (reg_k3(2) $ (reg_k1(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(4),
	datab => reg_k1(2),
	datac => reg_k3(2),
	datad => reg_k1(10),
	combout => \gen_4x:3:u_key|k3_out~20_combout\);

-- Location: LCCOMB_X28_Y28_N30
\gen_4x:3:u_key|k3_out~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~27_combout\ = reg_k1(6) $ (reg_k3(20) $ (reg_k1(17) $ (reg_k1(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(6),
	datab => reg_k3(20),
	datac => reg_k1(17),
	datad => reg_k1(4),
	combout => \gen_4x:3:u_key|k3_out~27_combout\);

-- Location: LCCOMB_X25_Y26_N0
\gen_4x:1:u_key|k3_out~123\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~123_combout\ = reg_k3(24) $ (reg_k1(21) $ (reg_k1(16)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(24),
	datac => reg_k1(21),
	datad => reg_k1(16),
	combout => \gen_4x:1:u_key|k3_out~123_combout\);

-- Location: LCCOMB_X26_Y24_N2
\gen_4x:3:u_key|k3_out~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~39_combout\ = \gen_4x:1:u_key|k3_out~123_combout\ $ (\gen_4x:1:u_key|k3_out~102_combout\ $ (\gen_4x:1:u_key|k3_out~107_combout\ $ (\gen_4x:2:u_key|k3_out~64_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~123_combout\,
	datab => \gen_4x:1:u_key|k3_out~102_combout\,
	datac => \gen_4x:1:u_key|k3_out~107_combout\,
	datad => \gen_4x:2:u_key|k3_out~64_combout\,
	combout => \gen_4x:3:u_key|k3_out~39_combout\);

-- Location: LCCOMB_X26_Y24_N12
\gen_4x:3:u_key|k3_out~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~40_combout\ = reg_k2(12) $ (reg_k0(8) $ (reg_k3(8) $ (reg_k1(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(12),
	datab => reg_k0(8),
	datac => reg_k3(8),
	datad => reg_k1(10),
	combout => \gen_4x:3:u_key|k3_out~40_combout\);

-- Location: LCCOMB_X26_Y24_N30
\gen_4x:3:u_key|k3_out~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~41_combout\ = \gen_4x:3:u_key|k3_out~40_combout\ $ (reg_k0(9) $ (reg_k1(8) $ (!\gen_4x:3:u_key|k3_out~39_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~40_combout\,
	datab => reg_k0(9),
	datac => reg_k1(8),
	datad => \gen_4x:3:u_key|k3_out~39_combout\,
	combout => \gen_4x:3:u_key|k3_out~41_combout\);

-- Location: LCCOMB_X27_Y27_N12
\gen_4x:3:u_key|k3_out~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~42_combout\ = reg_k3(9) $ (reg_k0(10) $ (reg_k1(9) $ (reg_k0(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(9),
	datab => reg_k0(10),
	datac => reg_k1(9),
	datad => reg_k0(9),
	combout => \gen_4x:3:u_key|k3_out~42_combout\);

-- Location: LCCOMB_X28_Y23_N12
\gen_4x:3:u_key|k3_out~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~50_combout\ = reg_k0(11) $ (reg_k3(11) $ (reg_k0(20) $ (reg_k2(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(11),
	datab => reg_k3(11),
	datac => reg_k0(20),
	datad => reg_k2(17),
	combout => \gen_4x:3:u_key|k3_out~50_combout\);

-- Location: LCCOMB_X26_Y29_N12
\gen_4x:3:u_key|k3_out~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~63_combout\ = reg_k3(15) $ (reg_k1(23) $ (reg_k3(31) $ (reg_k1(28))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(15),
	datab => reg_k1(23),
	datac => reg_k3(31),
	datad => reg_k1(28),
	combout => \gen_4x:3:u_key|k3_out~63_combout\);

-- Location: LCCOMB_X25_Y27_N12
\gen_4x:3:u_key|k3_out~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~67_combout\ = reg_k1(22) $ (reg_k3(16) $ (reg_k2(22) $ (reg_k0(25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(22),
	datab => reg_k3(16),
	datac => reg_k2(22),
	datad => reg_k0(25),
	combout => \gen_4x:3:u_key|k3_out~67_combout\);

-- Location: LCCOMB_X24_Y25_N12
\gen_4x:3:u_key|k3_out~78\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~78_combout\ = reg_k1(21) $ (\gen_4x:2:u_key|k3_out~103_combout\ $ (\gen_4x:0:u_key|rot1[31]~14_combout\ $ (reg_k1(19))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(21),
	datab => \gen_4x:2:u_key|k3_out~103_combout\,
	datac => \gen_4x:0:u_key|rot1[31]~14_combout\,
	datad => reg_k1(19),
	combout => \gen_4x:3:u_key|k3_out~78_combout\);

-- Location: LCCOMB_X25_Y29_N2
\gen_4x:3:u_key|k3_out~80\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~80_combout\ = reg_k1(26) $ (reg_k1(22) $ (reg_k3(20) $ (reg_k0(21))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(26),
	datab => reg_k1(22),
	datac => reg_k3(20),
	datad => reg_k0(21),
	combout => \gen_4x:3:u_key|k3_out~80_combout\);

-- Location: LCCOMB_X23_Y27_N26
\gen_4x:3:u_key|k3_out~83\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~83_combout\ = reg_k2(25) $ (\gen_4x:1:u_key|k3_out~79_combout\ $ (reg_k0(22) $ (\gen_4x:1:u_key|k3_out~118_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(25),
	datab => \gen_4x:1:u_key|k3_out~79_combout\,
	datac => reg_k0(22),
	datad => \gen_4x:1:u_key|k3_out~118_combout\,
	combout => \gen_4x:3:u_key|k3_out~83_combout\);

-- Location: LCCOMB_X24_Y26_N28
\gen_4x:3:u_key|k3_out~95\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~95_combout\ = reg_k1(30) $ (reg_k1(26) $ (reg_k1(24) $ (reg_k3(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(30),
	datab => reg_k1(26),
	datac => reg_k1(24),
	datad => reg_k3(24),
	combout => \gen_4x:3:u_key|k3_out~95_combout\);

-- Location: LCCOMB_X23_Y24_N30
\gen_4x:3:u_key|k3_out~101\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~101_combout\ = reg_k0(27) $ (reg_k2(30) $ (\gen_4x:2:u_key|k3_out[0]~27_combout\ $ (\gen_4x:1:u_key|k3_out[1]~73_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(27),
	datab => reg_k2(30),
	datac => \gen_4x:2:u_key|k3_out[0]~27_combout\,
	datad => \gen_4x:1:u_key|k3_out[1]~73_combout\,
	combout => \gen_4x:3:u_key|k3_out~101_combout\);

-- Location: LCCOMB_X23_Y25_N30
\gen_4x:3:u_key|k3_out~102\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~102_combout\ = reg_k1(28) $ (reg_k3(10) $ (reg_k3(26) $ (reg_k1(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(28),
	datab => reg_k3(10),
	datac => reg_k3(26),
	datad => reg_k1(7),
	combout => \gen_4x:3:u_key|k3_out~102_combout\);

-- Location: LCCOMB_X23_Y28_N26
\gen_4x:3:u_key|k3_out~108\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~108_combout\ = reg_k1(9) $ (reg_k0(28) $ (reg_k3(12) $ (reg_k2(31))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(9),
	datab => reg_k0(28),
	datac => reg_k3(12),
	datad => reg_k2(31),
	combout => \gen_4x:3:u_key|k3_out~108_combout\);

-- Location: LCCOMB_X23_Y26_N12
\gen_4x:3:u_key|k3_out~114\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~114_combout\ = reg_k2(2) $ (reg_k0(8) $ (reg_k2(5) $ (reg_k0(31))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(2),
	datab => reg_k0(8),
	datac => reg_k2(5),
	datad => reg_k0(31),
	combout => \gen_4x:3:u_key|k3_out~114_combout\);

-- Location: LCCOMB_X24_Y27_N30
\gen_4x:3:u_key|k3_out~115\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~115_combout\ = reg_k3(30) $ (reg_k1(30) $ (reg_k0(30) $ (reg_k1(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(30),
	datab => reg_k1(30),
	datac => reg_k0(30),
	datad => reg_k1(0),
	combout => \gen_4x:3:u_key|k3_out~115_combout\);

-- Location: LCCOMB_X31_Y26_N22
\gen_4x:2:u_round|x_out[8]~97\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[8]~97_combout\ = reg_k2(8) $ (\gen_4x:0:u_round|x_out[8]~30_combout\ $ (\gen_4x:0:u_round|x_out[4]~24_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(8),
	datab => \gen_4x:0:u_round|x_out[8]~30_combout\,
	datac => \gen_4x:0:u_round|x_out[4]~24_combout\,
	combout => \gen_4x:2:u_round|x_out[8]~97_combout\);

-- Location: IOIBUF_X38_Y34_N22
\plaintext[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(5),
	o => \plaintext[5]~input_o\);

-- Location: IOIBUF_X45_Y34_N15
\plaintext[8]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(8),
	o => \plaintext[8]~input_o\);

-- Location: IOIBUF_X34_Y0_N15
\plaintext[9]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(9),
	o => \plaintext[9]~input_o\);

-- Location: IOIBUF_X53_Y9_N22
\plaintext[13]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(13),
	o => \plaintext[13]~input_o\);

-- Location: IOIBUF_X0_Y12_N8
\plaintext[17]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(17),
	o => \plaintext[17]~input_o\);

-- Location: IOIBUF_X34_Y0_N1
\plaintext[21]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(21),
	o => \plaintext[21]~input_o\);

-- Location: IOIBUF_X7_Y34_N1
\start~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_start,
	o => \start~input_o\);

-- Location: IOIBUF_X16_Y34_N15
\key_addr[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_addr(1),
	o => \key_addr[1]~input_o\);

-- Location: IOIBUF_X16_Y34_N1
\key_we~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_we,
	o => \key_we~input_o\);

-- Location: IOOBUF_X1_Y34_N2
\ciphertext[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(0),
	devoe => ww_devoe,
	o => \ciphertext[0]~output_o\);

-- Location: IOOBUF_X0_Y12_N2
\ciphertext[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(1),
	devoe => ww_devoe,
	o => \ciphertext[1]~output_o\);

-- Location: IOOBUF_X40_Y0_N2
\ciphertext[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(2),
	devoe => ww_devoe,
	o => \ciphertext[2]~output_o\);

-- Location: IOOBUF_X14_Y34_N23
\ciphertext[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(3),
	devoe => ww_devoe,
	o => \ciphertext[3]~output_o\);

-- Location: IOOBUF_X53_Y7_N9
\ciphertext[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(4),
	devoe => ww_devoe,
	o => \ciphertext[4]~output_o\);

-- Location: IOOBUF_X53_Y15_N2
\ciphertext[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(5),
	devoe => ww_devoe,
	o => \ciphertext[5]~output_o\);

-- Location: IOOBUF_X0_Y13_N16
\ciphertext[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(6),
	devoe => ww_devoe,
	o => \ciphertext[6]~output_o\);

-- Location: IOOBUF_X53_Y19_N2
\ciphertext[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(7),
	devoe => ww_devoe,
	o => \ciphertext[7]~output_o\);

-- Location: IOOBUF_X53_Y10_N23
\ciphertext[8]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(8),
	devoe => ww_devoe,
	o => \ciphertext[8]~output_o\);

-- Location: IOOBUF_X36_Y34_N9
\ciphertext[9]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(9),
	devoe => ww_devoe,
	o => \ciphertext[9]~output_o\);

-- Location: IOOBUF_X14_Y0_N9
\ciphertext[10]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(10),
	devoe => ww_devoe,
	o => \ciphertext[10]~output_o\);

-- Location: IOOBUF_X53_Y24_N23
\ciphertext[11]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(11),
	devoe => ww_devoe,
	o => \ciphertext[11]~output_o\);

-- Location: IOOBUF_X20_Y0_N2
\ciphertext[12]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(12),
	devoe => ww_devoe,
	o => \ciphertext[12]~output_o\);

-- Location: IOOBUF_X14_Y0_N23
\ciphertext[13]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(13),
	devoe => ww_devoe,
	o => \ciphertext[13]~output_o\);

-- Location: IOOBUF_X18_Y0_N23
\ciphertext[14]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(14),
	devoe => ww_devoe,
	o => \ciphertext[14]~output_o\);

-- Location: IOOBUF_X53_Y14_N9
\ciphertext[15]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(15),
	devoe => ww_devoe,
	o => \ciphertext[15]~output_o\);

-- Location: IOOBUF_X0_Y13_N23
\ciphertext[16]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(16),
	devoe => ww_devoe,
	o => \ciphertext[16]~output_o\);

-- Location: IOOBUF_X0_Y10_N23
\ciphertext[17]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(17),
	devoe => ww_devoe,
	o => \ciphertext[17]~output_o\);

-- Location: IOOBUF_X36_Y0_N23
\ciphertext[18]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(18),
	devoe => ww_devoe,
	o => \ciphertext[18]~output_o\);

-- Location: IOOBUF_X18_Y0_N2
\ciphertext[19]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(19),
	devoe => ww_devoe,
	o => \ciphertext[19]~output_o\);

-- Location: IOOBUF_X0_Y23_N16
\ciphertext[20]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(20),
	devoe => ww_devoe,
	o => \ciphertext[20]~output_o\);

-- Location: IOOBUF_X0_Y30_N9
\ciphertext[21]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(21),
	devoe => ww_devoe,
	o => \ciphertext[21]~output_o\);

-- Location: IOOBUF_X38_Y0_N16
\ciphertext[22]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(22),
	devoe => ww_devoe,
	o => \ciphertext[22]~output_o\);

-- Location: IOOBUF_X3_Y34_N2
\ciphertext[23]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(23),
	devoe => ww_devoe,
	o => \ciphertext[23]~output_o\);

-- Location: IOOBUF_X40_Y0_N23
\ciphertext[24]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(24),
	devoe => ww_devoe,
	o => \ciphertext[24]~output_o\);

-- Location: IOOBUF_X9_Y34_N9
\ciphertext[25]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(25),
	devoe => ww_devoe,
	o => \ciphertext[25]~output_o\);

-- Location: IOOBUF_X53_Y13_N9
\ciphertext[26]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(26),
	devoe => ww_devoe,
	o => \ciphertext[26]~output_o\);

-- Location: IOOBUF_X0_Y15_N9
\ciphertext[27]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(27),
	devoe => ww_devoe,
	o => \ciphertext[27]~output_o\);

-- Location: IOOBUF_X53_Y20_N16
\ciphertext[28]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(28),
	devoe => ww_devoe,
	o => \ciphertext[28]~output_o\);

-- Location: IOOBUF_X29_Y0_N23
\ciphertext[29]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(29),
	devoe => ww_devoe,
	o => \ciphertext[29]~output_o\);

-- Location: IOOBUF_X0_Y28_N2
\ciphertext[30]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(30),
	devoe => ww_devoe,
	o => \ciphertext[30]~output_o\);

-- Location: IOOBUF_X53_Y14_N2
\ciphertext[31]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_y(31),
	devoe => ww_devoe,
	o => \ciphertext[31]~output_o\);

-- Location: IOOBUF_X34_Y34_N16
\ciphertext[32]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(0),
	devoe => ww_devoe,
	o => \ciphertext[32]~output_o\);

-- Location: IOOBUF_X34_Y34_N2
\ciphertext[33]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(1),
	devoe => ww_devoe,
	o => \ciphertext[33]~output_o\);

-- Location: IOOBUF_X29_Y34_N2
\ciphertext[34]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(2),
	devoe => ww_devoe,
	o => \ciphertext[34]~output_o\);

-- Location: IOOBUF_X53_Y26_N23
\ciphertext[35]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(3),
	devoe => ww_devoe,
	o => \ciphertext[35]~output_o\);

-- Location: IOOBUF_X29_Y34_N9
\ciphertext[36]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(4),
	devoe => ww_devoe,
	o => \ciphertext[36]~output_o\);

-- Location: IOOBUF_X27_Y34_N2
\ciphertext[37]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(5),
	devoe => ww_devoe,
	o => \ciphertext[37]~output_o\);

-- Location: IOOBUF_X53_Y22_N9
\ciphertext[38]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(6),
	devoe => ww_devoe,
	o => \ciphertext[38]~output_o\);

-- Location: IOOBUF_X40_Y34_N9
\ciphertext[39]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(7),
	devoe => ww_devoe,
	o => \ciphertext[39]~output_o\);

-- Location: IOOBUF_X34_Y34_N9
\ciphertext[40]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(8),
	devoe => ww_devoe,
	o => \ciphertext[40]~output_o\);

-- Location: IOOBUF_X29_Y34_N23
\ciphertext[41]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(9),
	devoe => ww_devoe,
	o => \ciphertext[41]~output_o\);

-- Location: IOOBUF_X31_Y34_N23
\ciphertext[42]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(10),
	devoe => ww_devoe,
	o => \ciphertext[42]~output_o\);

-- Location: IOOBUF_X53_Y23_N23
\ciphertext[43]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(11),
	devoe => ww_devoe,
	o => \ciphertext[43]~output_o\);

-- Location: IOOBUF_X29_Y0_N2
\ciphertext[44]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(12),
	devoe => ww_devoe,
	o => \ciphertext[44]~output_o\);

-- Location: IOOBUF_X31_Y34_N2
\ciphertext[45]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(13),
	devoe => ww_devoe,
	o => \ciphertext[45]~output_o\);

-- Location: IOOBUF_X53_Y25_N9
\ciphertext[46]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(14),
	devoe => ww_devoe,
	o => \ciphertext[46]~output_o\);

-- Location: IOOBUF_X18_Y34_N2
\ciphertext[47]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(15),
	devoe => ww_devoe,
	o => \ciphertext[47]~output_o\);

-- Location: IOOBUF_X43_Y34_N23
\ciphertext[48]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(16),
	devoe => ww_devoe,
	o => \ciphertext[48]~output_o\);

-- Location: IOOBUF_X53_Y23_N16
\ciphertext[49]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(17),
	devoe => ww_devoe,
	o => \ciphertext[49]~output_o\);

-- Location: IOOBUF_X23_Y0_N9
\ciphertext[50]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(18),
	devoe => ww_devoe,
	o => \ciphertext[50]~output_o\);

-- Location: IOOBUF_X31_Y34_N9
\ciphertext[51]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(19),
	devoe => ww_devoe,
	o => \ciphertext[51]~output_o\);

-- Location: IOOBUF_X0_Y29_N9
\ciphertext[52]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(20),
	devoe => ww_devoe,
	o => \ciphertext[52]~output_o\);

-- Location: IOOBUF_X27_Y34_N9
\ciphertext[53]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(21),
	devoe => ww_devoe,
	o => \ciphertext[53]~output_o\);

-- Location: IOOBUF_X29_Y34_N16
\ciphertext[54]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(22),
	devoe => ww_devoe,
	o => \ciphertext[54]~output_o\);

-- Location: IOOBUF_X14_Y34_N9
\ciphertext[55]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(23),
	devoe => ww_devoe,
	o => \ciphertext[55]~output_o\);

-- Location: IOOBUF_X23_Y0_N2
\ciphertext[56]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(24),
	devoe => ww_devoe,
	o => \ciphertext[56]~output_o\);

-- Location: IOOBUF_X36_Y34_N2
\ciphertext[57]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(25),
	devoe => ww_devoe,
	o => \ciphertext[57]~output_o\);

-- Location: IOOBUF_X36_Y34_N23
\ciphertext[58]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(26),
	devoe => ww_devoe,
	o => \ciphertext[58]~output_o\);

-- Location: IOOBUF_X36_Y34_N16
\ciphertext[59]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(27),
	devoe => ww_devoe,
	o => \ciphertext[59]~output_o\);

-- Location: IOOBUF_X29_Y0_N9
\ciphertext[60]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(28),
	devoe => ww_devoe,
	o => \ciphertext[60]~output_o\);

-- Location: IOOBUF_X23_Y34_N2
\ciphertext[61]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(29),
	devoe => ww_devoe,
	o => \ciphertext[61]~output_o\);

-- Location: IOOBUF_X34_Y0_N23
\ciphertext[62]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(30),
	devoe => ww_devoe,
	o => \ciphertext[62]~output_o\);

-- Location: IOOBUF_X20_Y34_N9
\ciphertext[63]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => reg_x(31),
	devoe => ww_devoe,
	o => \ciphertext[63]~output_o\);

-- Location: IOOBUF_X23_Y34_N9
\done~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u_ctrl|state.PRONTO~q\,
	devoe => ww_devoe,
	o => \done~output_o\);

-- Location: IOIBUF_X0_Y16_N1
\clk~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G4
\clk~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: LCCOMB_X26_Y23_N14
\reg_k3[8]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[8]~feeder_combout\ = \gen_4x:3:u_key|k3_out~41_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~41_combout\,
	combout => \reg_k3[8]~feeder_combout\);

-- Location: IOIBUF_X11_Y34_N1
\key_in[8]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(8),
	o => \key_in[8]~input_o\);

-- Location: IOIBUF_X0_Y16_N8
\rst~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: CLKCTRL_G2
\rst~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rst~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rst~inputclkctrl_outclk\);

-- Location: LCCOMB_X23_Y27_N6
\u_ctrl|round_reg~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ctrl|round_reg~0_combout\ = (\u_ctrl|state.INICIO~q\ & !\u_ctrl|round_reg\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ctrl|state.INICIO~q\,
	datac => \u_ctrl|round_reg\(0),
	combout => \u_ctrl|round_reg~0_combout\);

-- Location: LCCOMB_X32_Y24_N12
\u_ctrl|Selector1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ctrl|Selector1~0_combout\ = (\start~input_o\ & (\u_ctrl|state.INICIO~q\ $ (((!\u_ctrl|state.PRONTO~q\) # (!\u_ctrl|Selector0~1_combout\))))) # (!\start~input_o\ & (((!\u_ctrl|Selector0~1_combout\ & \u_ctrl|state.PRONTO~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \start~input_o\,
	datab => \u_ctrl|state.INICIO~q\,
	datac => \u_ctrl|Selector0~1_combout\,
	datad => \u_ctrl|state.PRONTO~q\,
	combout => \u_ctrl|Selector1~0_combout\);

-- Location: LCCOMB_X32_Y24_N6
\u_ctrl|Selector1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ctrl|Selector1~1_combout\ = (\u_ctrl|state.CALCULO~q\ & ((\u_ctrl|Selector1~0_combout\) # ((!\u_ctrl|state.PRONTO~q\ & !\u_ctrl|Selector0~1_combout\)))) # (!\u_ctrl|state.CALCULO~q\ & (!\u_ctrl|state.PRONTO~q\ & (!\u_ctrl|Selector0~1_combout\ & 
-- \u_ctrl|Selector1~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.PRONTO~q\,
	datab => \u_ctrl|Selector0~1_combout\,
	datac => \u_ctrl|state.CALCULO~q\,
	datad => \u_ctrl|Selector1~0_combout\,
	combout => \u_ctrl|Selector1~1_combout\);

-- Location: FF_X32_Y24_N7
\u_ctrl|state.CALCULO\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ctrl|Selector1~1_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ctrl|state.CALCULO~q\);

-- Location: LCCOMB_X24_Y27_N16
\u_ctrl|Selector2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ctrl|Selector2~0_combout\ = (\u_ctrl|Selector0~1_combout\) # ((!\start~input_o\ & (!\u_ctrl|state.CALCULO~q\ & \u_ctrl|state.PRONTO~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \start~input_o\,
	datab => \u_ctrl|state.CALCULO~q\,
	datac => \u_ctrl|state.PRONTO~q\,
	datad => \u_ctrl|Selector0~1_combout\,
	combout => \u_ctrl|Selector2~0_combout\);

-- Location: FF_X24_Y27_N17
\u_ctrl|state.PRONTO\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ctrl|Selector2~0_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ctrl|state.PRONTO~q\);

-- Location: FF_X23_Y27_N7
\u_ctrl|round_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ctrl|round_reg~0_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ctrl|round_reg\(0));

-- Location: LCCOMB_X23_Y27_N24
\u_ctrl|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ctrl|Add0~0_combout\ = \u_ctrl|round_reg\(1) $ (\u_ctrl|round_reg\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u_ctrl|round_reg\(1),
	datad => \u_ctrl|round_reg\(0),
	combout => \u_ctrl|Add0~0_combout\);

-- Location: FF_X23_Y27_N25
\u_ctrl|round_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ctrl|Add0~0_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sclr => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ctrl|round_reg\(1));

-- Location: LCCOMB_X23_Y27_N4
\u_ctrl|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ctrl|Add0~2_combout\ = \u_ctrl|round_reg\(2) $ (((\u_ctrl|round_reg\(0) & \u_ctrl|round_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|round_reg\(0),
	datac => \u_ctrl|round_reg\(2),
	datad => \u_ctrl|round_reg\(1),
	combout => \u_ctrl|Add0~2_combout\);

-- Location: FF_X23_Y27_N5
\u_ctrl|round_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ctrl|Add0~2_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sclr => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ctrl|round_reg\(2));

-- Location: LCCOMB_X23_Y27_N12
\u_ctrl|Selector0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ctrl|Selector0~0_combout\ = (\u_ctrl|round_reg\(3) & (!\u_ctrl|round_reg\(2) & (\u_ctrl|state.CALCULO~q\ & !\u_ctrl|round_reg\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|round_reg\(3),
	datab => \u_ctrl|round_reg\(2),
	datac => \u_ctrl|state.CALCULO~q\,
	datad => \u_ctrl|round_reg\(0),
	combout => \u_ctrl|Selector0~0_combout\);

-- Location: LCCOMB_X23_Y27_N2
\u_ctrl|Selector0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ctrl|Selector0~1_combout\ = (\u_ctrl|round_reg\(1) & \u_ctrl|Selector0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ctrl|round_reg\(1),
	datad => \u_ctrl|Selector0~0_combout\,
	combout => \u_ctrl|Selector0~1_combout\);

-- Location: LCCOMB_X32_Y24_N4
\u_ctrl|state.INICIO~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ctrl|state.INICIO~4_combout\ = (\start~input_o\ & ((\u_ctrl|Selector0~1_combout\ & (\u_ctrl|state.INICIO~q\)) # (!\u_ctrl|Selector0~1_combout\ & ((!\u_ctrl|state.PRONTO~q\))))) # (!\start~input_o\ & ((\u_ctrl|Selector0~1_combout\) # 
-- ((\u_ctrl|state.INICIO~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010011110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \start~input_o\,
	datab => \u_ctrl|Selector0~1_combout\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \u_ctrl|state.PRONTO~q\,
	combout => \u_ctrl|state.INICIO~4_combout\);

-- Location: FF_X32_Y24_N5
\u_ctrl|state.INICIO\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ctrl|state.INICIO~4_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ctrl|state.INICIO~q\);

-- Location: IOIBUF_X16_Y34_N8
\key_addr[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_addr(0),
	o => \key_addr[0]~input_o\);

-- Location: LCCOMB_X24_Y27_N20
\reg_k1[30]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k1[30]~0_combout\ = (!\u_ctrl|state.PRONTO~q\ & ((\u_ctrl|state.INICIO~q\) # ((\key_we~input_o\ & \key_addr[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_we~input_o\,
	datab => \key_addr[0]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \u_ctrl|state.PRONTO~q\,
	combout => \reg_k1[30]~0_combout\);

-- Location: LCCOMB_X24_Y27_N28
\reg_k3[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[0]~0_combout\ = (\reg_k1[30]~0_combout\ & ((\key_addr[1]~input_o\) # (\u_ctrl|state.INICIO~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_addr[1]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \reg_k1[30]~0_combout\,
	combout => \reg_k3[0]~0_combout\);

-- Location: FF_X26_Y23_N15
\reg_k3[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[8]~feeder_combout\,
	asdata => \key_in[8]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(8));

-- Location: LCCOMB_X23_Y25_N24
\gen_4x:1:u_key|k3_out~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~70_combout\ = \gen_4x:1:u_key|k3_out~68_combout\ $ (\gen_4x:1:u_key|k3_out~69_combout\ $ (reg_k1(26) $ (!\gen_4x:0:u_key|rot1[30]~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~68_combout\,
	datab => \gen_4x:1:u_key|k3_out~69_combout\,
	datac => reg_k1(26),
	datad => \gen_4x:0:u_key|rot1[30]~9_combout\,
	combout => \gen_4x:1:u_key|k3_out~70_combout\);

-- Location: IOIBUF_X7_Y34_N8
\key_in[26]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(26),
	o => \key_in[26]~input_o\);

-- Location: LCCOMB_X24_Y27_N6
\reg_k1[30]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k1[30]~1_combout\ = (\reg_k1[30]~0_combout\ & ((\u_ctrl|state.INICIO~q\) # (!\key_addr[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_addr[1]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \reg_k1[30]~0_combout\,
	combout => \reg_k1[30]~1_combout\);

-- Location: FF_X23_Y25_N25
\reg_k1[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~70_combout\,
	asdata => \key_in[26]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(26));

-- Location: LCCOMB_X24_Y24_N0
\gen_4x:0:u_key|k3_out~115\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~115_combout\ = reg_k3(5) $ (reg_k1(2) $ (\gen_4x:0:u_key|rot1[2]~12_combout\ $ (!reg_k0(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(5),
	datab => reg_k1(2),
	datac => \gen_4x:0:u_key|rot1[2]~12_combout\,
	datad => reg_k0(2),
	combout => \gen_4x:0:u_key|k3_out~115_combout\);

-- Location: LCCOMB_X24_Y23_N16
\reg_k0[2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k0[2]~feeder_combout\ = \gen_4x:0:u_key|k3_out~115_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:0:u_key|k3_out~115_combout\,
	combout => \reg_k0[2]~feeder_combout\);

-- Location: IOIBUF_X18_Y0_N15
\key_in[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(2),
	o => \key_in[2]~input_o\);

-- Location: LCCOMB_X24_Y27_N18
\reg_k0[28]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k0[28]~0_combout\ = (!\u_ctrl|state.PRONTO~q\ & ((\u_ctrl|state.INICIO~q\) # ((\key_we~input_o\ & !\key_addr[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_we~input_o\,
	datab => \key_addr[0]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \u_ctrl|state.PRONTO~q\,
	combout => \reg_k0[28]~0_combout\);

-- Location: LCCOMB_X24_Y27_N10
\reg_k0[28]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k0[28]~1_combout\ = (\reg_k0[28]~0_combout\ & ((\u_ctrl|state.INICIO~q\) # (!\key_addr[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_addr[1]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \reg_k0[28]~0_combout\,
	combout => \reg_k0[28]~1_combout\);

-- Location: FF_X24_Y23_N17
\reg_k0[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k0[2]~feeder_combout\,
	asdata => \key_in[2]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(2));

-- Location: LCCOMB_X24_Y24_N16
\gen_4x:1:u_key|k3_out~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~57_combout\ = reg_k2(31) $ (reg_k0(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(31),
	datad => reg_k0(2),
	combout => \gen_4x:1:u_key|k3_out~57_combout\);

-- Location: LCCOMB_X25_Y28_N0
\gen_4x:1:u_key|k3_out[0]~128\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out[0]~128_combout\ = reg_k1(3) $ (\gen_4x:1:u_key|k3_out[0]~61_combout\ $ (reg_k3(6) $ (!\gen_4x:1:u_key|k3_out[0]~60_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(3),
	datab => \gen_4x:1:u_key|k3_out[0]~61_combout\,
	datac => reg_k3(6),
	datad => \gen_4x:1:u_key|k3_out[0]~60_combout\,
	combout => \gen_4x:1:u_key|k3_out[0]~128_combout\);

-- Location: LCCOMB_X28_Y28_N12
\reg_k1[0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k1[0]~feeder_combout\ = \gen_4x:1:u_key|k3_out[0]~128_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:1:u_key|k3_out[0]~128_combout\,
	combout => \reg_k1[0]~feeder_combout\);

-- Location: IOIBUF_X23_Y34_N22
\key_in[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(0),
	o => \key_in[0]~input_o\);

-- Location: FF_X28_Y28_N13
\reg_k1[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k1[0]~feeder_combout\,
	asdata => \key_in[0]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(0));

-- Location: LCCOMB_X27_Y25_N20
\gen_4x:0:u_key|rot1[1]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[1]~11_combout\ = reg_k3(5) $ (reg_k1(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(5),
	datad => reg_k1(2),
	combout => \gen_4x:0:u_key|rot1[1]~11_combout\);

-- Location: LCCOMB_X32_Y25_N30
\gen_4x:3:u_key|k3_out~85\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~85_combout\ = reg_k0(21) $ (reg_k3(21) $ (reg_k1(21) $ (reg_k1(29))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(21),
	datab => reg_k3(21),
	datac => reg_k1(21),
	datad => reg_k1(29),
	combout => \gen_4x:3:u_key|k3_out~85_combout\);

-- Location: LCCOMB_X24_Y25_N30
\gen_4x:3:u_key|k3_out~86\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~86_combout\ = reg_k2(24) $ (reg_k1(23) $ (\gen_4x:3:u_key|k3_out~85_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(24),
	datac => reg_k1(23),
	datad => \gen_4x:3:u_key|k3_out~85_combout\,
	combout => \gen_4x:3:u_key|k3_out~86_combout\);

-- Location: LCCOMB_X23_Y27_N28
\gen_4x:3:u_key|k3_out~84\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~84_combout\ = \gen_4x:3:u_key|k3_out~83_combout\ $ (reg_k1(27) $ (\gen_4x:1:u_key|k3_out~69_combout\ $ (\gen_4x:0:u_key|rot1[29]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~83_combout\,
	datab => reg_k1(27),
	datac => \gen_4x:1:u_key|k3_out~69_combout\,
	datad => \gen_4x:0:u_key|rot1[29]~8_combout\,
	combout => \gen_4x:3:u_key|k3_out~84_combout\);

-- Location: LCCOMB_X23_Y27_N18
\gen_4x:3:u_key|k3_out~87\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~87_combout\ = \gen_4x:1:u_key|k3_out~83_combout\ $ (\gen_4x:0:u_key|rot1[1]~11_combout\ $ (\gen_4x:3:u_key|k3_out~86_combout\ $ (\gen_4x:3:u_key|k3_out~84_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~83_combout\,
	datab => \gen_4x:0:u_key|rot1[1]~11_combout\,
	datac => \gen_4x:3:u_key|k3_out~86_combout\,
	datad => \gen_4x:3:u_key|k3_out~84_combout\,
	combout => \gen_4x:3:u_key|k3_out~87_combout\);

-- Location: LCCOMB_X26_Y27_N0
\reg_k3[21]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[21]~feeder_combout\ = \gen_4x:3:u_key|k3_out~87_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~87_combout\,
	combout => \reg_k3[21]~feeder_combout\);

-- Location: IOIBUF_X0_Y28_N8
\key_in[21]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(21),
	o => \key_in[21]~input_o\);

-- Location: FF_X26_Y27_N1
\reg_k3[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[21]~feeder_combout\,
	asdata => \key_in[21]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(21));

-- Location: LCCOMB_X25_Y28_N12
\gen_4x:3:u_key|k3_out~89\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~89_combout\ = reg_k1(30) $ (reg_k3(6) $ (reg_k1(3) $ (reg_k3(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(30),
	datab => reg_k3(6),
	datac => reg_k1(3),
	datad => reg_k3(22),
	combout => \gen_4x:3:u_key|k3_out~89_combout\);

-- Location: LCCOMB_X23_Y24_N14
\gen_4x:2:u_key|k3_out~124\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~124_combout\ = reg_k3(10) $ (reg_k1(7) $ (reg_k1(5) $ (reg_k3(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(10),
	datab => reg_k1(7),
	datac => reg_k1(5),
	datad => reg_k3(8),
	combout => \gen_4x:2:u_key|k3_out~124_combout\);

-- Location: LCCOMB_X26_Y26_N28
\gen_4x:1:u_key|k3_out[1]~139\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out[1]~139_combout\ = reg_k3(7) $ (reg_k1(1) $ (\gen_4x:1:u_key|k3_out[0]~61_combout\ $ (reg_k1(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(7),
	datab => reg_k1(1),
	datac => \gen_4x:1:u_key|k3_out[0]~61_combout\,
	datad => reg_k1(4),
	combout => \gen_4x:1:u_key|k3_out[1]~139_combout\);

-- Location: LCCOMB_X23_Y28_N0
\gen_4x:2:u_key|k3_out[1]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out[1]~32_combout\ = reg_k2(1) $ (reg_k1(4) $ (\gen_4x:1:u_key|k3_out~65_combout\ $ (\gen_4x:0:u_key|rot1[6]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(1),
	datab => reg_k1(4),
	datac => \gen_4x:1:u_key|k3_out~65_combout\,
	datad => \gen_4x:0:u_key|rot1[6]~0_combout\,
	combout => \gen_4x:2:u_key|k3_out[1]~32_combout\);

-- Location: LCCOMB_X26_Y27_N16
\gen_4x:2:u_key|k3_out~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~51_combout\ = reg_k1(14) $ (reg_k1(11) $ (reg_k3(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(14),
	datac => reg_k1(11),
	datad => reg_k3(17),
	combout => \gen_4x:2:u_key|k3_out~51_combout\);

-- Location: LCCOMB_X27_Y25_N30
\gen_4x:0:u_key|rot1[17]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[17]~17_combout\ = reg_k3(21) $ (reg_k1(18))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(21),
	datad => reg_k1(18),
	combout => \gen_4x:0:u_key|rot1[17]~17_combout\);

-- Location: LCCOMB_X25_Y26_N18
\gen_4x:1:u_key|k3_out~135\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~135_combout\ = \gen_4x:1:u_key|k3_out~101_combout\ $ (\gen_4x:1:u_key|k3_out~94_combout\ $ (reg_k1(18) $ (!reg_k3(21))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~101_combout\,
	datab => \gen_4x:1:u_key|k3_out~94_combout\,
	datac => reg_k1(18),
	datad => reg_k3(21),
	combout => \gen_4x:1:u_key|k3_out~135_combout\);

-- Location: LCCOMB_X25_Y26_N12
\reg_k1[13]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k1[13]~feeder_combout\ = \gen_4x:1:u_key|k3_out~135_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:1:u_key|k3_out~135_combout\,
	combout => \reg_k1[13]~feeder_combout\);

-- Location: IOIBUF_X7_Y34_N15
\key_in[13]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(13),
	o => \key_in[13]~input_o\);

-- Location: FF_X25_Y26_N13
\reg_k1[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k1[13]~feeder_combout\,
	asdata => \key_in[13]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(13));

-- Location: LCCOMB_X25_Y25_N0
\gen_4x:1:u_key|k3_out~94\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~94_combout\ = reg_k3(19) $ (reg_k1(16) $ (reg_k1(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(19),
	datac => reg_k1(16),
	datad => reg_k1(13),
	combout => \gen_4x:1:u_key|k3_out~94_combout\);

-- Location: LCCOMB_X26_Y25_N4
\gen_4x:2:u_key|k3_out~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~72_combout\ = reg_k1(16) $ (reg_k1(19) $ (reg_k2(13) $ (reg_k3(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(16),
	datab => reg_k1(19),
	datac => reg_k2(13),
	datad => reg_k3(22),
	combout => \gen_4x:2:u_key|k3_out~72_combout\);

-- Location: LCCOMB_X26_Y26_N20
\gen_4x:2:u_key|k3_out~117\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~117_combout\ = reg_k3(28) $ (reg_k1(4) $ (reg_k3(29) $ (reg_k3(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(28),
	datab => reg_k1(4),
	datac => reg_k3(29),
	datad => reg_k3(7),
	combout => \gen_4x:2:u_key|k3_out~117_combout\);

-- Location: LCCOMB_X26_Y26_N2
\gen_4x:2:u_key|k3_out~118\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~118_combout\ = reg_k3(8) $ (reg_k2(28) $ (reg_k1(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k3(8),
	datac => reg_k2(28),
	datad => reg_k1(5),
	combout => \gen_4x:2:u_key|k3_out~118_combout\);

-- Location: LCCOMB_X26_Y26_N0
\gen_4x:2:u_key|k3_out~119\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~119_combout\ = \gen_4x:1:u_key|k3_out~126_combout\ $ (\gen_4x:2:u_key|k3_out~117_combout\ $ (\gen_4x:2:u_key|k3_out~116_combout\ $ (!\gen_4x:2:u_key|k3_out~118_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~126_combout\,
	datab => \gen_4x:2:u_key|k3_out~117_combout\,
	datac => \gen_4x:2:u_key|k3_out~116_combout\,
	datad => \gen_4x:2:u_key|k3_out~118_combout\,
	combout => \gen_4x:2:u_key|k3_out~119_combout\);

-- Location: LCCOMB_X28_Y28_N18
\reg_k2[28]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[28]~feeder_combout\ = \gen_4x:2:u_key|k3_out~119_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~119_combout\,
	combout => \reg_k2[28]~feeder_combout\);

-- Location: IOIBUF_X1_Y34_N22
\key_in[28]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(28),
	o => \key_in[28]~input_o\);

-- Location: LCCOMB_X24_Y27_N24
\reg_k2[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[0]~0_combout\ = (\reg_k0[28]~0_combout\ & ((\key_addr[1]~input_o\) # (\u_ctrl|state.INICIO~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key_addr[1]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \reg_k0[28]~0_combout\,
	combout => \reg_k2[0]~0_combout\);

-- Location: FF_X28_Y28_N19
\reg_k2[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[28]~feeder_combout\,
	asdata => \key_in[28]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(28));

-- Location: LCCOMB_X23_Y26_N2
\gen_4x:0:u_key|rot1[31]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[31]~14_combout\ = reg_k1(0) $ (reg_k3(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k1(0),
	datac => reg_k3(3),
	combout => \gen_4x:0:u_key|rot1[31]~14_combout\);

-- Location: LCCOMB_X23_Y26_N8
\gen_4x:0:u_key|k3_out~111\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~111_combout\ = reg_k3(2) $ (reg_k1(31) $ (reg_k0(31) $ (!\gen_4x:0:u_key|rot1[31]~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(2),
	datab => reg_k1(31),
	datac => reg_k0(31),
	datad => \gen_4x:0:u_key|rot1[31]~14_combout\,
	combout => \gen_4x:0:u_key|k3_out~111_combout\);

-- Location: IOIBUF_X16_Y34_N22
\key_in[31]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(31),
	o => \key_in[31]~input_o\);

-- Location: FF_X23_Y26_N9
\reg_k0[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~111_combout\,
	asdata => \key_in[31]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(31));

-- Location: LCCOMB_X25_Y25_N12
\gen_4x:0:u_key|rot1[12]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[12]~25_combout\ = reg_k3(16) $ (reg_k1(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k3(16),
	datad => reg_k1(13),
	combout => \gen_4x:0:u_key|rot1[12]~25_combout\);

-- Location: LCCOMB_X28_Y27_N28
\gen_4x:0:u_key|k3_out~126\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~126_combout\ = reg_k3(15) $ (reg_k1(12) $ (reg_k0(12) $ (!\gen_4x:0:u_key|rot1[12]~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(15),
	datab => reg_k1(12),
	datac => reg_k0(12),
	datad => \gen_4x:0:u_key|rot1[12]~25_combout\,
	combout => \gen_4x:0:u_key|k3_out~126_combout\);

-- Location: IOIBUF_X49_Y34_N1
\key_in[12]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(12),
	o => \key_in[12]~input_o\);

-- Location: FF_X28_Y27_N29
\reg_k0[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~126_combout\,
	asdata => \key_in[12]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(12));

-- Location: LCCOMB_X24_Y23_N24
\gen_4x:3:u_key|k3_out[1]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[1]~14_combout\ = reg_k2(9) $ (reg_k0(2) $ (reg_k2(5) $ (reg_k0(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(9),
	datab => reg_k0(2),
	datac => reg_k2(5),
	datad => reg_k0(12),
	combout => \gen_4x:3:u_key|k3_out[1]~14_combout\);

-- Location: LCCOMB_X23_Y28_N20
\gen_4x:3:u_key|k3_out~109\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~109_combout\ = reg_k3(28) $ (reg_k1(4) $ (reg_k1(30) $ (reg_k1(28))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(28),
	datab => reg_k1(4),
	datac => reg_k1(30),
	datad => reg_k1(28),
	combout => \gen_4x:3:u_key|k3_out~109_combout\);

-- Location: LCCOMB_X23_Y24_N16
\gen_4x:1:u_key|k3_out~129\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~129_combout\ = \gen_4x:1:u_key|k3_out[1]~73_combout\ $ (reg_k1(5) $ (reg_k1(2) $ (reg_k3(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out[1]~73_combout\,
	datab => reg_k1(5),
	datac => reg_k1(2),
	datad => reg_k3(8),
	combout => \gen_4x:1:u_key|k3_out~129_combout\);

-- Location: LCCOMB_X23_Y28_N6
\gen_4x:3:u_key|k3_out~110\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~110_combout\ = \gen_4x:3:u_key|k3_out~108_combout\ $ (\gen_4x:3:u_key|k3_out~109_combout\ $ (\gen_4x:1:u_key|k3_out~129_combout\ $ (\gen_4x:3:u_key|k3_out~121_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~108_combout\,
	datab => \gen_4x:3:u_key|k3_out~109_combout\,
	datac => \gen_4x:1:u_key|k3_out~129_combout\,
	datad => \gen_4x:3:u_key|k3_out~121_combout\,
	combout => \gen_4x:3:u_key|k3_out~110_combout\);

-- Location: LCCOMB_X23_Y28_N22
\reg_k3[28]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[28]~feeder_combout\ = \gen_4x:3:u_key|k3_out~110_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~110_combout\,
	combout => \reg_k3[28]~feeder_combout\);

-- Location: FF_X23_Y28_N23
\reg_k3[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[28]~feeder_combout\,
	asdata => \key_in[28]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(28));

-- Location: LCCOMB_X26_Y28_N26
\gen_4x:0:u_key|rot1[24]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[24]~15_combout\ = reg_k1(25) $ (reg_k3(28))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k1(25),
	datac => reg_k3(28),
	combout => \gen_4x:0:u_key|rot1[24]~15_combout\);

-- Location: LCCOMB_X25_Y24_N0
\gen_4x:0:u_key|k3_out~102\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~102_combout\ = reg_k1(27) $ (reg_k3(30) $ (reg_k0(26) $ (!\gen_4x:0:u_key|rot1[25]~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(27),
	datab => reg_k3(30),
	datac => reg_k0(26),
	datad => \gen_4x:0:u_key|rot1[25]~18_combout\,
	combout => \gen_4x:0:u_key|k3_out~102_combout\);

-- Location: FF_X25_Y24_N1
\reg_k0[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~102_combout\,
	asdata => \key_in[26]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(26));

-- Location: LCCOMB_X24_Y25_N22
\gen_4x:1:u_key|k3_out~110\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~110_combout\ = reg_k1(27) $ (reg_k2(23) $ (reg_k0(26) $ (reg_k3(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(27),
	datab => reg_k2(23),
	datac => reg_k0(26),
	datad => reg_k3(30),
	combout => \gen_4x:1:u_key|k3_out~110_combout\);

-- Location: LCCOMB_X25_Y27_N20
\gen_4x:1:u_key|k3_out~117\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~117_combout\ = \gen_4x:3:u_key|k3_out~6_combout\ $ (\gen_4x:0:u_key|rot1[24]~15_combout\ $ (reg_k1(22) $ (!\gen_4x:1:u_key|k3_out~110_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~6_combout\,
	datab => \gen_4x:0:u_key|rot1[24]~15_combout\,
	datac => reg_k1(22),
	datad => \gen_4x:1:u_key|k3_out~110_combout\,
	combout => \gen_4x:1:u_key|k3_out~117_combout\);

-- Location: IOIBUF_X0_Y26_N15
\key_in[22]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(22),
	o => \key_in[22]~input_o\);

-- Location: FF_X25_Y27_N21
\reg_k1[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~117_combout\,
	asdata => \key_in[22]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(22));

-- Location: LCCOMB_X23_Y25_N26
\gen_4x:0:u_key|rot1[20]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[20]~24_combout\ = reg_k1(21) $ (reg_k3(24))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k1(21),
	datad => reg_k3(24),
	combout => \gen_4x:0:u_key|rot1[20]~24_combout\);

-- Location: LCCOMB_X32_Y25_N26
\gen_4x:0:u_key|k3_out~120\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~120_combout\ = reg_k3(25) $ (reg_k1(22) $ (reg_k0(21) $ (!\gen_4x:0:u_key|rot1[20]~24_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(25),
	datab => reg_k1(22),
	datac => reg_k0(21),
	datad => \gen_4x:0:u_key|rot1[20]~24_combout\,
	combout => \gen_4x:0:u_key|k3_out~120_combout\);

-- Location: FF_X32_Y25_N27
\reg_k0[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~120_combout\,
	asdata => \key_in[21]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(21));

-- Location: LCCOMB_X25_Y29_N26
\gen_4x:2:u_key|k3_out~135\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~135_combout\ = reg_k3(29) $ (reg_k1(26) $ (\gen_4x:1:u_key|k3_out~110_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(29),
	datac => reg_k1(26),
	datad => \gen_4x:1:u_key|k3_out~110_combout\,
	combout => \gen_4x:2:u_key|k3_out~135_combout\);

-- Location: LCCOMB_X26_Y29_N20
\gen_4x:2:u_key|k3_out~134\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~134_combout\ = reg_k3(27) $ (reg_k1(24) $ (\gen_4x:0:u_key|rot1[24]~15_combout\ $ (\gen_4x:1:u_key|k3_out~106_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(27),
	datab => reg_k1(24),
	datac => \gen_4x:0:u_key|rot1[24]~15_combout\,
	datad => \gen_4x:1:u_key|k3_out~106_combout\,
	combout => \gen_4x:2:u_key|k3_out~134_combout\);

-- Location: LCCOMB_X25_Y29_N20
\gen_4x:2:u_key|k3_out~90\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~90_combout\ = \gen_4x:2:u_key|k3_out~89_combout\ $ (reg_k1(22) $ (\gen_4x:2:u_key|k3_out~135_combout\ $ (!\gen_4x:2:u_key|k3_out~134_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~89_combout\,
	datab => reg_k1(22),
	datac => \gen_4x:2:u_key|k3_out~135_combout\,
	datad => \gen_4x:2:u_key|k3_out~134_combout\,
	combout => \gen_4x:2:u_key|k3_out~90_combout\);

-- Location: LCCOMB_X25_Y29_N22
\reg_k2[18]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[18]~feeder_combout\ = \gen_4x:2:u_key|k3_out~90_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~90_combout\,
	combout => \reg_k2[18]~feeder_combout\);

-- Location: IOIBUF_X0_Y29_N1
\key_in[18]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(18),
	o => \key_in[18]~input_o\);

-- Location: FF_X25_Y29_N23
\reg_k2[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[18]~feeder_combout\,
	asdata => \key_in[18]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(18));

-- Location: LCCOMB_X25_Y27_N28
\gen_4x:2:u_key|k3_out~78\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~78_combout\ = reg_k3(25) $ (reg_k1(22) $ (reg_k0(21) $ (reg_k2(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(25),
	datab => reg_k1(22),
	datac => reg_k0(21),
	datad => reg_k2(18),
	combout => \gen_4x:2:u_key|k3_out~78_combout\);

-- Location: LCCOMB_X25_Y26_N8
\gen_4x:2:u_key|k3_out~80\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~80_combout\ = reg_k3(24) $ (reg_k1(18) $ (reg_k1(21) $ (reg_k2(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(24),
	datab => reg_k1(18),
	datac => reg_k1(21),
	datad => reg_k2(15),
	combout => \gen_4x:2:u_key|k3_out~80_combout\);

-- Location: LCCOMB_X25_Y25_N22
\gen_4x:2:u_key|k3_out~81\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~81_combout\ = reg_k3(16) $ (\gen_4x:0:u_key|rot1[22]~3_combout\ $ (reg_k1(19) $ (\gen_4x:2:u_key|k3_out~80_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(16),
	datab => \gen_4x:0:u_key|rot1[22]~3_combout\,
	datac => reg_k1(19),
	datad => \gen_4x:2:u_key|k3_out~80_combout\,
	combout => \gen_4x:2:u_key|k3_out~81_combout\);

-- Location: LCCOMB_X27_Y28_N16
\gen_4x:2:u_key|k3_out~82\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~82_combout\ = \gen_4x:2:u_key|k3_out~79_combout\ $ (reg_k3(15) $ (\gen_4x:2:u_key|k3_out~78_combout\ $ (!\gen_4x:2:u_key|k3_out~81_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~79_combout\,
	datab => reg_k3(15),
	datac => \gen_4x:2:u_key|k3_out~78_combout\,
	datad => \gen_4x:2:u_key|k3_out~81_combout\,
	combout => \gen_4x:2:u_key|k3_out~82_combout\);

-- Location: LCCOMB_X27_Y28_N28
\reg_k2[15]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[15]~feeder_combout\ = \gen_4x:2:u_key|k3_out~82_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~82_combout\,
	combout => \reg_k2[15]~feeder_combout\);

-- Location: IOIBUF_X51_Y34_N22
\key_in[15]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(15),
	o => \key_in[15]~input_o\);

-- Location: FF_X27_Y28_N29
\reg_k2[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[15]~feeder_combout\,
	asdata => \key_in[15]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(15));

-- Location: LCCOMB_X27_Y24_N4
\gen_4x:0:u_key|k3_out~116\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~116_combout\ = \gen_4x:0:u_key|rot1[19]~21_combout\ $ (reg_k1(19) $ (reg_k0(19) $ (!reg_k3(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[19]~21_combout\,
	datab => reg_k1(19),
	datac => reg_k0(19),
	datad => reg_k3(22),
	combout => \gen_4x:0:u_key|k3_out~116_combout\);

-- Location: IOIBUF_X53_Y17_N22
\key_in[19]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(19),
	o => \key_in[19]~input_o\);

-- Location: FF_X27_Y24_N5
\reg_k0[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~116_combout\,
	asdata => \key_in[19]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(19));

-- Location: LCCOMB_X27_Y28_N18
\gen_4x:1:u_key|k3_out~104\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~104_combout\ = reg_k2(16) $ (reg_k2(15) $ (reg_k0(19) $ (reg_k0(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(16),
	datab => reg_k2(15),
	datac => reg_k0(19),
	datad => reg_k0(18),
	combout => \gen_4x:1:u_key|k3_out~104_combout\);

-- Location: LCCOMB_X27_Y28_N14
\gen_4x:1:u_key|k3_out~105\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~105_combout\ = \gen_4x:0:u_key|rot1[19]~21_combout\ $ (\gen_4x:1:u_key|k3_out~104_combout\ $ (reg_k1(15) $ (!\gen_4x:0:u_key|rot1[17]~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[19]~21_combout\,
	datab => \gen_4x:1:u_key|k3_out~104_combout\,
	datac => reg_k1(15),
	datad => \gen_4x:0:u_key|rot1[17]~17_combout\,
	combout => \gen_4x:1:u_key|k3_out~105_combout\);

-- Location: FF_X27_Y28_N15
\reg_k1[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~105_combout\,
	asdata => \key_in[15]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(15));

-- Location: LCCOMB_X24_Y26_N4
\gen_4x:2:u_key|k3_out~130\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~130_combout\ = reg_k2(21) $ (reg_k1(24) $ (\gen_4x:1:u_key|k3_out~54_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(21),
	datac => reg_k1(24),
	datad => \gen_4x:1:u_key|k3_out~54_combout\,
	combout => \gen_4x:2:u_key|k3_out~130_combout\);

-- Location: LCCOMB_X24_Y26_N22
\gen_4x:3:u_key|k3_out~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~74_combout\ = reg_k1(18) $ (reg_k1(20) $ (reg_k3(18) $ (reg_k0(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(18),
	datab => reg_k1(20),
	datac => reg_k3(18),
	datad => reg_k0(18),
	combout => \gen_4x:3:u_key|k3_out~74_combout\);

-- Location: LCCOMB_X24_Y26_N24
\gen_4x:1:u_key|k3_out~138\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~138_combout\ = reg_k1(31) $ (reg_k1(26) $ (reg_k3(2) $ (\gen_4x:1:u_key|k3_out~69_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(31),
	datab => reg_k1(26),
	datac => reg_k3(2),
	datad => \gen_4x:1:u_key|k3_out~69_combout\,
	combout => \gen_4x:1:u_key|k3_out~138_combout\);

-- Location: LCCOMB_X24_Y26_N18
\gen_4x:3:u_key|k3_out~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~76_combout\ = \gen_4x:3:u_key|k3_out~75_combout\ $ (\gen_4x:2:u_key|k3_out~130_combout\ $ (\gen_4x:3:u_key|k3_out~74_combout\ $ (!\gen_4x:1:u_key|k3_out~138_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~75_combout\,
	datab => \gen_4x:2:u_key|k3_out~130_combout\,
	datac => \gen_4x:3:u_key|k3_out~74_combout\,
	datad => \gen_4x:1:u_key|k3_out~138_combout\,
	combout => \gen_4x:3:u_key|k3_out~76_combout\);

-- Location: LCCOMB_X24_Y26_N30
\reg_k3[18]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[18]~feeder_combout\ = \gen_4x:3:u_key|k3_out~76_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~76_combout\,
	combout => \reg_k3[18]~feeder_combout\);

-- Location: FF_X24_Y26_N31
\reg_k3[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[18]~feeder_combout\,
	asdata => \key_in[18]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(18));

-- Location: LCCOMB_X25_Y24_N30
\gen_4x:1:u_key|k3_out~96\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~96_combout\ = reg_k2(11) $ (reg_k1(15) $ (reg_k3(18) $ (reg_k0(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(11),
	datab => reg_k1(15),
	datac => reg_k3(18),
	datad => reg_k0(14),
	combout => \gen_4x:1:u_key|k3_out~96_combout\);

-- Location: LCCOMB_X25_Y23_N24
\gen_4x:3:u_key|k3_out~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~18_combout\ = reg_k1(8) $ (\gen_4x:3:u_key|k3_out[1]~14_combout\ $ (\gen_4x:1:u_key|k3_out~96_combout\ $ (\gen_4x:1:u_key|k3_out~76_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(8),
	datab => \gen_4x:3:u_key|k3_out[1]~14_combout\,
	datac => \gen_4x:1:u_key|k3_out~96_combout\,
	datad => \gen_4x:1:u_key|k3_out~76_combout\,
	combout => \gen_4x:3:u_key|k3_out~18_combout\);

-- Location: LCCOMB_X26_Y29_N8
\gen_4x:0:u_key|rot1[14]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[14]~27_combout\ = reg_k3(18) $ (reg_k1(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(18),
	datad => reg_k1(15),
	combout => \gen_4x:0:u_key|rot1[14]~27_combout\);

-- Location: LCCOMB_X27_Y23_N2
\gen_4x:3:u_key|k3_out~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~2_combout\ = reg_k2(11) $ (reg_k0(14))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(11),
	datad => reg_k0(14),
	combout => \gen_4x:3:u_key|k3_out~2_combout\);

-- Location: LCCOMB_X25_Y23_N8
\gen_4x:2:u_key|k3_out~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~47_combout\ = \gen_4x:0:u_key|rot1[13]~26_combout\ $ (\gen_4x:0:u_key|rot1[14]~27_combout\ $ (\gen_4x:3:u_key|k3_out~2_combout\ $ (\gen_4x:0:u_key|rot1[12]~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[13]~26_combout\,
	datab => \gen_4x:0:u_key|rot1[14]~27_combout\,
	datac => \gen_4x:3:u_key|k3_out~2_combout\,
	datad => \gen_4x:0:u_key|rot1[12]~25_combout\,
	combout => \gen_4x:2:u_key|k3_out~47_combout\);

-- Location: LCCOMB_X24_Y26_N14
\gen_4x:3:u_key|k3_out~119\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~119_combout\ = reg_k1(5) $ (reg_k1(1) $ (reg_k3(31) $ (reg_k1(31))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(5),
	datab => reg_k1(1),
	datac => reg_k3(31),
	datad => reg_k1(31),
	combout => \gen_4x:3:u_key|k3_out~119_combout\);

-- Location: LCCOMB_X23_Y26_N14
\gen_4x:3:u_key|k3_out~118\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~118_combout\ = reg_k1(7) $ (reg_k3(15) $ (reg_k1(12) $ (reg_k3(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(7),
	datab => reg_k3(15),
	datac => reg_k1(12),
	datad => reg_k3(11),
	combout => \gen_4x:3:u_key|k3_out~118_combout\);

-- Location: LCCOMB_X27_Y27_N30
\gen_4x:0:u_key|rot1[9]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[9]~20_combout\ = reg_k1(10) $ (reg_k3(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(10),
	datad => reg_k3(13),
	combout => \gen_4x:0:u_key|rot1[9]~20_combout\);

-- Location: LCCOMB_X30_Y28_N22
\gen_4x:0:u_key|k3_out~125\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~125_combout\ = reg_k3(12) $ (reg_k1(9) $ (reg_k0(9) $ (!\gen_4x:0:u_key|rot1[9]~20_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(12),
	datab => reg_k1(9),
	datac => reg_k0(9),
	datad => \gen_4x:0:u_key|rot1[9]~20_combout\,
	combout => \gen_4x:0:u_key|k3_out~125_combout\);

-- Location: IOIBUF_X0_Y14_N8
\key_in[9]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(9),
	o => \key_in[9]~input_o\);

-- Location: FF_X30_Y28_N23
\reg_k0[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~125_combout\,
	asdata => \key_in[9]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(9));

-- Location: LCCOMB_X23_Y27_N10
\Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (\u_ctrl|round_reg\(2) & ((\u_ctrl|round_reg\(3) $ (\u_ctrl|round_reg\(0))) # (!\u_ctrl|round_reg\(1)))) # (!\u_ctrl|round_reg\(2) & (\u_ctrl|round_reg\(3) & (\u_ctrl|round_reg\(1) $ (!\u_ctrl|round_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|round_reg\(3),
	datab => \u_ctrl|round_reg\(1),
	datac => \u_ctrl|round_reg\(2),
	datad => \u_ctrl|round_reg\(0),
	combout => \Mux0~0_combout\);

-- Location: LCCOMB_X25_Y23_N30
\gen_4x:3:u_key|k3_out[0]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[0]~8_combout\ = reg_k0(0) $ (reg_k2(6) $ (reg_k0(9) $ (\Mux0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(0),
	datab => reg_k2(6),
	datac => reg_k0(9),
	datad => \Mux0~0_combout\,
	combout => \gen_4x:3:u_key|k3_out[0]~8_combout\);

-- Location: LCCOMB_X25_Y23_N4
\gen_4x:3:u_key|k3_out[0]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[0]~9_combout\ = reg_k1(8) $ (reg_k2(3) $ (\gen_4x:3:u_key|k3_out[0]~8_combout\ $ (\gen_4x:3:u_key|k3_out[0]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(8),
	datab => reg_k2(3),
	datac => \gen_4x:3:u_key|k3_out[0]~8_combout\,
	datad => \gen_4x:3:u_key|k3_out[0]~4_combout\,
	combout => \gen_4x:3:u_key|k3_out[0]~9_combout\);

-- Location: LCCOMB_X23_Y26_N0
\gen_4x:3:u_key|k3_out~120\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~120_combout\ = \gen_4x:3:u_key|k3_out~114_combout\ $ (\gen_4x:3:u_key|k3_out~119_combout\ $ (\gen_4x:3:u_key|k3_out~118_combout\ $ (!\gen_4x:3:u_key|k3_out[0]~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~114_combout\,
	datab => \gen_4x:3:u_key|k3_out~119_combout\,
	datac => \gen_4x:3:u_key|k3_out~118_combout\,
	datad => \gen_4x:3:u_key|k3_out[0]~9_combout\,
	combout => \gen_4x:3:u_key|k3_out~120_combout\);

-- Location: LCCOMB_X23_Y26_N10
\reg_k3[31]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[31]~feeder_combout\ = \gen_4x:3:u_key|k3_out~120_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~120_combout\,
	combout => \reg_k3[31]~feeder_combout\);

-- Location: FF_X23_Y26_N11
\reg_k3[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[31]~feeder_combout\,
	asdata => \key_in[31]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(31));

-- Location: LCCOMB_X24_Y25_N16
\gen_4x:2:u_key|k3_out~131\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~131_combout\ = reg_k1(25) $ (reg_k3(31) $ (reg_k3(19) $ (reg_k1(28))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(25),
	datab => reg_k3(31),
	datac => reg_k3(19),
	datad => reg_k1(28),
	combout => \gen_4x:2:u_key|k3_out~131_combout\);

-- Location: LCCOMB_X23_Y26_N18
\gen_4x:1:u_key|k3_out~118\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~118_combout\ = reg_k0(31) $ (reg_k2(28))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(31),
	datad => reg_k2(28),
	combout => \gen_4x:1:u_key|k3_out~118_combout\);

-- Location: LCCOMB_X24_Y28_N24
\gen_4x:2:u_key|k3_out~136\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~136_combout\ = reg_k3(2) $ (reg_k1(31) $ (\gen_4x:0:u_key|rot1[31]~14_combout\ $ (\gen_4x:1:u_key|k3_out~118_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(2),
	datab => reg_k1(31),
	datac => \gen_4x:0:u_key|rot1[31]~14_combout\,
	datad => \gen_4x:1:u_key|k3_out~118_combout\,
	combout => \gen_4x:2:u_key|k3_out~136_combout\);

-- Location: LCCOMB_X28_Y23_N14
\gen_4x:3:u_key|k3_out~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~5_combout\ = reg_k0(20) $ (reg_k2(17))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k0(20),
	datad => reg_k2(17),
	combout => \gen_4x:3:u_key|k3_out~5_combout\);

-- Location: LCCOMB_X27_Y28_N0
\gen_4x:1:u_key|k3_out~109\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~109_combout\ = \gen_4x:0:u_key|rot1[19]~21_combout\ $ (\gen_4x:2:u_key|k3_out~78_combout\ $ (reg_k1(17) $ (!\gen_4x:3:u_key|k3_out~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[19]~21_combout\,
	datab => \gen_4x:2:u_key|k3_out~78_combout\,
	datac => reg_k1(17),
	datad => \gen_4x:3:u_key|k3_out~5_combout\,
	combout => \gen_4x:1:u_key|k3_out~109_combout\);

-- Location: IOIBUF_X25_Y0_N15
\key_in[17]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(17),
	o => \key_in[17]~input_o\);

-- Location: FF_X27_Y28_N1
\reg_k1[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~109_combout\,
	asdata => \key_in[17]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(17));

-- Location: LCCOMB_X26_Y28_N8
\gen_4x:0:u_key|k3_out~110\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~110_combout\ = \gen_4x:0:u_key|rot1[24]~15_combout\ $ (reg_k1(24) $ (reg_k0(24) $ (!reg_k3(27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[24]~15_combout\,
	datab => reg_k1(24),
	datac => reg_k0(24),
	datad => reg_k3(27),
	combout => \gen_4x:0:u_key|k3_out~110_combout\);

-- Location: IOIBUF_X18_Y34_N22
\key_in[24]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(24),
	o => \key_in[24]~input_o\);

-- Location: FF_X26_Y28_N9
\reg_k0[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~110_combout\,
	asdata => \key_in[24]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(24));

-- Location: LCCOMB_X26_Y28_N16
\gen_4x:3:u_key|k3_out~92\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~92_combout\ = reg_k3(23) $ (reg_k0(24) $ (reg_k1(25) $ (reg_k1(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(23),
	datab => reg_k0(24),
	datac => reg_k1(25),
	datad => reg_k1(23),
	combout => \gen_4x:3:u_key|k3_out~92_combout\);

-- Location: LCCOMB_X26_Y26_N26
\gen_4x:0:u_key|rot1[3]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[3]~10_combout\ = reg_k3(7) $ (reg_k1(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(7),
	datad => reg_k1(4),
	combout => \gen_4x:0:u_key|rot1[3]~10_combout\);

-- Location: LCCOMB_X25_Y28_N16
\gen_4x:3:u_key|k3_out~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~7_combout\ = reg_k2(27) $ (reg_k1(31) $ (\gen_4x:1:u_key|k3_out[0]~56_combout\ $ (\gen_4x:0:u_key|rot1[3]~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(27),
	datab => reg_k1(31),
	datac => \gen_4x:1:u_key|k3_out[0]~56_combout\,
	datad => \gen_4x:0:u_key|rot1[3]~10_combout\,
	combout => \gen_4x:3:u_key|k3_out~7_combout\);

-- Location: LCCOMB_X25_Y28_N10
\gen_4x:3:u_key|k3_out~93\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~93_combout\ = \gen_4x:1:u_key|k3_out~84_combout\ $ (\gen_4x:3:u_key|k3_out~92_combout\ $ (\gen_4x:3:u_key|k3_out~88_combout\ $ (\gen_4x:3:u_key|k3_out~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~84_combout\,
	datab => \gen_4x:3:u_key|k3_out~92_combout\,
	datac => \gen_4x:3:u_key|k3_out~88_combout\,
	datad => \gen_4x:3:u_key|k3_out~7_combout\,
	combout => \gen_4x:3:u_key|k3_out~93_combout\);

-- Location: LCCOMB_X25_Y28_N14
\reg_k3[23]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[23]~feeder_combout\ = \gen_4x:3:u_key|k3_out~93_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~93_combout\,
	combout => \reg_k3[23]~feeder_combout\);

-- Location: IOIBUF_X18_Y0_N8
\key_in[23]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(23),
	o => \key_in[23]~input_o\);

-- Location: FF_X25_Y28_N15
\reg_k3[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[23]~feeder_combout\,
	asdata => \key_in[23]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(23));

-- Location: LCCOMB_X26_Y25_N18
\gen_4x:2:u_key|k3_out~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~76_combout\ = reg_k1(20) $ (reg_k1(17) $ (reg_k2(14) $ (reg_k3(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(20),
	datab => reg_k1(17),
	datac => reg_k2(14),
	datad => reg_k3(23),
	combout => \gen_4x:2:u_key|k3_out~76_combout\);

-- Location: LCCOMB_X24_Y24_N14
\gen_4x:1:u_key|k3_out~126\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~126_combout\ = reg_k1(31) $ (reg_k1(2) $ (reg_k3(5) $ (\gen_4x:1:u_key|k3_out~57_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(31),
	datab => reg_k1(2),
	datac => reg_k3(5),
	datad => \gen_4x:1:u_key|k3_out~57_combout\,
	combout => \gen_4x:1:u_key|k3_out~126_combout\);

-- Location: LCCOMB_X23_Y25_N4
\gen_4x:2:u_key|k3_out~107\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~107_combout\ = reg_k3(25) $ (reg_k1(27))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(25),
	datad => reg_k1(27),
	combout => \gen_4x:2:u_key|k3_out~107_combout\);

-- Location: LCCOMB_X26_Y26_N22
\gen_4x:2:u_key|k3_out~120\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~120_combout\ = reg_k3(7) $ (reg_k3(30) $ (reg_k3(29) $ (reg_k1(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(7),
	datab => reg_k3(30),
	datac => reg_k3(29),
	datad => reg_k1(4),
	combout => \gen_4x:2:u_key|k3_out~120_combout\);

-- Location: LCCOMB_X25_Y24_N22
\gen_4x:0:u_key|k3_out~121\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~121_combout\ = reg_k3(9) $ (\gen_4x:0:u_key|rot1[4]~16_combout\ $ (reg_k0(5) $ (!reg_k1(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(9),
	datab => \gen_4x:0:u_key|rot1[4]~16_combout\,
	datac => reg_k0(5),
	datad => reg_k1(6),
	combout => \gen_4x:0:u_key|k3_out~121_combout\);

-- Location: IOIBUF_X14_Y34_N15
\key_in[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(5),
	o => \key_in[5]~input_o\);

-- Location: FF_X25_Y24_N23
\reg_k0[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~121_combout\,
	asdata => \key_in[5]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(5));

-- Location: LCCOMB_X24_Y24_N4
\gen_4x:1:u_key|k3_out[1]~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out[1]~73_combout\ = reg_k2(2) $ (reg_k0(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k2(2),
	datad => reg_k0(5),
	combout => \gen_4x:1:u_key|k3_out[1]~73_combout\);

-- Location: LCCOMB_X24_Y24_N24
\gen_4x:2:u_key|k3_out~121\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~121_combout\ = \gen_4x:0:u_key|rot1[5]~1_combout\ $ (reg_k1(1) $ (\gen_4x:1:u_key|k3_out[1]~73_combout\ $ (reg_k2(29))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[5]~1_combout\,
	datab => reg_k1(1),
	datac => \gen_4x:1:u_key|k3_out[1]~73_combout\,
	datad => reg_k2(29),
	combout => \gen_4x:2:u_key|k3_out~121_combout\);

-- Location: LCCOMB_X24_Y24_N18
\gen_4x:2:u_key|k3_out~122\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~122_combout\ = \gen_4x:1:u_key|k3_out[0]~60_combout\ $ (\gen_4x:2:u_key|k3_out~120_combout\ $ (\gen_4x:0:u_key|rot1[2]~12_combout\ $ (\gen_4x:2:u_key|k3_out~121_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out[0]~60_combout\,
	datab => \gen_4x:2:u_key|k3_out~120_combout\,
	datac => \gen_4x:0:u_key|rot1[2]~12_combout\,
	datad => \gen_4x:2:u_key|k3_out~121_combout\,
	combout => \gen_4x:2:u_key|k3_out~122_combout\);

-- Location: LCCOMB_X24_Y28_N30
\reg_k2[29]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[29]~feeder_combout\ = \gen_4x:2:u_key|k3_out~122_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~122_combout\,
	combout => \reg_k2[29]~feeder_combout\);

-- Location: IOIBUF_X0_Y27_N1
\key_in[29]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(29),
	o => \key_in[29]~input_o\);

-- Location: FF_X24_Y28_N31
\reg_k2[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[29]~feeder_combout\,
	asdata => \key_in[29]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(29));

-- Location: LCCOMB_X28_Y24_N12
\gen_4x:0:u_key|k3_out~127\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~127_combout\ = reg_k1(13) $ (reg_k3(16) $ (reg_k0(13) $ (!\gen_4x:0:u_key|rot1[13]~26_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(13),
	datab => reg_k3(16),
	datac => reg_k0(13),
	datad => \gen_4x:0:u_key|rot1[13]~26_combout\,
	combout => \gen_4x:0:u_key|k3_out~127_combout\);

-- Location: FF_X28_Y24_N13
\reg_k0[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~127_combout\,
	asdata => \key_in[13]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(13));

-- Location: LCCOMB_X25_Y26_N30
\gen_4x:3:u_key|k3_out~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~54_combout\ = reg_k2(16) $ (reg_k3(12) $ (reg_k1(12) $ (reg_k0(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(16),
	datab => reg_k3(12),
	datac => reg_k1(12),
	datad => reg_k0(13),
	combout => \gen_4x:3:u_key|k3_out~54_combout\);

-- Location: LCCOMB_X32_Y25_N2
\gen_4x:1:u_key|k3_out~111\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~111_combout\ = reg_k0(22) $ (reg_k2(19) $ (reg_k0(21) $ (reg_k2(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(22),
	datab => reg_k2(19),
	datac => reg_k0(21),
	datad => reg_k2(18),
	combout => \gen_4x:1:u_key|k3_out~111_combout\);

-- Location: LCCOMB_X26_Y28_N24
\gen_4x:1:u_key|k3_out~115\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~115_combout\ = \gen_4x:2:u_key|k3_out~94_combout\ $ (reg_k1(20) $ (\gen_4x:0:u_key|rot1[24]~15_combout\ $ (\gen_4x:1:u_key|k3_out~106_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~94_combout\,
	datab => reg_k1(20),
	datac => \gen_4x:0:u_key|rot1[24]~15_combout\,
	datad => \gen_4x:1:u_key|k3_out~106_combout\,
	combout => \gen_4x:1:u_key|k3_out~115_combout\);

-- Location: LCCOMB_X26_Y25_N28
\gen_4x:3:u_key|k3_out~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~53_combout\ = reg_k0(12) $ (\gen_4x:1:u_key|k3_out~111_combout\ $ (\gen_4x:1:u_key|k3_out~115_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(12),
	datac => \gen_4x:1:u_key|k3_out~111_combout\,
	datad => \gen_4x:1:u_key|k3_out~115_combout\,
	combout => \gen_4x:3:u_key|k3_out~53_combout\);

-- Location: LCCOMB_X25_Y25_N6
\gen_4x:3:u_key|k3_out~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~55_combout\ = reg_k1(14) $ (\gen_4x:2:u_key|k3_out~80_combout\ $ (\gen_4x:3:u_key|k3_out~54_combout\ $ (!\gen_4x:3:u_key|k3_out~53_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(14),
	datab => \gen_4x:2:u_key|k3_out~80_combout\,
	datac => \gen_4x:3:u_key|k3_out~54_combout\,
	datad => \gen_4x:3:u_key|k3_out~53_combout\,
	combout => \gen_4x:3:u_key|k3_out~55_combout\);

-- Location: LCCOMB_X25_Y25_N14
\reg_k3[12]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[12]~feeder_combout\ = \gen_4x:3:u_key|k3_out~55_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~55_combout\,
	combout => \reg_k3[12]~feeder_combout\);

-- Location: FF_X25_Y25_N15
\reg_k3[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[12]~feeder_combout\,
	asdata => \key_in[12]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(12));

-- Location: LCCOMB_X23_Y28_N14
\gen_4x:2:u_key|k3_out[0]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out[0]~26_combout\ = reg_k3(12) $ (reg_k1(9) $ (reg_k3(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k3(12),
	datac => reg_k1(9),
	datad => reg_k3(1),
	combout => \gen_4x:2:u_key|k3_out[0]~26_combout\);

-- Location: LCCOMB_X23_Y28_N12
\gen_4x:2:u_key|k3_out[0]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out[0]~31_combout\ = \gen_4x:2:u_key|k3_out[0]~30_combout\ $ (\gen_4x:2:u_key|k3_out[0]~26_combout\ $ (reg_k1(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out[0]~30_combout\,
	datab => \gen_4x:2:u_key|k3_out[0]~26_combout\,
	datad => reg_k1(4),
	combout => \gen_4x:2:u_key|k3_out[0]~31_combout\);

-- Location: FF_X23_Y28_N13
\reg_k2[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:2:u_key|k3_out[0]~31_combout\,
	asdata => \key_in[0]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(0));

-- Location: LCCOMB_X23_Y25_N28
\gen_4x:3:u_key|k3_out~98\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~98_combout\ = reg_k0(3) $ (reg_k0(26) $ (reg_k2(29) $ (reg_k2(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(3),
	datab => reg_k0(26),
	datac => reg_k2(29),
	datad => reg_k2(0),
	combout => \gen_4x:3:u_key|k3_out~98_combout\);

-- Location: LCCOMB_X23_Y25_N18
\gen_4x:3:u_key|k3_out~99\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~99_combout\ = \gen_4x:3:u_key|k3_out~94_combout\ $ (reg_k1(25) $ (\gen_4x:2:u_key|k3_out~107_combout\ $ (\gen_4x:3:u_key|k3_out~98_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~94_combout\,
	datab => reg_k1(25),
	datac => \gen_4x:2:u_key|k3_out~107_combout\,
	datad => \gen_4x:3:u_key|k3_out~98_combout\,
	combout => \gen_4x:3:u_key|k3_out~99_combout\);

-- Location: LCCOMB_X23_Y25_N20
\gen_4x:3:u_key|k3_out~100\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~100_combout\ = reg_k1(1) $ (\gen_4x:1:u_key|k3_out[1]~66_combout\ $ (\gen_4x:1:u_key|k3_out~126_combout\ $ (\gen_4x:3:u_key|k3_out~99_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(1),
	datab => \gen_4x:1:u_key|k3_out[1]~66_combout\,
	datac => \gen_4x:1:u_key|k3_out~126_combout\,
	datad => \gen_4x:3:u_key|k3_out~99_combout\,
	combout => \gen_4x:3:u_key|k3_out~100_combout\);

-- Location: LCCOMB_X23_Y25_N8
\reg_k3[25]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[25]~feeder_combout\ = \gen_4x:3:u_key|k3_out~100_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~100_combout\,
	combout => \reg_k3[25]~feeder_combout\);

-- Location: IOIBUF_X18_Y34_N15
\key_in[25]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(25),
	o => \key_in[25]~input_o\);

-- Location: FF_X23_Y25_N9
\reg_k3[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[25]~feeder_combout\,
	asdata => \key_in[25]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(25));

-- Location: LCCOMB_X32_Y25_N20
\gen_4x:0:u_key|rot1[21]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[21]~7_combout\ = reg_k3(25) $ (reg_k1(22))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(25),
	datad => reg_k1(22),
	combout => \gen_4x:0:u_key|rot1[21]~7_combout\);

-- Location: LCCOMB_X32_Y25_N24
\gen_4x:2:u_key|k3_out~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~75_combout\ = reg_k0(22) $ (reg_k2(19) $ (\gen_4x:0:u_key|rot1[22]~3_combout\ $ (\gen_4x:0:u_key|rot1[21]~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(22),
	datab => reg_k2(19),
	datac => \gen_4x:0:u_key|rot1[22]~3_combout\,
	datad => \gen_4x:0:u_key|rot1[21]~7_combout\,
	combout => \gen_4x:2:u_key|k3_out~75_combout\);

-- Location: LCCOMB_X26_Y25_N8
\gen_4x:2:u_key|k3_out~77\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~77_combout\ = \gen_4x:2:u_key|k3_out~74_combout\ $ (\gen_4x:2:u_key|k3_out~76_combout\ $ (\gen_4x:2:u_key|k3_out~67_combout\ $ (!\gen_4x:2:u_key|k3_out~75_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~74_combout\,
	datab => \gen_4x:2:u_key|k3_out~76_combout\,
	datac => \gen_4x:2:u_key|k3_out~67_combout\,
	datad => \gen_4x:2:u_key|k3_out~75_combout\,
	combout => \gen_4x:2:u_key|k3_out~77_combout\);

-- Location: LCCOMB_X26_Y25_N26
\reg_k2[14]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[14]~feeder_combout\ = \gen_4x:2:u_key|k3_out~77_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:2:u_key|k3_out~77_combout\,
	combout => \reg_k2[14]~feeder_combout\);

-- Location: IOIBUF_X20_Y34_N15
\key_in[14]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(14),
	o => \key_in[14]~input_o\);

-- Location: FF_X26_Y25_N27
\reg_k2[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[14]~feeder_combout\,
	asdata => \key_in[14]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(14));

-- Location: LCCOMB_X31_Y26_N14
\gen_4x:0:u_key|k3_out~112\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~112_combout\ = reg_k1(17) $ (reg_k3(20) $ (reg_k0(17) $ (!\gen_4x:0:u_key|rot1[17]~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(17),
	datab => reg_k3(20),
	datac => reg_k0(17),
	datad => \gen_4x:0:u_key|rot1[17]~17_combout\,
	combout => \gen_4x:0:u_key|k3_out~112_combout\);

-- Location: FF_X31_Y26_N15
\reg_k0[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~112_combout\,
	asdata => \key_in[17]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(17));

-- Location: LCCOMB_X27_Y25_N26
\gen_4x:2:u_key|k3_out~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~57_combout\ = reg_k3(21) $ (reg_k1(18) $ (reg_k2(14) $ (reg_k0(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(21),
	datab => reg_k1(18),
	datac => reg_k2(14),
	datad => reg_k0(17),
	combout => \gen_4x:2:u_key|k3_out~57_combout\);

-- Location: LCCOMB_X27_Y25_N24
\gen_4x:3:u_key|k3_out~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~30_combout\ = reg_k2(9) $ (reg_k0(6) $ (reg_k1(7) $ (reg_k3(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(9),
	datab => reg_k0(6),
	datac => reg_k1(7),
	datad => reg_k3(5),
	combout => \gen_4x:3:u_key|k3_out~30_combout\);

-- Location: LCCOMB_X27_Y25_N2
\gen_4x:3:u_key|k3_out~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~31_combout\ = reg_k1(5) $ (reg_k1(13) $ (\gen_4x:2:u_key|k3_out~57_combout\ $ (\gen_4x:3:u_key|k3_out~30_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(5),
	datab => reg_k1(13),
	datac => \gen_4x:2:u_key|k3_out~57_combout\,
	datad => \gen_4x:3:u_key|k3_out~30_combout\,
	combout => \gen_4x:3:u_key|k3_out~31_combout\);

-- Location: LCCOMB_X27_Y25_N18
\gen_4x:3:u_key|k3_out~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~26_combout\ = reg_k0(15) $ (reg_k0(5) $ (\gen_4x:1:u_key|k3_out~91_combout\ $ (reg_k2(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(15),
	datab => reg_k0(5),
	datac => \gen_4x:1:u_key|k3_out~91_combout\,
	datad => reg_k2(12),
	combout => \gen_4x:3:u_key|k3_out~26_combout\);

-- Location: LCCOMB_X27_Y25_N6
\gen_4x:3:u_key|k3_out~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~32_combout\ = \gen_4x:2:u_key|k3_out~54_combout\ $ (\gen_4x:3:u_key|k3_out~31_combout\ $ (!\gen_4x:3:u_key|k3_out~26_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~54_combout\,
	datab => \gen_4x:3:u_key|k3_out~31_combout\,
	datad => \gen_4x:3:u_key|k3_out~26_combout\,
	combout => \gen_4x:3:u_key|k3_out~32_combout\);

-- Location: FF_X27_Y25_N7
\reg_k3[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_key|k3_out~32_combout\,
	asdata => \key_in[5]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(5));

-- Location: LCCOMB_X24_Y28_N10
\gen_4x:2:u_key|k3_out~137\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~137_combout\ = reg_k1(2) $ (reg_k3(5) $ (\gen_4x:0:u_key|rot1[0]~13_combout\ $ (\gen_4x:1:u_key|k3_out~83_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(2),
	datab => reg_k3(5),
	datac => \gen_4x:0:u_key|rot1[0]~13_combout\,
	datad => \gen_4x:1:u_key|k3_out~83_combout\,
	combout => \gen_4x:2:u_key|k3_out~137_combout\);

-- Location: LCCOMB_X24_Y28_N18
\gen_4x:2:u_key|k3_out~111\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~111_combout\ = \gen_4x:2:u_key|k3_out~110_combout\ $ (\gen_4x:2:u_key|k3_out~136_combout\ $ (reg_k2(25) $ (\gen_4x:2:u_key|k3_out~137_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~110_combout\,
	datab => \gen_4x:2:u_key|k3_out~136_combout\,
	datac => reg_k2(25),
	datad => \gen_4x:2:u_key|k3_out~137_combout\,
	combout => \gen_4x:2:u_key|k3_out~111_combout\);

-- Location: FF_X24_Y28_N19
\reg_k2[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:2:u_key|k3_out~111_combout\,
	asdata => \key_in[25]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(25));

-- Location: LCCOMB_X25_Y25_N8
\gen_4x:3:u_key|k3_out[0]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[0]~10_combout\ = reg_k0(1) $ (reg_k1(9) $ (reg_k3(12) $ (reg_k2(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(1),
	datab => reg_k1(9),
	datac => reg_k3(12),
	datad => reg_k2(4),
	combout => \gen_4x:3:u_key|k3_out[0]~10_combout\);

-- Location: LCCOMB_X25_Y25_N18
\gen_4x:3:u_key|k3_out[0]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[0]~11_combout\ = reg_k1(2) $ (reg_k1(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(2),
	datad => reg_k1(0),
	combout => \gen_4x:3:u_key|k3_out[0]~11_combout\);

-- Location: LCCOMB_X25_Y25_N24
\gen_4x:3:u_key|k3_out[0]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[0]~12_combout\ = \Mux3~0_combout\ $ (reg_k3(0) $ (reg_k1(6) $ (\gen_4x:3:u_key|k3_out[0]~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux3~0_combout\,
	datab => reg_k3(0),
	datac => reg_k1(6),
	datad => \gen_4x:3:u_key|k3_out[0]~11_combout\,
	combout => \gen_4x:3:u_key|k3_out[0]~12_combout\);

-- Location: LCCOMB_X25_Y25_N2
\gen_4x:3:u_key|k3_out[0]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[0]~13_combout\ = \gen_4x:3:u_key|k3_out[0]~9_combout\ $ (\gen_4x:3:u_key|k3_out[0]~10_combout\ $ (\gen_4x:1:u_key|k3_out~92_combout\ $ (\gen_4x:3:u_key|k3_out[0]~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out[0]~9_combout\,
	datab => \gen_4x:3:u_key|k3_out[0]~10_combout\,
	datac => \gen_4x:1:u_key|k3_out~92_combout\,
	datad => \gen_4x:3:u_key|k3_out[0]~12_combout\,
	combout => \gen_4x:3:u_key|k3_out[0]~13_combout\);

-- Location: LCCOMB_X25_Y25_N4
\reg_k3[0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[0]~feeder_combout\ = \gen_4x:3:u_key|k3_out[0]~13_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out[0]~13_combout\,
	combout => \reg_k3[0]~feeder_combout\);

-- Location: FF_X25_Y25_N5
\reg_k3[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[0]~feeder_combout\,
	asdata => \key_in[0]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(0));

-- Location: LCCOMB_X24_Y28_N28
\gen_4x:1:u_key|k3_out~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~53_combout\ = reg_k0(28) $ (reg_k2(25) $ (reg_k1(29) $ (reg_k3(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(28),
	datab => reg_k2(25),
	datac => reg_k1(29),
	datad => reg_k3(0),
	combout => \gen_4x:1:u_key|k3_out~53_combout\);

-- Location: LCCOMB_X24_Y26_N26
\gen_4x:2:u_key|k3_out~102\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~102_combout\ = \gen_4x:2:u_key|k3_out~101_combout\ $ (\gen_4x:2:u_key|k3_out~98_combout\ $ (\gen_4x:1:u_key|k3_out~53_combout\ $ (!\gen_4x:1:u_key|k3_out~138_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~101_combout\,
	datab => \gen_4x:2:u_key|k3_out~98_combout\,
	datac => \gen_4x:1:u_key|k3_out~53_combout\,
	datad => \gen_4x:1:u_key|k3_out~138_combout\,
	combout => \gen_4x:2:u_key|k3_out~102_combout\);

-- Location: LCCOMB_X25_Y28_N28
\reg_k2[22]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[22]~feeder_combout\ = \gen_4x:2:u_key|k3_out~102_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~102_combout\,
	combout => \reg_k2[22]~feeder_combout\);

-- Location: FF_X25_Y28_N29
\reg_k2[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[22]~feeder_combout\,
	asdata => \key_in[22]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(22));

-- Location: LCCOMB_X24_Y28_N20
\gen_4x:1:u_key|k3_out~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~62_combout\ = reg_k0(28) $ (reg_k2(26) $ (reg_k0(29) $ (reg_k2(25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(28),
	datab => reg_k2(26),
	datac => reg_k0(29),
	datad => reg_k2(25),
	combout => \gen_4x:1:u_key|k3_out~62_combout\);

-- Location: LCCOMB_X24_Y26_N12
\gen_4x:3:u_key|k3_out~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~75_combout\ = reg_k2(22) $ (reg_k0(19) $ (\gen_4x:1:u_key|k3_out~62_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k2(22),
	datac => reg_k0(19),
	datad => \gen_4x:1:u_key|k3_out~62_combout\,
	combout => \gen_4x:3:u_key|k3_out~75_combout\);

-- Location: LCCOMB_X25_Y28_N30
\gen_4x:2:u_key|k3_out~112\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~112_combout\ = reg_k1(3) $ (reg_k3(6) $ (reg_k1(30) $ (reg_k3(27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(3),
	datab => reg_k3(6),
	datac => reg_k1(30),
	datad => reg_k3(27),
	combout => \gen_4x:2:u_key|k3_out~112_combout\);

-- Location: LCCOMB_X25_Y28_N2
\gen_4x:2:u_key|k3_out~115\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~115_combout\ = \gen_4x:2:u_key|k3_out~137_combout\ $ (reg_k3(28) $ (\gen_4x:2:u_key|k3_out~112_combout\ $ (\gen_4x:3:u_key|k3_out~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~137_combout\,
	datab => reg_k3(28),
	datac => \gen_4x:2:u_key|k3_out~112_combout\,
	datad => \gen_4x:3:u_key|k3_out~7_combout\,
	combout => \gen_4x:2:u_key|k3_out~115_combout\);

-- Location: LCCOMB_X25_Y28_N22
\reg_k2[27]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[27]~feeder_combout\ = \gen_4x:2:u_key|k3_out~115_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~115_combout\,
	combout => \reg_k2[27]~feeder_combout\);

-- Location: IOIBUF_X53_Y17_N15
\key_in[27]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(27),
	o => \key_in[27]~input_o\);

-- Location: FF_X25_Y28_N23
\reg_k2[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[27]~feeder_combout\,
	asdata => \key_in[27]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(27));

-- Location: LCCOMB_X24_Y25_N18
\gen_4x:3:u_key|k3_out~77\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~77_combout\ = reg_k0(30) $ (reg_k2(27) $ (reg_k0(20) $ (\gen_4x:1:u_key|k3_out~118_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(30),
	datab => reg_k2(27),
	datac => reg_k0(20),
	datad => \gen_4x:1:u_key|k3_out~118_combout\,
	combout => \gen_4x:3:u_key|k3_out~77_combout\);

-- Location: LCCOMB_X24_Y25_N2
\gen_4x:3:u_key|k3_out~79\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~79_combout\ = \gen_4x:3:u_key|k3_out~78_combout\ $ (\gen_4x:2:u_key|k3_out~131_combout\ $ (\gen_4x:3:u_key|k3_out~75_combout\ $ (!\gen_4x:3:u_key|k3_out~77_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~78_combout\,
	datab => \gen_4x:2:u_key|k3_out~131_combout\,
	datac => \gen_4x:3:u_key|k3_out~75_combout\,
	datad => \gen_4x:3:u_key|k3_out~77_combout\,
	combout => \gen_4x:3:u_key|k3_out~79_combout\);

-- Location: LCCOMB_X25_Y25_N10
\reg_k3[19]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[19]~feeder_combout\ = \gen_4x:3:u_key|k3_out~79_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~79_combout\,
	combout => \reg_k3[19]~feeder_combout\);

-- Location: FF_X25_Y25_N11
\reg_k3[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[19]~feeder_combout\,
	asdata => \key_in[19]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(19));

-- Location: LCCOMB_X26_Y29_N6
\gen_4x:0:u_key|k3_out~129\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~129_combout\ = reg_k1(16) $ (\gen_4x:0:u_key|rot1[14]~27_combout\ $ (reg_k0(15) $ (!reg_k3(19))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(16),
	datab => \gen_4x:0:u_key|rot1[14]~27_combout\,
	datac => reg_k0(15),
	datad => reg_k3(19),
	combout => \gen_4x:0:u_key|k3_out~129_combout\);

-- Location: LCCOMB_X30_Y29_N4
\reg_k0[15]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k0[15]~feeder_combout\ = \gen_4x:0:u_key|k3_out~129_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:0:u_key|k3_out~129_combout\,
	combout => \reg_k0[15]~feeder_combout\);

-- Location: FF_X30_Y29_N5
\reg_k0[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k0[15]~feeder_combout\,
	asdata => \key_in[15]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(15));

-- Location: LCCOMB_X27_Y25_N8
\gen_4x:2:u_key|k3_out~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~48_combout\ = reg_k1(15) $ (reg_k0(15) $ (reg_k3(18) $ (reg_k2(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(15),
	datab => reg_k0(15),
	datac => reg_k3(18),
	datad => reg_k2(12),
	combout => \gen_4x:2:u_key|k3_out~48_combout\);

-- Location: LCCOMB_X26_Y23_N20
\gen_4x:2:u_key|k3_out~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~59_combout\ = \gen_4x:2:u_key|k3_out~58_combout\ $ (\gen_4x:2:u_key|k3_out~48_combout\ $ (reg_k2(9) $ (!\gen_4x:2:u_key|k3_out~57_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~58_combout\,
	datab => \gen_4x:2:u_key|k3_out~48_combout\,
	datac => reg_k2(9),
	datad => \gen_4x:2:u_key|k3_out~57_combout\,
	combout => \gen_4x:2:u_key|k3_out~59_combout\);

-- Location: FF_X26_Y23_N21
\reg_k2[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:2:u_key|k3_out~59_combout\,
	asdata => \key_in[9]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(9));

-- Location: LCCOMB_X28_Y27_N8
\gen_4x:1:u_key|k3_out~82\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~82_combout\ = reg_k0(12) $ (reg_k1(12) $ (reg_k3(15) $ (reg_k2(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(12),
	datab => reg_k1(12),
	datac => reg_k3(15),
	datad => reg_k2(9),
	combout => \gen_4x:1:u_key|k3_out~82_combout\);

-- Location: LCCOMB_X25_Y23_N2
\gen_4x:2:u_key|k3_out~132\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~132_combout\ = \gen_4x:2:u_key|k3_out~46_combout\ $ (reg_k1(9) $ (\gen_4x:2:u_key|k3_out~47_combout\ $ (!\gen_4x:1:u_key|k3_out~82_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~46_combout\,
	datab => reg_k1(9),
	datac => \gen_4x:2:u_key|k3_out~47_combout\,
	datad => \gen_4x:1:u_key|k3_out~82_combout\,
	combout => \gen_4x:2:u_key|k3_out~132_combout\);

-- Location: LCCOMB_X25_Y23_N20
\reg_k2[6]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[6]~feeder_combout\ = \gen_4x:2:u_key|k3_out~132_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~132_combout\,
	combout => \reg_k2[6]~feeder_combout\);

-- Location: IOIBUF_X14_Y0_N1
\key_in[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(6),
	o => \key_in[6]~input_o\);

-- Location: FF_X25_Y23_N21
\reg_k2[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[6]~feeder_combout\,
	asdata => \key_in[6]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(6));

-- Location: LCCOMB_X25_Y23_N10
\gen_4x:3:u_key|k3_out~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~19_combout\ = reg_k0(3) $ (reg_k2(6) $ (reg_k2(10) $ (reg_k0(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(3),
	datab => reg_k2(6),
	datac => reg_k2(10),
	datad => reg_k0(13),
	combout => \gen_4x:3:u_key|k3_out~19_combout\);

-- Location: LCCOMB_X25_Y23_N14
\gen_4x:3:u_key|k3_out~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~21_combout\ = \gen_4x:3:u_key|k3_out~20_combout\ $ (\gen_4x:3:u_key|k3_out~18_combout\ $ (!\gen_4x:3:u_key|k3_out~19_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~20_combout\,
	datab => \gen_4x:3:u_key|k3_out~18_combout\,
	datad => \gen_4x:3:u_key|k3_out~19_combout\,
	combout => \gen_4x:3:u_key|k3_out~21_combout\);

-- Location: FF_X25_Y23_N15
\reg_k3[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_key|k3_out~21_combout\,
	asdata => \key_in[2]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(2));

-- Location: LCCOMB_X28_Y28_N24
\gen_4x:1:u_key|k3_out~80\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~80_combout\ = reg_k1(31) $ (reg_k2(28) $ (reg_k0(31) $ (reg_k3(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(31),
	datab => reg_k2(28),
	datac => reg_k0(31),
	datad => reg_k3(2),
	combout => \gen_4x:1:u_key|k3_out~80_combout\);

-- Location: LCCOMB_X28_Y28_N22
\gen_4x:1:u_key|k3_out~81\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~81_combout\ = \gen_4x:1:u_key|k3_out~79_combout\ $ (\gen_4x:0:u_key|rot1[0]~13_combout\ $ (reg_k1(28) $ (!\gen_4x:1:u_key|k3_out~80_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~79_combout\,
	datab => \gen_4x:0:u_key|rot1[0]~13_combout\,
	datac => reg_k1(28),
	datad => \gen_4x:1:u_key|k3_out~80_combout\,
	combout => \gen_4x:1:u_key|k3_out~81_combout\);

-- Location: FF_X28_Y28_N23
\reg_k1[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~81_combout\,
	asdata => \key_in[28]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(28));

-- Location: LCCOMB_X25_Y29_N0
\gen_4x:2:u_key|k3_out~96\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~96_combout\ = reg_k1(23) $ (reg_k1(28) $ (reg_k3(20) $ (reg_k3(31))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(23),
	datab => reg_k1(28),
	datac => reg_k3(20),
	datad => reg_k3(31),
	combout => \gen_4x:2:u_key|k3_out~96_combout\);

-- Location: LCCOMB_X24_Y27_N14
\gen_4x:2:u_key|k3_out~97\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~97_combout\ = reg_k3(21) $ (\gen_4x:2:u_key|k3_out~95_combout\ $ (\gen_4x:2:u_key|k3_out~96_combout\ $ (!\gen_4x:2:u_key|k3_out~135_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(21),
	datab => \gen_4x:2:u_key|k3_out~95_combout\,
	datac => \gen_4x:2:u_key|k3_out~96_combout\,
	datad => \gen_4x:2:u_key|k3_out~135_combout\,
	combout => \gen_4x:2:u_key|k3_out~97_combout\);

-- Location: LCCOMB_X25_Y27_N30
\reg_k2[20]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[20]~feeder_combout\ = \gen_4x:2:u_key|k3_out~97_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~97_combout\,
	combout => \reg_k2[20]~feeder_combout\);

-- Location: IOIBUF_X53_Y17_N8
\key_in[20]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(20),
	o => \key_in[20]~input_o\);

-- Location: FF_X25_Y27_N31
\reg_k2[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[20]~feeder_combout\,
	asdata => \key_in[20]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(20));

-- Location: LCCOMB_X30_Y28_N24
\gen_4x:0:u_key|k3_out~106\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~106_combout\ = reg_k1(23) $ (reg_k3(26) $ (reg_k0(23) $ (!\gen_4x:0:u_key|rot1[23]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(23),
	datab => reg_k3(26),
	datac => reg_k0(23),
	datad => \gen_4x:0:u_key|rot1[23]~4_combout\,
	combout => \gen_4x:0:u_key|k3_out~106_combout\);

-- Location: FF_X30_Y28_N25
\reg_k0[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~106_combout\,
	asdata => \key_in[23]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(23));

-- Location: LCCOMB_X26_Y28_N12
\gen_4x:2:u_key|k3_out~79\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~79_combout\ = reg_k3(27) $ (reg_k2(20) $ (reg_k1(24) $ (reg_k0(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(27),
	datab => reg_k2(20),
	datac => reg_k1(24),
	datad => reg_k0(23),
	combout => \gen_4x:2:u_key|k3_out~79_combout\);

-- Location: LCCOMB_X26_Y28_N2
\gen_4x:2:u_key|k3_out~86\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~86_combout\ = reg_k3(26) $ (reg_k1(20) $ (reg_k2(17) $ (reg_k1(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(26),
	datab => reg_k1(20),
	datac => reg_k2(17),
	datad => reg_k1(23),
	combout => \gen_4x:2:u_key|k3_out~86_combout\);

-- Location: LCCOMB_X26_Y28_N0
\gen_4x:2:u_key|k3_out~87\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~87_combout\ = reg_k1(21) $ (\gen_4x:2:u_key|k3_out~86_combout\ $ (\gen_4x:0:u_key|rot1[24]~15_combout\ $ (reg_k3(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(21),
	datab => \gen_4x:2:u_key|k3_out~86_combout\,
	datac => \gen_4x:0:u_key|rot1[24]~15_combout\,
	datad => reg_k3(18),
	combout => \gen_4x:2:u_key|k3_out~87_combout\);

-- Location: LCCOMB_X25_Y29_N16
\gen_4x:2:u_key|k3_out~88\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~88_combout\ = reg_k3(17) $ (\gen_4x:2:u_key|k3_out~79_combout\ $ (\gen_4x:2:u_key|k3_out~85_combout\ $ (!\gen_4x:2:u_key|k3_out~87_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(17),
	datab => \gen_4x:2:u_key|k3_out~79_combout\,
	datac => \gen_4x:2:u_key|k3_out~85_combout\,
	datad => \gen_4x:2:u_key|k3_out~87_combout\,
	combout => \gen_4x:2:u_key|k3_out~88_combout\);

-- Location: LCCOMB_X25_Y29_N4
\reg_k2[17]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[17]~feeder_combout\ = \gen_4x:2:u_key|k3_out~88_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~88_combout\,
	combout => \reg_k2[17]~feeder_combout\);

-- Location: FF_X25_Y29_N5
\reg_k2[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[17]~feeder_combout\,
	asdata => \key_in[17]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(17));

-- Location: LCCOMB_X25_Y26_N28
\gen_4x:3:u_key|k3_out~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~57_combout\ = reg_k3(29) $ (reg_k2(17) $ (reg_k1(26) $ (reg_k1(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(29),
	datab => reg_k2(17),
	datac => reg_k1(26),
	datad => reg_k1(15),
	combout => \gen_4x:3:u_key|k3_out~57_combout\);

-- Location: LCCOMB_X25_Y26_N26
\gen_4x:3:u_key|k3_out~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~58_combout\ = reg_k2(16) $ (reg_k3(13) $ (reg_k0(14) $ (reg_k0(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(16),
	datab => reg_k3(13),
	datac => reg_k0(14),
	datad => reg_k0(13),
	combout => \gen_4x:3:u_key|k3_out~58_combout\);

-- Location: LCCOMB_X25_Y27_N0
\gen_4x:3:u_key|k3_out~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~6_combout\ = reg_k2(22) $ (reg_k0(25))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k2(22),
	datad => reg_k0(25),
	combout => \gen_4x:3:u_key|k3_out~6_combout\);

-- Location: LCCOMB_X32_Y25_N8
\gen_4x:1:u_key|k3_out~113\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~113_combout\ = reg_k0(22) $ (reg_k2(19) $ (reg_k3(25) $ (reg_k1(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(22),
	datab => reg_k2(19),
	datac => reg_k3(25),
	datad => reg_k1(22),
	combout => \gen_4x:1:u_key|k3_out~113_combout\);

-- Location: LCCOMB_X26_Y28_N14
\gen_4x:1:u_key|k3_out~141\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~141_combout\ = reg_k1(19) $ (reg_k0(23) $ (reg_k2(20) $ (\gen_4x:1:u_key|k3_out~113_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(19),
	datab => reg_k0(23),
	datac => reg_k2(20),
	datad => \gen_4x:1:u_key|k3_out~113_combout\,
	combout => \gen_4x:1:u_key|k3_out~141_combout\);

-- Location: LCCOMB_X26_Y28_N22
\gen_4x:3:u_key|k3_out~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~56_combout\ = reg_k1(21) $ (\gen_4x:3:u_key|k3_out~6_combout\ $ (\gen_4x:1:u_key|k3_out~141_combout\ $ (\gen_4x:1:u_key|k3_out~106_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(21),
	datab => \gen_4x:3:u_key|k3_out~6_combout\,
	datac => \gen_4x:1:u_key|k3_out~141_combout\,
	datad => \gen_4x:1:u_key|k3_out~106_combout\,
	combout => \gen_4x:3:u_key|k3_out~56_combout\);

-- Location: LCCOMB_X25_Y26_N24
\gen_4x:3:u_key|k3_out~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~59_combout\ = reg_k1(13) $ (\gen_4x:3:u_key|k3_out~57_combout\ $ (\gen_4x:3:u_key|k3_out~58_combout\ $ (!\gen_4x:3:u_key|k3_out~56_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(13),
	datab => \gen_4x:3:u_key|k3_out~57_combout\,
	datac => \gen_4x:3:u_key|k3_out~58_combout\,
	datad => \gen_4x:3:u_key|k3_out~56_combout\,
	combout => \gen_4x:3:u_key|k3_out~59_combout\);

-- Location: LCCOMB_X25_Y26_N20
\reg_k3[13]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[13]~feeder_combout\ = \gen_4x:3:u_key|k3_out~59_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~59_combout\,
	combout => \reg_k3[13]~feeder_combout\);

-- Location: FF_X25_Y26_N21
\reg_k3[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[13]~feeder_combout\,
	asdata => \key_in[13]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(13));

-- Location: LCCOMB_X25_Y26_N22
\gen_4x:2:u_key|k3_out~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~71_combout\ = reg_k1(21) $ (reg_k3(13) $ (reg_k3(24) $ (reg_k3(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(21),
	datab => reg_k3(13),
	datac => reg_k3(24),
	datad => reg_k3(14),
	combout => \gen_4x:2:u_key|k3_out~71_combout\);

-- Location: LCCOMB_X32_Y25_N6
\gen_4x:1:u_key|k3_out~100\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~100_combout\ = reg_k2(18) $ (reg_k1(17) $ (reg_k0(21) $ (\gen_4x:0:u_key|rot1[21]~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(18),
	datab => reg_k1(17),
	datac => reg_k0(21),
	datad => \gen_4x:0:u_key|rot1[21]~7_combout\,
	combout => \gen_4x:1:u_key|k3_out~100_combout\);

-- Location: LCCOMB_X32_Y26_N16
\gen_4x:2:u_key|k3_out~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~73_combout\ = \gen_4x:2:u_key|k3_out~63_combout\ $ (\gen_4x:2:u_key|k3_out~72_combout\ $ (\gen_4x:2:u_key|k3_out~71_combout\ $ (!\gen_4x:1:u_key|k3_out~100_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~63_combout\,
	datab => \gen_4x:2:u_key|k3_out~72_combout\,
	datac => \gen_4x:2:u_key|k3_out~71_combout\,
	datad => \gen_4x:1:u_key|k3_out~100_combout\,
	combout => \gen_4x:2:u_key|k3_out~73_combout\);

-- Location: LCCOMB_X32_Y26_N28
\reg_k2[13]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[13]~feeder_combout\ = \gen_4x:2:u_key|k3_out~73_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~73_combout\,
	combout => \reg_k2[13]~feeder_combout\);

-- Location: FF_X32_Y26_N29
\reg_k2[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[13]~feeder_combout\,
	asdata => \key_in[13]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(13));

-- Location: LCCOMB_X26_Y25_N6
\gen_4x:1:u_key|k3_out~91\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~91_combout\ = reg_k0(16) $ (reg_k2(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(16),
	datac => reg_k2(13),
	combout => \gen_4x:1:u_key|k3_out~91_combout\);

-- Location: LCCOMB_X27_Y28_N10
\gen_4x:2:u_key|k3_out~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~61_combout\ = reg_k0(18) $ (reg_k2(15) $ (reg_k3(22) $ (reg_k1(19))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(18),
	datab => reg_k2(15),
	datac => reg_k3(22),
	datad => reg_k1(19),
	combout => \gen_4x:2:u_key|k3_out~61_combout\);

-- Location: LCCOMB_X27_Y28_N30
\gen_4x:2:u_key|k3_out~133\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~133_combout\ = reg_k1(17) $ (reg_k3(20) $ (\gen_4x:1:u_key|k3_out~91_combout\ $ (\gen_4x:2:u_key|k3_out~61_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(17),
	datab => reg_k3(20),
	datac => \gen_4x:1:u_key|k3_out~91_combout\,
	datad => \gen_4x:2:u_key|k3_out~61_combout\,
	combout => \gen_4x:2:u_key|k3_out~133_combout\);

-- Location: LCCOMB_X26_Y23_N28
\gen_4x:2:u_key|k3_out~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~62_combout\ = \gen_4x:2:u_key|k3_out~60_combout\ $ (\gen_4x:0:u_key|rot1[17]~17_combout\ $ (\gen_4x:1:u_key|k3_out~94_combout\ $ (!\gen_4x:2:u_key|k3_out~133_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~60_combout\,
	datab => \gen_4x:0:u_key|rot1[17]~17_combout\,
	datac => \gen_4x:1:u_key|k3_out~94_combout\,
	datad => \gen_4x:2:u_key|k3_out~133_combout\,
	combout => \gen_4x:2:u_key|k3_out~62_combout\);

-- Location: LCCOMB_X26_Y23_N30
\reg_k2[10]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[10]~feeder_combout\ = \gen_4x:2:u_key|k3_out~62_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~62_combout\,
	combout => \reg_k2[10]~feeder_combout\);

-- Location: IOIBUF_X0_Y23_N1
\key_in[10]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(10),
	o => \key_in[10]~input_o\);

-- Location: FF_X26_Y23_N31
\reg_k2[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[10]~feeder_combout\,
	asdata => \key_in[10]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(10));

-- Location: LCCOMB_X25_Y24_N2
\gen_4x:1:u_key|k3_out~86\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~86_combout\ = reg_k0(13) $ (reg_k2(10))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(13),
	datac => reg_k2(10),
	combout => \gen_4x:1:u_key|k3_out~86_combout\);

-- Location: LCCOMB_X25_Y24_N4
\gen_4x:1:u_key|k3_out~97\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~97_combout\ = \gen_4x:1:u_key|k3_out~96_combout\ $ (\gen_4x:1:u_key|k3_out~86_combout\ $ (reg_k1(10) $ (!\gen_4x:0:u_key|rot1[12]~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~96_combout\,
	datab => \gen_4x:1:u_key|k3_out~86_combout\,
	datac => reg_k1(10),
	datad => \gen_4x:0:u_key|rot1[12]~25_combout\,
	combout => \gen_4x:1:u_key|k3_out~97_combout\);

-- Location: FF_X25_Y24_N5
\reg_k1[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~97_combout\,
	asdata => \key_in[10]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(10));

-- Location: LCCOMB_X25_Y23_N26
\gen_4x:2:u_key|k3_out~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~49_combout\ = \gen_4x:1:u_key|k3_out~86_combout\ $ (reg_k1(10) $ (reg_k2(7) $ (\gen_4x:0:u_key|rot1[12]~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~86_combout\,
	datab => reg_k1(10),
	datac => reg_k2(7),
	datad => \gen_4x:0:u_key|rot1[12]~25_combout\,
	combout => \gen_4x:2:u_key|k3_out~49_combout\);

-- Location: LCCOMB_X26_Y23_N6
\gen_4x:2:u_key|k3_out~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~52_combout\ = \gen_4x:2:u_key|k3_out~50_combout\ $ (\gen_4x:2:u_key|k3_out~51_combout\ $ (\gen_4x:2:u_key|k3_out~49_combout\ $ (!\gen_4x:2:u_key|k3_out~48_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~50_combout\,
	datab => \gen_4x:2:u_key|k3_out~51_combout\,
	datac => \gen_4x:2:u_key|k3_out~49_combout\,
	datad => \gen_4x:2:u_key|k3_out~48_combout\,
	combout => \gen_4x:2:u_key|k3_out~52_combout\);

-- Location: LCCOMB_X26_Y23_N0
\reg_k2[7]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[7]~feeder_combout\ = \gen_4x:2:u_key|k3_out~52_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~52_combout\,
	combout => \reg_k2[7]~feeder_combout\);

-- Location: IOIBUF_X45_Y34_N1
\key_in[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(7),
	o => \key_in[7]~input_o\);

-- Location: FF_X26_Y23_N1
\reg_k2[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[7]~feeder_combout\,
	asdata => \key_in[7]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(7));

-- Location: LCCOMB_X27_Y27_N20
\gen_4x:1:u_key|k3_out~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~71_combout\ = reg_k3(14) $ (reg_k0(10) $ (reg_k2(7) $ (reg_k1(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(14),
	datab => reg_k0(10),
	datac => reg_k2(7),
	datad => reg_k1(11),
	combout => \gen_4x:1:u_key|k3_out~71_combout\);

-- Location: LCCOMB_X25_Y23_N16
\gen_4x:3:u_key|k3_out[0]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[0]~3_combout\ = reg_k0(9) $ (reg_k2(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k0(9),
	datad => reg_k2(6),
	combout => \gen_4x:3:u_key|k3_out[0]~3_combout\);

-- Location: LCCOMB_X25_Y24_N26
\gen_4x:1:u_key|k3_out~89\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~89_combout\ = \gen_4x:0:u_key|rot1[8]~28_combout\ $ (\gen_4x:1:u_key|k3_out~71_combout\ $ (reg_k1(6) $ (!\gen_4x:3:u_key|k3_out[0]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[8]~28_combout\,
	datab => \gen_4x:1:u_key|k3_out~71_combout\,
	datac => reg_k1(6),
	datad => \gen_4x:3:u_key|k3_out[0]~3_combout\,
	combout => \gen_4x:1:u_key|k3_out~89_combout\);

-- Location: FF_X25_Y24_N27
\reg_k1[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~89_combout\,
	asdata => \key_in[6]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(6));

-- Location: LCCOMB_X24_Y27_N0
\gen_4x:3:u_key|k3_out~116\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~116_combout\ = \gen_4x:3:u_key|k3_out~115_combout\ $ (reg_k1(6) $ (\gen_4x:1:u_key|k3_out~71_combout\ $ (\gen_4x:3:u_key|k3_out[0]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~115_combout\,
	datab => reg_k1(6),
	datac => \gen_4x:1:u_key|k3_out~71_combout\,
	datad => \gen_4x:3:u_key|k3_out[0]~3_combout\,
	combout => \gen_4x:3:u_key|k3_out~116_combout\);

-- Location: LCCOMB_X23_Y28_N28
\gen_4x:3:u_key|k3_out~117\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~117_combout\ = \gen_4x:3:u_key|k3_out~114_combout\ $ (\gen_4x:2:u_key|k3_out[1]~32_combout\ $ (\gen_4x:3:u_key|k3_out~116_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~114_combout\,
	datab => \gen_4x:2:u_key|k3_out[1]~32_combout\,
	datad => \gen_4x:3:u_key|k3_out~116_combout\,
	combout => \gen_4x:3:u_key|k3_out~117_combout\);

-- Location: IOIBUF_X47_Y34_N22
\key_in[30]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(30),
	o => \key_in[30]~input_o\);

-- Location: FF_X23_Y28_N29
\reg_k3[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_key|k3_out~117_combout\,
	asdata => \key_in[30]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(30));

-- Location: LCCOMB_X23_Y24_N12
\gen_4x:2:u_key|k3_out~123\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~123_combout\ = reg_k3(31) $ (reg_k2(30) $ (reg_k1(2) $ (reg_k3(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(31),
	datab => reg_k2(30),
	datac => reg_k1(2),
	datad => reg_k3(30),
	combout => \gen_4x:2:u_key|k3_out~123_combout\);

-- Location: LCCOMB_X23_Y24_N20
\gen_4x:2:u_key|k3_out~125\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~125_combout\ = \gen_4x:1:u_key|k3_out~77_combout\ $ (\gen_4x:2:u_key|k3_out~124_combout\ $ (\gen_4x:1:u_key|k3_out[1]~139_combout\ $ (\gen_4x:2:u_key|k3_out~123_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~77_combout\,
	datab => \gen_4x:2:u_key|k3_out~124_combout\,
	datac => \gen_4x:1:u_key|k3_out[1]~139_combout\,
	datad => \gen_4x:2:u_key|k3_out~123_combout\,
	combout => \gen_4x:2:u_key|k3_out~125_combout\);

-- Location: LCCOMB_X23_Y24_N28
\reg_k2[30]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[30]~feeder_combout\ = \gen_4x:2:u_key|k3_out~125_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~125_combout\,
	combout => \reg_k2[30]~feeder_combout\);

-- Location: FF_X23_Y24_N29
\reg_k2[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[30]~feeder_combout\,
	asdata => \key_in[30]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(30));

-- Location: LCCOMB_X24_Y24_N22
\gen_4x:1:u_key|k3_out~83\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~83_combout\ = reg_k0(1) $ (reg_k2(30))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(1),
	datac => reg_k2(30),
	combout => \gen_4x:1:u_key|k3_out~83_combout\);

-- Location: LCCOMB_X24_Y28_N6
\gen_4x:3:u_key|k3_out~88\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~88_combout\ = reg_k0(23) $ (\gen_4x:1:u_key|k3_out~83_combout\ $ (reg_k2(26) $ (\gen_4x:1:u_key|k3_out~57_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(23),
	datab => \gen_4x:1:u_key|k3_out~83_combout\,
	datac => reg_k2(26),
	datad => \gen_4x:1:u_key|k3_out~57_combout\,
	combout => \gen_4x:3:u_key|k3_out~88_combout\);

-- Location: LCCOMB_X25_Y29_N8
\gen_4x:3:u_key|k3_out~90\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~90_combout\ = reg_k1(24) $ (reg_k1(22) $ (reg_k1(28) $ (\gen_4x:0:u_key|rot1[30]~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(24),
	datab => reg_k1(22),
	datac => reg_k1(28),
	datad => \gen_4x:0:u_key|rot1[30]~9_combout\,
	combout => \gen_4x:3:u_key|k3_out~90_combout\);

-- Location: LCCOMB_X24_Y27_N12
\gen_4x:3:u_key|k3_out~91\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~91_combout\ = \gen_4x:3:u_key|k3_out~83_combout\ $ (\gen_4x:3:u_key|k3_out~89_combout\ $ (\gen_4x:3:u_key|k3_out~88_combout\ $ (\gen_4x:3:u_key|k3_out~90_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~83_combout\,
	datab => \gen_4x:3:u_key|k3_out~89_combout\,
	datac => \gen_4x:3:u_key|k3_out~88_combout\,
	datad => \gen_4x:3:u_key|k3_out~90_combout\,
	combout => \gen_4x:3:u_key|k3_out~91_combout\);

-- Location: LCCOMB_X24_Y27_N8
\reg_k3[22]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[22]~feeder_combout\ = \gen_4x:3:u_key|k3_out~91_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~91_combout\,
	combout => \reg_k3[22]~feeder_combout\);

-- Location: FF_X24_Y27_N9
\reg_k3[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[22]~feeder_combout\,
	asdata => \key_in[22]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(22));

-- Location: LCCOMB_X24_Y26_N20
\gen_4x:2:u_key|k3_out~98\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~98_combout\ = reg_k1(25) $ (reg_k3(22) $ (reg_k3(31) $ (reg_k1(28))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(25),
	datab => reg_k3(22),
	datac => reg_k3(31),
	datad => reg_k1(28),
	combout => \gen_4x:2:u_key|k3_out~98_combout\);

-- Location: LCCOMB_X24_Y26_N2
\gen_4x:2:u_key|k3_out~99\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~99_combout\ = reg_k2(21) $ (\gen_4x:2:u_key|k3_out~98_combout\ $ (reg_k1(24) $ (\gen_4x:1:u_key|k3_out~54_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(21),
	datab => \gen_4x:2:u_key|k3_out~98_combout\,
	datac => reg_k1(24),
	datad => \gen_4x:1:u_key|k3_out~54_combout\,
	combout => \gen_4x:2:u_key|k3_out~99_combout\);

-- Location: LCCOMB_X24_Y28_N4
\gen_4x:2:u_key|k3_out~100\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~100_combout\ = \gen_4x:0:u_key|rot1[29]~8_combout\ $ (\gen_4x:1:u_key|k3_out~68_combout\ $ (reg_k3(21) $ (!\gen_4x:2:u_key|k3_out~99_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[29]~8_combout\,
	datab => \gen_4x:1:u_key|k3_out~68_combout\,
	datac => reg_k3(21),
	datad => \gen_4x:2:u_key|k3_out~99_combout\,
	combout => \gen_4x:2:u_key|k3_out~100_combout\);

-- Location: LCCOMB_X24_Y28_N0
\reg_k2[21]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[21]~feeder_combout\ = \gen_4x:2:u_key|k3_out~100_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:2:u_key|k3_out~100_combout\,
	combout => \reg_k2[21]~feeder_combout\);

-- Location: FF_X24_Y28_N1
\reg_k2[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[21]~feeder_combout\,
	asdata => \key_in[21]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(21));

-- Location: LCCOMB_X27_Y29_N16
\gen_4x:1:u_key|k3_out~106\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~106_combout\ = reg_k2(21) $ (reg_k0(24))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k2(21),
	datad => reg_k0(24),
	combout => \gen_4x:1:u_key|k3_out~106_combout\);

-- Location: LCCOMB_X26_Y27_N6
\gen_4x:1:u_key|k3_out~116\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~116_combout\ = \gen_4x:3:u_key|k3_out~6_combout\ $ (\gen_4x:0:u_key|rot1[23]~4_combout\ $ (\gen_4x:1:u_key|k3_out~106_combout\ $ (reg_k1(21))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~6_combout\,
	datab => \gen_4x:0:u_key|rot1[23]~4_combout\,
	datac => \gen_4x:1:u_key|k3_out~106_combout\,
	datad => reg_k1(21),
	combout => \gen_4x:1:u_key|k3_out~116_combout\);

-- Location: LCCOMB_X26_Y27_N12
\gen_4x:1:u_key|k3_out~137\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~137_combout\ = reg_k3(29) $ (reg_k1(26) $ (!\gen_4x:1:u_key|k3_out~116_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(29),
	datab => reg_k1(26),
	datad => \gen_4x:1:u_key|k3_out~116_combout\,
	combout => \gen_4x:1:u_key|k3_out~137_combout\);

-- Location: FF_X26_Y27_N13
\reg_k1[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~137_combout\,
	asdata => \key_in[21]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(21));

-- Location: LCCOMB_X28_Y23_N26
\gen_4x:2:u_key|k3_out~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~67_combout\ = reg_k3(24) $ (reg_k0(20) $ (reg_k1(21) $ (reg_k2(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(24),
	datab => reg_k0(20),
	datac => reg_k1(21),
	datad => reg_k2(17),
	combout => \gen_4x:2:u_key|k3_out~67_combout\);

-- Location: LCCOMB_X27_Y28_N20
\gen_4x:2:u_key|k3_out~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~68_combout\ = reg_k3(21) $ (reg_k2(12) $ (reg_k1(15) $ (reg_k1(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(21),
	datab => reg_k2(12),
	datac => reg_k1(15),
	datad => reg_k1(18),
	combout => \gen_4x:2:u_key|k3_out~68_combout\);

-- Location: LCCOMB_X26_Y25_N24
\gen_4x:0:u_key|rot1[19]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[19]~21_combout\ = reg_k3(23) $ (reg_k1(20))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(23),
	datad => reg_k1(20),
	combout => \gen_4x:0:u_key|rot1[19]~21_combout\);

-- Location: LCCOMB_X27_Y28_N26
\gen_4x:2:u_key|k3_out~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~69_combout\ = reg_k3(13) $ (\gen_4x:2:u_key|k3_out~68_combout\ $ (\gen_4x:0:u_key|rot1[19]~21_combout\ $ (reg_k3(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(13),
	datab => \gen_4x:2:u_key|k3_out~68_combout\,
	datac => \gen_4x:0:u_key|rot1[19]~21_combout\,
	datad => reg_k3(12),
	combout => \gen_4x:2:u_key|k3_out~69_combout\);

-- Location: LCCOMB_X27_Y28_N8
\gen_4x:2:u_key|k3_out~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~70_combout\ = \gen_4x:2:u_key|k3_out~61_combout\ $ (\gen_4x:2:u_key|k3_out~67_combout\ $ (\gen_4x:2:u_key|k3_out~69_combout\ $ (!reg_k1(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~61_combout\,
	datab => \gen_4x:2:u_key|k3_out~67_combout\,
	datac => \gen_4x:2:u_key|k3_out~69_combout\,
	datad => reg_k1(16),
	combout => \gen_4x:2:u_key|k3_out~70_combout\);

-- Location: LCCOMB_X28_Y28_N26
\reg_k2[12]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[12]~feeder_combout\ = \gen_4x:2:u_key|k3_out~70_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~70_combout\,
	combout => \reg_k2[12]~feeder_combout\);

-- Location: FF_X28_Y28_N27
\reg_k2[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[12]~feeder_combout\,
	asdata => \key_in[12]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(12));

-- Location: LCCOMB_X27_Y25_N28
\gen_4x:1:u_key|k3_out~98\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~98_combout\ = reg_k0(15) $ (reg_k2(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(15),
	datad => reg_k2(12),
	combout => \gen_4x:1:u_key|k3_out~98_combout\);

-- Location: LCCOMB_X26_Y27_N2
\gen_4x:1:u_key|k3_out~132\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~132_combout\ = reg_k3(19) $ (reg_k1(16) $ (reg_k1(11) $ (\gen_4x:1:u_key|k3_out~98_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(19),
	datab => reg_k1(16),
	datac => reg_k1(11),
	datad => \gen_4x:1:u_key|k3_out~98_combout\,
	combout => \gen_4x:1:u_key|k3_out~132_combout\);

-- Location: LCCOMB_X26_Y27_N24
\gen_4x:1:u_key|k3_out~133\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~133_combout\ = \gen_4x:3:u_key|k3_out~2_combout\ $ (reg_k3(17) $ (reg_k1(14) $ (!\gen_4x:1:u_key|k3_out~132_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~2_combout\,
	datab => reg_k3(17),
	datac => reg_k1(14),
	datad => \gen_4x:1:u_key|k3_out~132_combout\,
	combout => \gen_4x:1:u_key|k3_out~133_combout\);

-- Location: LCCOMB_X26_Y27_N30
\reg_k1[11]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k1[11]~feeder_combout\ = \gen_4x:1:u_key|k3_out~133_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:1:u_key|k3_out~133_combout\,
	combout => \reg_k1[11]~feeder_combout\);

-- Location: IOIBUF_X20_Y34_N22
\key_in[11]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(11),
	o => \key_in[11]~input_o\);

-- Location: FF_X26_Y27_N31
\reg_k1[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k1[11]~feeder_combout\,
	asdata => \key_in[11]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(11));

-- Location: LCCOMB_X27_Y27_N4
\gen_4x:0:u_key|k3_out~104\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~104_combout\ = \gen_4x:0:u_key|rot1[9]~20_combout\ $ (reg_k1(11) $ (reg_k0(10) $ (!reg_k3(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[9]~20_combout\,
	datab => reg_k1(11),
	datac => reg_k0(10),
	datad => reg_k3(14),
	combout => \gen_4x:0:u_key|k3_out~104_combout\);

-- Location: FF_X27_Y27_N5
\reg_k0[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~104_combout\,
	asdata => \key_in[10]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(10));

-- Location: LCCOMB_X27_Y28_N24
\gen_4x:0:u_key|rot1[16]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[16]~6_combout\ = reg_k1(17) $ (reg_k3(20))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k1(17),
	datad => reg_k3(20),
	combout => \gen_4x:0:u_key|rot1[16]~6_combout\);

-- Location: LCCOMB_X26_Y23_N4
\gen_4x:2:u_key|k3_out~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~55_combout\ = \gen_4x:0:u_key|rot1[15]~5_combout\ $ (reg_k3(8) $ (\gen_4x:1:u_key|k3_out~91_combout\ $ (\gen_4x:0:u_key|rot1[16]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[15]~5_combout\,
	datab => reg_k3(8),
	datac => \gen_4x:1:u_key|k3_out~91_combout\,
	datad => \gen_4x:0:u_key|rot1[16]~6_combout\,
	combout => \gen_4x:2:u_key|k3_out~55_combout\);

-- Location: LCCOMB_X27_Y27_N6
\gen_4x:2:u_key|k3_out~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~54_combout\ = \gen_4x:0:u_key|rot1[13]~26_combout\ $ (reg_k1(11) $ (\gen_4x:3:u_key|k3_out~2_combout\ $ (reg_k2(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[13]~26_combout\,
	datab => reg_k1(11),
	datac => \gen_4x:3:u_key|k3_out~2_combout\,
	datad => reg_k2(8),
	combout => \gen_4x:2:u_key|k3_out~54_combout\);

-- Location: LCCOMB_X26_Y23_N2
\gen_4x:2:u_key|k3_out~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~56_combout\ = \gen_4x:2:u_key|k3_out~53_combout\ $ (\gen_4x:0:u_key|rot1[14]~27_combout\ $ (\gen_4x:2:u_key|k3_out~55_combout\ $ (!\gen_4x:2:u_key|k3_out~54_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~53_combout\,
	datab => \gen_4x:0:u_key|rot1[14]~27_combout\,
	datac => \gen_4x:2:u_key|k3_out~55_combout\,
	datad => \gen_4x:2:u_key|k3_out~54_combout\,
	combout => \gen_4x:2:u_key|k3_out~56_combout\);

-- Location: LCCOMB_X26_Y23_N10
\reg_k2[8]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[8]~feeder_combout\ = \gen_4x:2:u_key|k3_out~56_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~56_combout\,
	combout => \reg_k2[8]~feeder_combout\);

-- Location: FF_X26_Y23_N11
\reg_k2[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[8]~feeder_combout\,
	asdata => \key_in[8]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(8));

-- Location: LCCOMB_X27_Y27_N8
\gen_4x:3:u_key|k3_out[0]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[0]~4_combout\ = reg_k0(11) $ (reg_k0(10) $ (reg_k2(7) $ (reg_k2(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(11),
	datab => reg_k0(10),
	datac => reg_k2(7),
	datad => reg_k2(8),
	combout => \gen_4x:3:u_key|k3_out[0]~4_combout\);

-- Location: LCCOMB_X32_Y26_N14
\gen_4x:1:u_key|k3_out~90\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~90_combout\ = \gen_4x:0:u_key|rot1[9]~20_combout\ $ (\gen_4x:3:u_key|k3_out[0]~4_combout\ $ (reg_k1(7) $ (!\gen_4x:0:u_key|rot1[11]~22_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[9]~20_combout\,
	datab => \gen_4x:3:u_key|k3_out[0]~4_combout\,
	datac => reg_k1(7),
	datad => \gen_4x:0:u_key|rot1[11]~22_combout\,
	combout => \gen_4x:1:u_key|k3_out~90_combout\);

-- Location: FF_X32_Y26_N15
\reg_k1[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~90_combout\,
	asdata => \key_in[7]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(7));

-- Location: LCCOMB_X27_Y27_N2
\gen_4x:3:u_key|k3_out~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~43_combout\ = \gen_4x:3:u_key|k3_out~42_combout\ $ (reg_k1(11) $ (reg_k2(13) $ (\gen_4x:2:u_key|k3_out~68_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~42_combout\,
	datab => reg_k1(11),
	datac => reg_k2(13),
	datad => \gen_4x:2:u_key|k3_out~68_combout\,
	combout => \gen_4x:3:u_key|k3_out~43_combout\);

-- Location: LCCOMB_X27_Y28_N12
\gen_4x:3:u_key|k3_out~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~44_combout\ = \gen_4x:1:u_key|k3_out~100_combout\ $ (\gen_4x:1:u_key|k3_out~104_combout\ $ (\gen_4x:3:u_key|k3_out~5_combout\ $ (!\gen_4x:3:u_key|k3_out~43_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~100_combout\,
	datab => \gen_4x:1:u_key|k3_out~104_combout\,
	datac => \gen_4x:3:u_key|k3_out~5_combout\,
	datad => \gen_4x:3:u_key|k3_out~43_combout\,
	combout => \gen_4x:3:u_key|k3_out~44_combout\);

-- Location: LCCOMB_X26_Y23_N16
\reg_k3[9]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[9]~feeder_combout\ = \gen_4x:3:u_key|k3_out~44_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~44_combout\,
	combout => \reg_k3[9]~feeder_combout\);

-- Location: FF_X26_Y23_N17
\reg_k3[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[9]~feeder_combout\,
	asdata => \key_in[9]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(9));

-- Location: LCCOMB_X25_Y24_N12
\gen_4x:0:u_key|rot1[5]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[5]~1_combout\ = reg_k1(6) $ (reg_k3(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(6),
	datac => reg_k3(9),
	combout => \gen_4x:0:u_key|rot1[5]~1_combout\);

-- Location: LCCOMB_X25_Y24_N16
\gen_4x:0:u_key|k3_out~122\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~122_combout\ = reg_k3(10) $ (reg_k1(7) $ (reg_k0(6) $ (!\gen_4x:0:u_key|rot1[5]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(10),
	datab => reg_k1(7),
	datac => reg_k0(6),
	datad => \gen_4x:0:u_key|rot1[5]~1_combout\,
	combout => \gen_4x:0:u_key|k3_out~122_combout\);

-- Location: FF_X25_Y24_N17
\reg_k0[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~122_combout\,
	asdata => \key_in[6]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(6));

-- Location: LCCOMB_X23_Y24_N26
\gen_4x:1:u_key|k3_out~77\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~77_combout\ = reg_k1(6) $ (reg_k0(6) $ (reg_k3(9) $ (reg_k2(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(6),
	datab => reg_k0(6),
	datac => reg_k3(9),
	datad => reg_k2(3),
	combout => \gen_4x:1:u_key|k3_out~77_combout\);

-- Location: LCCOMB_X24_Y24_N2
\gen_4x:1:u_key|k3_out~78\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~78_combout\ = \gen_4x:0:u_key|rot1[7]~23_combout\ $ (\gen_4x:1:u_key|k3_out~77_combout\ $ (reg_k1(3) $ (!\gen_4x:1:u_key|k3_out~65_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[7]~23_combout\,
	datab => \gen_4x:1:u_key|k3_out~77_combout\,
	datac => reg_k1(3),
	datad => \gen_4x:1:u_key|k3_out~65_combout\,
	combout => \gen_4x:1:u_key|k3_out~78_combout\);

-- Location: IOIBUF_X23_Y34_N15
\key_in[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(3),
	o => \key_in[3]~input_o\);

-- Location: FF_X24_Y24_N3
\reg_k1[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~78_combout\,
	asdata => \key_in[3]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(3));

-- Location: LCCOMB_X25_Y23_N18
\gen_4x:1:u_key|k3_out~121\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~121_combout\ = reg_k1(7) $ (reg_k1(10) $ (reg_k3(13) $ (\gen_4x:3:u_key|k3_out[0]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(7),
	datab => reg_k1(10),
	datac => reg_k3(13),
	datad => \gen_4x:3:u_key|k3_out[0]~4_combout\,
	combout => \gen_4x:1:u_key|k3_out~121_combout\);

-- Location: LCCOMB_X24_Y23_N18
\gen_4x:3:u_key|k3_out[1]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[1]~15_combout\ = \gen_4x:0:u_key|rot1[13]~26_combout\ $ (\gen_4x:3:u_key|k3_out[1]~14_combout\ $ (\gen_4x:1:u_key|k3_out~86_combout\ $ (\gen_4x:1:u_key|k3_out~121_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[13]~26_combout\,
	datab => \gen_4x:3:u_key|k3_out[1]~14_combout\,
	datac => \gen_4x:1:u_key|k3_out~86_combout\,
	datad => \gen_4x:1:u_key|k3_out~121_combout\,
	combout => \gen_4x:3:u_key|k3_out[1]~15_combout\);

-- Location: LCCOMB_X23_Y28_N16
\gen_4x:3:u_key|k3_out[1]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out[1]~17_combout\ = \gen_4x:3:u_key|k3_out[1]~16_combout\ $ (reg_k1(3) $ (reg_k1(9) $ (!\gen_4x:3:u_key|k3_out[1]~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out[1]~16_combout\,
	datab => reg_k1(3),
	datac => reg_k1(9),
	datad => \gen_4x:3:u_key|k3_out[1]~15_combout\,
	combout => \gen_4x:3:u_key|k3_out[1]~17_combout\);

-- Location: LCCOMB_X23_Y28_N8
\reg_k3[1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[1]~feeder_combout\ = \gen_4x:3:u_key|k3_out[1]~17_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out[1]~17_combout\,
	combout => \reg_k3[1]~feeder_combout\);

-- Location: IOIBUF_X5_Y34_N15
\key_in[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(1),
	o => \key_in[1]~input_o\);

-- Location: FF_X23_Y28_N9
\reg_k3[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[1]~feeder_combout\,
	asdata => \key_in[1]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(1));

-- Location: LCCOMB_X24_Y27_N4
\gen_4x:0:u_key|rot1[29]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[29]~8_combout\ = reg_k3(1) $ (reg_k1(30))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(1),
	datad => reg_k1(30),
	combout => \gen_4x:0:u_key|rot1[29]~8_combout\);

-- Location: LCCOMB_X30_Y26_N26
\gen_4x:0:u_key|rot1[27]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[27]~2_combout\ = reg_k1(28) $ (reg_k3(31))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(28),
	datad => reg_k3(31),
	combout => \gen_4x:0:u_key|rot1[27]~2_combout\);

-- Location: LCCOMB_X23_Y25_N0
\gen_4x:1:u_key|k3_out~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~63_combout\ = \gen_4x:1:u_key|k3_out~62_combout\ $ (\gen_4x:0:u_key|rot1[29]~8_combout\ $ (reg_k1(25) $ (!\gen_4x:0:u_key|rot1[27]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~62_combout\,
	datab => \gen_4x:0:u_key|rot1[29]~8_combout\,
	datac => reg_k1(25),
	datad => \gen_4x:0:u_key|rot1[27]~2_combout\,
	combout => \gen_4x:1:u_key|k3_out~63_combout\);

-- Location: FF_X23_Y25_N1
\reg_k1[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~63_combout\,
	asdata => \key_in[25]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(25));

-- Location: LCCOMB_X26_Y27_N4
\gen_4x:3:u_key|k3_out~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~71_combout\ = reg_k0(17) $ (reg_k1(25) $ (reg_k1(23) $ (reg_k3(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(17),
	datab => reg_k1(25),
	datac => reg_k1(23),
	datad => reg_k3(17),
	combout => \gen_4x:3:u_key|k3_out~71_combout\);

-- Location: LCCOMB_X26_Y27_N22
\gen_4x:3:u_key|k3_out~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~72_combout\ = reg_k1(17) $ (reg_k0(18) $ (reg_k1(19) $ (reg_k2(20))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(17),
	datab => reg_k0(18),
	datac => reg_k1(19),
	datad => reg_k2(20),
	combout => \gen_4x:3:u_key|k3_out~72_combout\);

-- Location: LCCOMB_X24_Y27_N22
\gen_4x:3:u_key|k3_out~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~70_combout\ = \gen_4x:0:u_key|rot1[29]~8_combout\ $ (\gen_4x:1:u_key|k3_out~62_combout\ $ (\gen_4x:1:u_key|k3_out~119_combout\ $ (\gen_4x:0:u_key|rot1[25]~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[29]~8_combout\,
	datab => \gen_4x:1:u_key|k3_out~62_combout\,
	datac => \gen_4x:1:u_key|k3_out~119_combout\,
	datad => \gen_4x:0:u_key|rot1[25]~18_combout\,
	combout => \gen_4x:3:u_key|k3_out~70_combout\);

-- Location: LCCOMB_X26_Y27_N28
\gen_4x:3:u_key|k3_out~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~73_combout\ = reg_k2(21) $ (\gen_4x:3:u_key|k3_out~71_combout\ $ (\gen_4x:3:u_key|k3_out~72_combout\ $ (!\gen_4x:3:u_key|k3_out~70_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(21),
	datab => \gen_4x:3:u_key|k3_out~71_combout\,
	datac => \gen_4x:3:u_key|k3_out~72_combout\,
	datad => \gen_4x:3:u_key|k3_out~70_combout\,
	combout => \gen_4x:3:u_key|k3_out~73_combout\);

-- Location: LCCOMB_X26_Y27_N18
\reg_k3[17]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[17]~feeder_combout\ = \gen_4x:3:u_key|k3_out~73_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~73_combout\,
	combout => \reg_k3[17]~feeder_combout\);

-- Location: FF_X26_Y27_N19
\reg_k3[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[17]~feeder_combout\,
	asdata => \key_in[17]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(17));

-- Location: LCCOMB_X28_Y29_N30
\gen_4x:0:u_key|k3_out~128\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~128_combout\ = \gen_4x:0:u_key|rot1[14]~27_combout\ $ (reg_k3(17) $ (reg_k0(14) $ (!reg_k1(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[14]~27_combout\,
	datab => reg_k3(17),
	datac => reg_k0(14),
	datad => reg_k1(14),
	combout => \gen_4x:0:u_key|k3_out~128_combout\);

-- Location: FF_X28_Y29_N31
\reg_k0[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~128_combout\,
	asdata => \key_in[14]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(14));

-- Location: LCCOMB_X27_Y23_N20
\gen_4x:3:u_key|k3_out~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~22_combout\ = reg_k2(11) $ (reg_k0(4) $ (reg_k0(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(11),
	datab => reg_k0(4),
	datad => reg_k0(14),
	combout => \gen_4x:3:u_key|k3_out~22_combout\);

-- Location: LCCOMB_X28_Y27_N6
\gen_4x:3:u_key|k3_out~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~28_combout\ = \gen_4x:3:u_key|k3_out~27_combout\ $ (reg_k1(12) $ (reg_k2(8) $ (\gen_4x:3:u_key|k3_out~26_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~27_combout\,
	datab => reg_k1(12),
	datac => reg_k2(8),
	datad => \gen_4x:3:u_key|k3_out~26_combout\,
	combout => \gen_4x:3:u_key|k3_out~28_combout\);

-- Location: LCCOMB_X27_Y23_N18
\gen_4x:3:u_key|k3_out~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~29_combout\ = \gen_4x:2:u_key|k3_out~49_combout\ $ (\gen_4x:3:u_key|k3_out~22_combout\ $ (reg_k3(4) $ (!\gen_4x:3:u_key|k3_out~28_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~49_combout\,
	datab => \gen_4x:3:u_key|k3_out~22_combout\,
	datac => reg_k3(4),
	datad => \gen_4x:3:u_key|k3_out~28_combout\,
	combout => \gen_4x:3:u_key|k3_out~29_combout\);

-- Location: IOIBUF_X53_Y17_N1
\key_in[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(4),
	o => \key_in[4]~input_o\);

-- Location: FF_X27_Y23_N19
\reg_k3[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_key|k3_out~29_combout\,
	asdata => \key_in[4]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(4));

-- Location: LCCOMB_X27_Y23_N26
\gen_4x:2:u_key|k3_out~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~40_combout\ = reg_k2(4) $ (reg_k1(8) $ (reg_k3(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(4),
	datac => reg_k1(8),
	datad => reg_k3(4),
	combout => \gen_4x:2:u_key|k3_out~40_combout\);

-- Location: LCCOMB_X27_Y23_N4
\gen_4x:2:u_key|k3_out~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~41_combout\ = \gen_4x:0:u_key|rot1[12]~25_combout\ $ (reg_k3(5) $ (\gen_4x:1:u_key|k3_out~82_combout\ $ (reg_k1(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[12]~25_combout\,
	datab => reg_k3(5),
	datac => \gen_4x:1:u_key|k3_out~82_combout\,
	datad => reg_k1(7),
	combout => \gen_4x:2:u_key|k3_out~41_combout\);

-- Location: LCCOMB_X27_Y23_N10
\gen_4x:2:u_key|k3_out~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~42_combout\ = \gen_4x:0:u_key|rot1[9]~20_combout\ $ (\gen_4x:2:u_key|k3_out~40_combout\ $ (\gen_4x:2:u_key|k3_out~41_combout\ $ (!\gen_4x:1:u_key|k3_out~71_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[9]~20_combout\,
	datab => \gen_4x:2:u_key|k3_out~40_combout\,
	datac => \gen_4x:2:u_key|k3_out~41_combout\,
	datad => \gen_4x:1:u_key|k3_out~71_combout\,
	combout => \gen_4x:2:u_key|k3_out~42_combout\);

-- Location: LCCOMB_X27_Y23_N30
\reg_k2[4]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[4]~feeder_combout\ = \gen_4x:2:u_key|k3_out~42_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~42_combout\,
	combout => \reg_k2[4]~feeder_combout\);

-- Location: FF_X27_Y23_N31
\reg_k2[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[4]~feeder_combout\,
	asdata => \key_in[4]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(4));

-- Location: LCCOMB_X27_Y27_N28
\gen_4x:1:u_key|k3_out~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~65_combout\ = reg_k0(7) $ (reg_k2(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k0(7),
	datad => reg_k2(4),
	combout => \gen_4x:1:u_key|k3_out~65_combout\);

-- Location: LCCOMB_X23_Y24_N4
\gen_4x:1:u_key|k3_out~125\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~125_combout\ = reg_k1(3) $ (reg_k3(11) $ (reg_k1(8) $ (\gen_4x:1:u_key|k3_out~65_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(3),
	datab => reg_k3(11),
	datac => reg_k1(8),
	datad => \gen_4x:1:u_key|k3_out~65_combout\,
	combout => \gen_4x:1:u_key|k3_out~125_combout\);

-- Location: LCCOMB_X24_Y28_N12
\gen_4x:0:u_key|k3_out~100\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~100_combout\ = reg_k1(29) $ (\gen_4x:0:u_key|rot1[27]~2_combout\ $ (reg_k0(28) $ (!reg_k3(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(29),
	datab => \gen_4x:0:u_key|rot1[27]~2_combout\,
	datac => reg_k0(28),
	datad => reg_k3(0),
	combout => \gen_4x:0:u_key|k3_out~100_combout\);

-- Location: FF_X24_Y28_N13
\reg_k0[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~100_combout\,
	asdata => \key_in[28]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(28));

-- Location: LCCOMB_X23_Y24_N24
\gen_4x:2:u_key|k3_out~127\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~127_combout\ = reg_k1(8) $ (reg_k1(5) $ (reg_k3(11) $ (reg_k3(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(8),
	datab => reg_k1(5),
	datac => reg_k3(11),
	datad => reg_k3(8),
	combout => \gen_4x:2:u_key|k3_out~127_combout\);

-- Location: LCCOMB_X30_Y27_N22
\gen_4x:2:u_key|k3_out~128\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~128_combout\ = reg_k1(2) $ (reg_k3(31) $ (reg_k1(3) $ (reg_k3(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(2),
	datab => reg_k3(31),
	datac => reg_k1(3),
	datad => reg_k3(0),
	combout => \gen_4x:2:u_key|k3_out~128_combout\);

-- Location: LCCOMB_X23_Y24_N2
\gen_4x:2:u_key|k3_out~129\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~129_combout\ = \gen_4x:2:u_key|k3_out~126_combout\ $ (\gen_4x:2:u_key|k3_out~127_combout\ $ (reg_k2(31) $ (!\gen_4x:2:u_key|k3_out~128_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~126_combout\,
	datab => \gen_4x:2:u_key|k3_out~127_combout\,
	datac => reg_k2(31),
	datad => \gen_4x:2:u_key|k3_out~128_combout\,
	combout => \gen_4x:2:u_key|k3_out~129_combout\);

-- Location: FF_X23_Y24_N3
\reg_k2[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:2:u_key|k3_out~129_combout\,
	asdata => \key_in[31]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(31));

-- Location: LCCOMB_X26_Y28_N18
\gen_4x:3:u_key|k3_out~105\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~105_combout\ = reg_k3(27) $ (reg_k1(27) $ (reg_k0(28) $ (reg_k2(31))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(27),
	datab => reg_k1(27),
	datac => reg_k0(28),
	datad => reg_k2(31),
	combout => \gen_4x:3:u_key|k3_out~105_combout\);

-- Location: LCCOMB_X26_Y28_N28
\gen_4x:3:u_key|k3_out~106\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~106_combout\ = reg_k1(29) $ (\gen_4x:3:u_key|k3_out~105_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(29),
	datad => \gen_4x:3:u_key|k3_out~105_combout\,
	combout => \gen_4x:3:u_key|k3_out~106_combout\);

-- Location: LCCOMB_X23_Y24_N6
\gen_4x:3:u_key|k3_out~107\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~107_combout\ = \gen_4x:3:u_key|k3_out~101_combout\ $ (\gen_4x:1:u_key|k3_out~125_combout\ $ (\gen_4x:1:u_key|k3_out[1]~139_combout\ $ (\gen_4x:3:u_key|k3_out~106_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~101_combout\,
	datab => \gen_4x:1:u_key|k3_out~125_combout\,
	datac => \gen_4x:1:u_key|k3_out[1]~139_combout\,
	datad => \gen_4x:3:u_key|k3_out~106_combout\,
	combout => \gen_4x:3:u_key|k3_out~107_combout\);

-- Location: LCCOMB_X26_Y27_N10
\reg_k3[27]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[27]~feeder_combout\ = \gen_4x:3:u_key|k3_out~107_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~107_combout\,
	combout => \reg_k3[27]~feeder_combout\);

-- Location: FF_X26_Y27_N11
\reg_k3[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[27]~feeder_combout\,
	asdata => \key_in[27]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(27));

-- Location: LCCOMB_X26_Y28_N20
\gen_4x:0:u_key|rot1[23]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[23]~4_combout\ = reg_k1(24) $ (reg_k3(27))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(24),
	datad => reg_k3(27),
	combout => \gen_4x:0:u_key|rot1[23]~4_combout\);

-- Location: LCCOMB_X26_Y28_N30
\gen_4x:1:u_key|k3_out~114\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~114_combout\ = \gen_4x:2:u_key|k3_out~94_combout\ $ (\gen_4x:0:u_key|rot1[23]~4_combout\ $ (reg_k1(19) $ (!\gen_4x:1:u_key|k3_out~113_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~94_combout\,
	datab => \gen_4x:0:u_key|rot1[23]~4_combout\,
	datac => reg_k1(19),
	datad => \gen_4x:1:u_key|k3_out~113_combout\,
	combout => \gen_4x:1:u_key|k3_out~114_combout\);

-- Location: FF_X26_Y28_N31
\reg_k1[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~114_combout\,
	asdata => \key_in[19]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(19));

-- Location: LCCOMB_X25_Y27_N6
\gen_4x:3:u_key|k3_out~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~51_combout\ = reg_k1(13) $ (reg_k1(19) $ (reg_k2(15) $ (reg_k1(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(13),
	datab => reg_k1(19),
	datac => reg_k2(15),
	datad => reg_k1(11),
	combout => \gen_4x:3:u_key|k3_out~51_combout\);

-- Location: LCCOMB_X26_Y25_N10
\gen_4x:3:u_key|k3_out~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~49_combout\ = reg_k0(12) $ (\gen_4x:2:u_key|k3_out~76_combout\ $ (\gen_4x:1:u_key|k3_out~111_combout\ $ (\gen_4x:2:u_key|k3_out~79_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(12),
	datab => \gen_4x:2:u_key|k3_out~76_combout\,
	datac => \gen_4x:1:u_key|k3_out~111_combout\,
	datad => \gen_4x:2:u_key|k3_out~79_combout\,
	combout => \gen_4x:3:u_key|k3_out~49_combout\);

-- Location: LCCOMB_X26_Y23_N24
\gen_4x:3:u_key|k3_out~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~52_combout\ = \gen_4x:3:u_key|k3_out~50_combout\ $ (\gen_4x:3:u_key|k3_out~51_combout\ $ (!\gen_4x:3:u_key|k3_out~49_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~50_combout\,
	datab => \gen_4x:3:u_key|k3_out~51_combout\,
	datad => \gen_4x:3:u_key|k3_out~49_combout\,
	combout => \gen_4x:3:u_key|k3_out~52_combout\);

-- Location: FF_X26_Y23_N25
\reg_k3[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_key|k3_out~52_combout\,
	asdata => \key_in[11]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(11));

-- Location: LCCOMB_X28_Y23_N28
\gen_4x:0:u_key|rot1[7]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[7]~23_combout\ = reg_k3(11) $ (reg_k1(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k3(11),
	datad => reg_k1(8),
	combout => \gen_4x:0:u_key|rot1[7]~23_combout\);

-- Location: LCCOMB_X28_Y25_N10
\gen_4x:0:u_key|k3_out~123\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~123_combout\ = reg_k3(10) $ (\gen_4x:0:u_key|rot1[7]~23_combout\ $ (reg_k0(7) $ (!reg_k1(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(10),
	datab => \gen_4x:0:u_key|rot1[7]~23_combout\,
	datac => reg_k0(7),
	datad => reg_k1(7),
	combout => \gen_4x:0:u_key|k3_out~123_combout\);

-- Location: FF_X28_Y25_N11
\reg_k0[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~123_combout\,
	asdata => \key_in[7]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(7));

-- Location: LCCOMB_X25_Y26_N4
\gen_4x:3:u_key|k3_out~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~37_combout\ = reg_k0(8) $ (reg_k0(7) $ (reg_k2(10) $ (reg_k1(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(8),
	datab => reg_k0(7),
	datac => reg_k2(10),
	datad => reg_k1(7),
	combout => \gen_4x:3:u_key|k3_out~37_combout\);

-- Location: LCCOMB_X26_Y25_N2
\gen_4x:1:u_key|k3_out~122\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~122_combout\ = reg_k1(20) $ (reg_k3(23) $ (reg_k1(15) $ (\gen_4x:1:u_key|k3_out~104_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(20),
	datab => reg_k3(23),
	datac => reg_k1(15),
	datad => \gen_4x:1:u_key|k3_out~104_combout\,
	combout => \gen_4x:1:u_key|k3_out~122_combout\);

-- Location: LCCOMB_X25_Y26_N6
\gen_4x:3:u_key|k3_out~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~36_combout\ = \gen_4x:1:u_key|k3_out~101_combout\ $ (\gen_4x:1:u_key|k3_out~94_combout\ $ (reg_k3(7) $ (\gen_4x:1:u_key|k3_out~122_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~101_combout\,
	datab => \gen_4x:1:u_key|k3_out~94_combout\,
	datac => reg_k3(7),
	datad => \gen_4x:1:u_key|k3_out~122_combout\,
	combout => \gen_4x:3:u_key|k3_out~36_combout\);

-- Location: LCCOMB_X25_Y26_N10
\gen_4x:3:u_key|k3_out~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~38_combout\ = reg_k2(11) $ (reg_k1(9) $ (\gen_4x:3:u_key|k3_out~37_combout\ $ (!\gen_4x:3:u_key|k3_out~36_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(11),
	datab => reg_k1(9),
	datac => \gen_4x:3:u_key|k3_out~37_combout\,
	datad => \gen_4x:3:u_key|k3_out~36_combout\,
	combout => \gen_4x:3:u_key|k3_out~38_combout\);

-- Location: LCCOMB_X25_Y26_N14
\reg_k3[7]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[7]~feeder_combout\ = \gen_4x:3:u_key|k3_out~38_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~38_combout\,
	combout => \reg_k3[7]~feeder_combout\);

-- Location: FF_X25_Y26_N15
\reg_k3[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[7]~feeder_combout\,
	asdata => \key_in[7]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(7));

-- Location: LCCOMB_X31_Y28_N10
\gen_4x:0:u_key|k3_out~117\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~117_combout\ = reg_k1(4) $ (reg_k3(7) $ (reg_k0(3) $ (!\gen_4x:0:u_key|rot1[2]~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(4),
	datab => reg_k3(7),
	datac => reg_k0(3),
	datad => \gen_4x:0:u_key|rot1[2]~12_combout\,
	combout => \gen_4x:0:u_key|k3_out~117_combout\);

-- Location: FF_X31_Y28_N11
\reg_k0[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~117_combout\,
	asdata => \key_in[3]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(3));

-- Location: LCCOMB_X23_Y26_N4
\gen_4x:1:u_key|k3_out[0]~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out[0]~56_combout\ = reg_k0(3) $ (reg_k2(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k0(3),
	datad => reg_k2(0),
	combout => \gen_4x:1:u_key|k3_out[0]~56_combout\);

-- Location: LCCOMB_X23_Y26_N26
\gen_4x:1:u_key|k3_out[0]~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out[0]~60_combout\ = \Mux1~0_combout\ $ (reg_k1(0) $ (\gen_4x:1:u_key|k3_out[0]~56_combout\ $ (\gen_4x:0:u_key|rot1[4]~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux1~0_combout\,
	datab => reg_k1(0),
	datac => \gen_4x:1:u_key|k3_out[0]~56_combout\,
	datad => \gen_4x:0:u_key|rot1[4]~16_combout\,
	combout => \gen_4x:1:u_key|k3_out[0]~60_combout\);

-- Location: LCCOMB_X25_Y23_N0
\gen_4x:1:u_key|k3_out~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~64_combout\ = reg_k3(13) $ (reg_k2(6) $ (reg_k0(9) $ (reg_k1(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(13),
	datab => reg_k2(6),
	datac => reg_k0(9),
	datad => reg_k1(10),
	combout => \gen_4x:1:u_key|k3_out~64_combout\);

-- Location: LCCOMB_X23_Y28_N18
\gen_4x:2:u_key|k3_out[1]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out[1]~34_combout\ = \gen_4x:2:u_key|k3_out[1]~33_combout\ $ (\gen_4x:2:u_key|k3_out[0]~26_combout\ $ (\gen_4x:1:u_key|k3_out~64_combout\ $ (\gen_4x:2:u_key|k3_out[1]~32_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out[1]~33_combout\,
	datab => \gen_4x:2:u_key|k3_out[0]~26_combout\,
	datac => \gen_4x:1:u_key|k3_out~64_combout\,
	datad => \gen_4x:2:u_key|k3_out[1]~32_combout\,
	combout => \gen_4x:2:u_key|k3_out[1]~34_combout\);

-- Location: LCCOMB_X23_Y28_N10
\reg_k2[1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[1]~feeder_combout\ = \gen_4x:2:u_key|k3_out[1]~34_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out[1]~34_combout\,
	combout => \reg_k2[1]~feeder_combout\);

-- Location: FF_X23_Y28_N11
\reg_k2[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[1]~feeder_combout\,
	asdata => \key_in[1]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(1));

-- Location: LCCOMB_X26_Y26_N8
\gen_4x:3:u_key|k3_out~94\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~94_combout\ = reg_k0(4) $ (reg_k0(25) $ (reg_k2(28) $ (reg_k2(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(4),
	datab => reg_k0(25),
	datac => reg_k2(28),
	datad => reg_k2(1),
	combout => \gen_4x:3:u_key|k3_out~94_combout\);

-- Location: LCCOMB_X24_Y24_N6
\gen_4x:3:u_key|k3_out~96\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~96_combout\ = \gen_4x:3:u_key|k3_out~95_combout\ $ (reg_k0(24) $ (\gen_4x:3:u_key|k3_out~94_combout\ $ (reg_k2(27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~95_combout\,
	datab => reg_k0(24),
	datac => \gen_4x:3:u_key|k3_out~94_combout\,
	datad => reg_k2(27),
	combout => \gen_4x:3:u_key|k3_out~96_combout\);

-- Location: LCCOMB_X24_Y24_N8
\gen_4x:3:u_key|k3_out~97\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~97_combout\ = \gen_4x:1:u_key|k3_out~58_combout\ $ (\gen_4x:1:u_key|k3_out~57_combout\ $ (\gen_4x:1:u_key|k3_out[0]~60_combout\ $ (\gen_4x:3:u_key|k3_out~96_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~58_combout\,
	datab => \gen_4x:1:u_key|k3_out~57_combout\,
	datac => \gen_4x:1:u_key|k3_out[0]~60_combout\,
	datad => \gen_4x:3:u_key|k3_out~96_combout\,
	combout => \gen_4x:3:u_key|k3_out~97_combout\);

-- Location: LCCOMB_X24_Y26_N16
\reg_k3[24]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[24]~feeder_combout\ = \gen_4x:3:u_key|k3_out~97_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~97_combout\,
	combout => \reg_k3[24]~feeder_combout\);

-- Location: FF_X24_Y26_N17
\reg_k3[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[24]~feeder_combout\,
	asdata => \key_in[24]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(24));

-- Location: LCCOMB_X24_Y25_N20
\gen_4x:2:u_key|k3_out~103\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~103_combout\ = reg_k2(23) $ (reg_k1(27))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k2(23),
	datad => reg_k1(27),
	combout => \gen_4x:2:u_key|k3_out~103_combout\);

-- Location: LCCOMB_X24_Y28_N14
\gen_4x:2:u_key|k3_out~104\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~104_combout\ = reg_k1(26) $ (reg_k3(24) $ (reg_k3(23) $ (\gen_4x:2:u_key|k3_out~103_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(26),
	datab => reg_k3(24),
	datac => reg_k3(23),
	datad => \gen_4x:2:u_key|k3_out~103_combout\,
	combout => \gen_4x:2:u_key|k3_out~104_combout\);

-- Location: LCCOMB_X24_Y28_N16
\gen_4x:2:u_key|k3_out~105\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~105_combout\ = \gen_4x:0:u_key|rot1[29]~8_combout\ $ (\gen_4x:1:u_key|k3_out~68_combout\ $ (\gen_4x:2:u_key|k3_out~104_combout\ $ (!\gen_4x:2:u_key|k3_out~136_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[29]~8_combout\,
	datab => \gen_4x:1:u_key|k3_out~68_combout\,
	datac => \gen_4x:2:u_key|k3_out~104_combout\,
	datad => \gen_4x:2:u_key|k3_out~136_combout\,
	combout => \gen_4x:2:u_key|k3_out~105_combout\);

-- Location: LCCOMB_X24_Y25_N4
\reg_k2[23]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[23]~feeder_combout\ = \gen_4x:2:u_key|k3_out~105_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~105_combout\,
	combout => \reg_k2[23]~feeder_combout\);

-- Location: FF_X24_Y25_N5
\reg_k2[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[23]~feeder_combout\,
	asdata => \key_in[23]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(23));

-- Location: LCCOMB_X31_Y23_N24
\gen_4x:0:u_key|k3_out~103\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~103_combout\ = reg_k3(30) $ (reg_k1(27) $ (reg_k0(27) $ (!\gen_4x:0:u_key|rot1[27]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(30),
	datab => reg_k1(27),
	datac => reg_k0(27),
	datad => \gen_4x:0:u_key|rot1[27]~2_combout\,
	combout => \gen_4x:0:u_key|k3_out~103_combout\);

-- Location: FF_X31_Y23_N25
\reg_k0[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~103_combout\,
	asdata => \key_in[27]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(27));

-- Location: LCCOMB_X26_Y26_N12
\gen_4x:0:u_key|k3_out[0]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out\(0) = \gen_4x:0:u_key|rot1[0]~13_combout\ $ (\Mux0~0_combout\ $ (reg_k0(0) $ (!\gen_4x:0:u_key|rot1[31]~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[0]~13_combout\,
	datab => \Mux0~0_combout\,
	datac => reg_k0(0),
	datad => \gen_4x:0:u_key|rot1[31]~14_combout\,
	combout => \gen_4x:0:u_key|k3_out\(0));

-- Location: FF_X26_Y26_N13
\reg_k0[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out\(0),
	asdata => \key_in[0]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(0));

-- Location: LCCOMB_X23_Y27_N14
\gen_4x:1:u_key|k3_out~79\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~79_combout\ = \Mux0~0_combout\ $ (reg_k2(29) $ (reg_k0(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux0~0_combout\,
	datac => reg_k2(29),
	datad => reg_k0(0),
	combout => \gen_4x:1:u_key|k3_out~79_combout\);

-- Location: LCCOMB_X24_Y25_N8
\gen_4x:2:u_key|k3_out~106\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~106_combout\ = \gen_4x:0:u_key|rot1[0]~13_combout\ $ (reg_k1(28) $ (\gen_4x:1:u_key|k3_out~79_combout\ $ (reg_k2(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[0]~13_combout\,
	datab => reg_k1(28),
	datac => \gen_4x:1:u_key|k3_out~79_combout\,
	datad => reg_k2(24),
	combout => \gen_4x:2:u_key|k3_out~106_combout\);

-- Location: LCCOMB_X23_Y25_N14
\gen_4x:2:u_key|k3_out~108\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~108_combout\ = reg_k3(24) $ (\gen_4x:0:u_key|rot1[31]~14_combout\ $ (\gen_4x:2:u_key|k3_out~107_combout\ $ (\gen_4x:0:u_key|rot1[29]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(24),
	datab => \gen_4x:0:u_key|rot1[31]~14_combout\,
	datac => \gen_4x:2:u_key|k3_out~107_combout\,
	datad => \gen_4x:0:u_key|rot1[29]~8_combout\,
	combout => \gen_4x:2:u_key|k3_out~108_combout\);

-- Location: LCCOMB_X24_Y25_N14
\gen_4x:2:u_key|k3_out~109\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~109_combout\ = \gen_4x:0:u_key|rot1[30]~9_combout\ $ (\gen_4x:1:u_key|k3_out~69_combout\ $ (\gen_4x:2:u_key|k3_out~106_combout\ $ (!\gen_4x:2:u_key|k3_out~108_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[30]~9_combout\,
	datab => \gen_4x:1:u_key|k3_out~69_combout\,
	datac => \gen_4x:2:u_key|k3_out~106_combout\,
	datad => \gen_4x:2:u_key|k3_out~108_combout\,
	combout => \gen_4x:2:u_key|k3_out~109_combout\);

-- Location: LCCOMB_X24_Y25_N6
\reg_k2[24]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[24]~feeder_combout\ = \gen_4x:2:u_key|k3_out~109_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:2:u_key|k3_out~109_combout\,
	combout => \reg_k2[24]~feeder_combout\);

-- Location: FF_X24_Y25_N7
\reg_k2[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[24]~feeder_combout\,
	asdata => \key_in[24]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(24));

-- Location: LCCOMB_X24_Y25_N10
\gen_4x:1:u_key|k3_out~119\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~119_combout\ = reg_k0(26) $ (reg_k2(23) $ (reg_k0(27) $ (reg_k2(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(26),
	datab => reg_k2(23),
	datac => reg_k0(27),
	datad => reg_k2(24),
	combout => \gen_4x:1:u_key|k3_out~119_combout\);

-- Location: LCCOMB_X25_Y29_N6
\gen_4x:1:u_key|k3_out~120\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~120_combout\ = \gen_4x:0:u_key|rot1[27]~2_combout\ $ (\gen_4x:0:u_key|rot1[25]~18_combout\ $ (reg_k1(23) $ (!\gen_4x:1:u_key|k3_out~119_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[27]~2_combout\,
	datab => \gen_4x:0:u_key|rot1[25]~18_combout\,
	datac => reg_k1(23),
	datad => \gen_4x:1:u_key|k3_out~119_combout\,
	combout => \gen_4x:1:u_key|k3_out~120_combout\);

-- Location: FF_X25_Y29_N7
\reg_k1[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~120_combout\,
	asdata => \key_in[23]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(23));

-- Location: LCCOMB_X26_Y28_N4
\gen_4x:1:u_key|k3_out~136\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~136_combout\ = reg_k3(26) $ (reg_k1(23) $ (!\gen_4x:1:u_key|k3_out~115_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(26),
	datab => reg_k1(23),
	datad => \gen_4x:1:u_key|k3_out~115_combout\,
	combout => \gen_4x:1:u_key|k3_out~136_combout\);

-- Location: FF_X26_Y28_N5
\reg_k1[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~136_combout\,
	asdata => \key_in[20]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(20));

-- Location: LCCOMB_X28_Y23_N8
\gen_4x:0:u_key|k3_out~118\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~118_combout\ = reg_k3(23) $ (reg_k1(20) $ (reg_k0(20) $ (!\gen_4x:0:u_key|rot1[20]~24_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(23),
	datab => reg_k1(20),
	datac => reg_k0(20),
	datad => \gen_4x:0:u_key|rot1[20]~24_combout\,
	combout => \gen_4x:0:u_key|k3_out~118_combout\);

-- Location: FF_X28_Y23_N9
\reg_k0[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~118_combout\,
	asdata => \key_in[20]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(20));

-- Location: LCCOMB_X26_Y25_N14
\gen_4x:2:u_key|k3_out~83\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~83_combout\ = reg_k3(17) $ (reg_k2(16) $ (reg_k3(16) $ (reg_k1(19))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(17),
	datab => reg_k2(16),
	datac => reg_k3(16),
	datad => reg_k1(19),
	combout => \gen_4x:2:u_key|k3_out~83_combout\);

-- Location: LCCOMB_X26_Y25_N20
\gen_4x:2:u_key|k3_out~84\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~84_combout\ = reg_k1(20) $ (\gen_4x:2:u_key|k3_out~83_combout\ $ (\gen_4x:2:u_key|k3_out~134_combout\ $ (!\gen_4x:2:u_key|k3_out~75_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(20),
	datab => \gen_4x:2:u_key|k3_out~83_combout\,
	datac => \gen_4x:2:u_key|k3_out~134_combout\,
	datad => \gen_4x:2:u_key|k3_out~75_combout\,
	combout => \gen_4x:2:u_key|k3_out~84_combout\);

-- Location: LCCOMB_X26_Y25_N16
\reg_k2[16]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[16]~feeder_combout\ = \gen_4x:2:u_key|k3_out~84_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~84_combout\,
	combout => \reg_k2[16]~feeder_combout\);

-- Location: IOIBUF_X18_Y34_N8
\key_in[16]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key_in(16),
	o => \key_in[16]~input_o\);

-- Location: FF_X26_Y25_N17
\reg_k2[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[16]~feeder_combout\,
	asdata => \key_in[16]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(16));

-- Location: LCCOMB_X28_Y23_N24
\gen_4x:1:u_key|k3_out~107\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~107_combout\ = reg_k2(17) $ (reg_k0(20) $ (reg_k2(16) $ (reg_k0(19))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(17),
	datab => reg_k0(20),
	datac => reg_k2(16),
	datad => reg_k0(19),
	combout => \gen_4x:1:u_key|k3_out~107_combout\);

-- Location: LCCOMB_X25_Y27_N26
\gen_4x:0:u_key|rot1[18]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[18]~19_combout\ = reg_k1(19) $ (reg_k3(22))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(19),
	datad => reg_k3(22),
	combout => \gen_4x:0:u_key|rot1[18]~19_combout\);

-- Location: LCCOMB_X26_Y24_N14
\gen_4x:1:u_key|k3_out~108\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~108_combout\ = \gen_4x:0:u_key|rot1[20]~24_combout\ $ (\gen_4x:1:u_key|k3_out~107_combout\ $ (reg_k1(16) $ (!\gen_4x:0:u_key|rot1[18]~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[20]~24_combout\,
	datab => \gen_4x:1:u_key|k3_out~107_combout\,
	datac => reg_k1(16),
	datad => \gen_4x:0:u_key|rot1[18]~19_combout\,
	combout => \gen_4x:1:u_key|k3_out~108_combout\);

-- Location: FF_X26_Y24_N15
\reg_k1[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~108_combout\,
	asdata => \key_in[16]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(16));

-- Location: LCCOMB_X26_Y29_N4
\gen_4x:3:u_key|k3_out~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~61_combout\ = reg_k2(18) $ (reg_k3(14) $ (reg_k1(16) $ (reg_k0(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(18),
	datab => reg_k3(14),
	datac => reg_k1(16),
	datad => reg_k0(14),
	combout => \gen_4x:3:u_key|k3_out~61_combout\);

-- Location: LCCOMB_X25_Y27_N4
\gen_4x:1:u_key|k3_out~124\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~124_combout\ = reg_k1(22) $ (reg_k0(25) $ (reg_k2(22) $ (\gen_4x:1:u_key|k3_out~110_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(22),
	datab => reg_k0(25),
	datac => reg_k2(22),
	datad => \gen_4x:1:u_key|k3_out~110_combout\,
	combout => \gen_4x:1:u_key|k3_out~124_combout\);

-- Location: LCCOMB_X26_Y29_N10
\gen_4x:3:u_key|k3_out~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~60_combout\ = \gen_4x:2:u_key|k3_out~94_combout\ $ (\gen_4x:1:u_key|k3_out~106_combout\ $ (\gen_4x:1:u_key|k3_out~124_combout\ $ (\gen_4x:2:u_key|k3_out~86_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~94_combout\,
	datab => \gen_4x:1:u_key|k3_out~106_combout\,
	datac => \gen_4x:1:u_key|k3_out~124_combout\,
	datad => \gen_4x:2:u_key|k3_out~86_combout\,
	combout => \gen_4x:3:u_key|k3_out~60_combout\);

-- Location: LCCOMB_X26_Y29_N18
\gen_4x:3:u_key|k3_out~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~62_combout\ = reg_k1(14) $ (\gen_4x:3:u_key|k3_out~61_combout\ $ (reg_k0(15) $ (!\gen_4x:3:u_key|k3_out~60_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(14),
	datab => \gen_4x:3:u_key|k3_out~61_combout\,
	datac => reg_k0(15),
	datad => \gen_4x:3:u_key|k3_out~60_combout\,
	combout => \gen_4x:3:u_key|k3_out~62_combout\);

-- Location: LCCOMB_X26_Y29_N28
\reg_k3[14]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[14]~feeder_combout\ = \gen_4x:3:u_key|k3_out~62_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~62_combout\,
	combout => \reg_k3[14]~feeder_combout\);

-- Location: FF_X26_Y29_N29
\reg_k3[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[14]~feeder_combout\,
	asdata => \key_in[14]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(14));

-- Location: LCCOMB_X27_Y27_N26
\gen_4x:0:u_key|k3_out~105\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~105_combout\ = reg_k3(14) $ (reg_k1(11) $ (reg_k0(11) $ (!\gen_4x:0:u_key|rot1[11]~22_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(14),
	datab => reg_k1(11),
	datac => reg_k0(11),
	datad => \gen_4x:0:u_key|rot1[11]~22_combout\,
	combout => \gen_4x:0:u_key|k3_out~105_combout\);

-- Location: FF_X27_Y27_N27
\reg_k0[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~105_combout\,
	asdata => \key_in[11]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(11));

-- Location: LCCOMB_X27_Y27_N22
\gen_4x:1:u_key|k3_out~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~76_combout\ = reg_k2(8) $ (reg_k3(14) $ (reg_k0(11) $ (reg_k1(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(8),
	datab => reg_k3(14),
	datac => reg_k0(11),
	datad => reg_k1(11),
	combout => \gen_4x:1:u_key|k3_out~76_combout\);

-- Location: LCCOMB_X23_Y26_N16
\gen_4x:2:u_key|k3_out~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~37_combout\ = reg_k1(6) $ (reg_k1(9) $ (reg_k3(3) $ (reg_k3(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(6),
	datab => reg_k1(9),
	datac => reg_k3(3),
	datad => reg_k3(12),
	combout => \gen_4x:2:u_key|k3_out~37_combout\);

-- Location: LCCOMB_X32_Y26_N18
\gen_4x:2:u_key|k3_out~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~38_combout\ = reg_k3(4) $ (\gen_4x:2:u_key|k3_out~37_combout\ $ (reg_k1(7) $ (\gen_4x:0:u_key|rot1[11]~22_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(4),
	datab => \gen_4x:2:u_key|k3_out~37_combout\,
	datac => reg_k1(7),
	datad => \gen_4x:0:u_key|rot1[11]~22_combout\,
	combout => \gen_4x:2:u_key|k3_out~38_combout\);

-- Location: LCCOMB_X32_Y26_N24
\gen_4x:2:u_key|k3_out~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~39_combout\ = \gen_4x:1:u_key|k3_out~64_combout\ $ (\gen_4x:1:u_key|k3_out~76_combout\ $ (reg_k2(3) $ (!\gen_4x:2:u_key|k3_out~38_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~64_combout\,
	datab => \gen_4x:1:u_key|k3_out~76_combout\,
	datac => reg_k2(3),
	datad => \gen_4x:2:u_key|k3_out~38_combout\,
	combout => \gen_4x:2:u_key|k3_out~39_combout\);

-- Location: FF_X32_Y26_N25
\reg_k2[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:2:u_key|k3_out~39_combout\,
	asdata => \key_in[3]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(3));

-- Location: LCCOMB_X23_Y24_N10
\gen_4x:1:u_key|k3_out~130\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~130_combout\ = \gen_4x:1:u_key|k3_out~129_combout\ $ (reg_k2(3) $ (reg_k0(6) $ (!\gen_4x:0:u_key|rot1[6]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~129_combout\,
	datab => reg_k2(3),
	datac => reg_k0(6),
	datad => \gen_4x:0:u_key|rot1[6]~0_combout\,
	combout => \gen_4x:1:u_key|k3_out~130_combout\);

-- Location: LCCOMB_X24_Y24_N20
\reg_k1[2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k1[2]~feeder_combout\ = \gen_4x:1:u_key|k3_out~130_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:1:u_key|k3_out~130_combout\,
	combout => \reg_k1[2]~feeder_combout\);

-- Location: FF_X24_Y24_N21
\reg_k1[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k1[2]~feeder_combout\,
	asdata => \key_in[2]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(2));

-- Location: LCCOMB_X23_Y27_N8
\gen_4x:1:u_key|k3_out~84\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~84_combout\ = reg_k1(29) $ (\gen_4x:1:u_key|k3_out~79_combout\ $ (reg_k3(3) $ (reg_k1(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(29),
	datab => \gen_4x:1:u_key|k3_out~79_combout\,
	datac => reg_k3(3),
	datad => reg_k1(0),
	combout => \gen_4x:1:u_key|k3_out~84_combout\);

-- Location: LCCOMB_X24_Y24_N10
\gen_4x:1:u_key|k3_out~131\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~131_combout\ = reg_k3(5) $ (reg_k1(2) $ (\gen_4x:1:u_key|k3_out~83_combout\ $ (\gen_4x:1:u_key|k3_out~84_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(5),
	datab => reg_k1(2),
	datac => \gen_4x:1:u_key|k3_out~83_combout\,
	datad => \gen_4x:1:u_key|k3_out~84_combout\,
	combout => \gen_4x:1:u_key|k3_out~131_combout\);

-- Location: LCCOMB_X26_Y27_N20
\reg_k1[29]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k1[29]~feeder_combout\ = \gen_4x:1:u_key|k3_out~131_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:1:u_key|k3_out~131_combout\,
	combout => \reg_k1[29]~feeder_combout\);

-- Location: FF_X26_Y27_N21
\reg_k1[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k1[29]~feeder_combout\,
	asdata => \key_in[29]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(29));

-- Location: LCCOMB_X24_Y28_N26
\gen_4x:0:u_key|k3_out~101\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~101_combout\ = \gen_4x:0:u_key|rot1[29]~8_combout\ $ (reg_k1(29) $ (reg_k0(29) $ (!reg_k3(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[29]~8_combout\,
	datab => reg_k1(29),
	datac => reg_k0(29),
	datad => reg_k3(0),
	combout => \gen_4x:0:u_key|k3_out~101_combout\);

-- Location: FF_X24_Y28_N27
\reg_k0[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~101_combout\,
	asdata => \key_in[29]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(29));

-- Location: LCCOMB_X23_Y27_N30
\u_ctrl|Add0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \u_ctrl|Add0~1_combout\ = \u_ctrl|round_reg\(3) $ (((\u_ctrl|round_reg\(0) & (\u_ctrl|round_reg\(2) & \u_ctrl|round_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|round_reg\(0),
	datab => \u_ctrl|round_reg\(2),
	datac => \u_ctrl|round_reg\(3),
	datad => \u_ctrl|round_reg\(1),
	combout => \u_ctrl|Add0~1_combout\);

-- Location: FF_X23_Y27_N31
\u_ctrl|round_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u_ctrl|Add0~1_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sclr => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u_ctrl|round_reg\(3));

-- Location: LCCOMB_X23_Y27_N0
\Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = (\u_ctrl|round_reg\(0) & ((\u_ctrl|round_reg\(3) & ((\u_ctrl|round_reg\(1)))) # (!\u_ctrl|round_reg\(3) & (!\u_ctrl|round_reg\(2) & !\u_ctrl|round_reg\(1))))) # (!\u_ctrl|round_reg\(0) & ((\u_ctrl|round_reg\(2)) # 
-- ((\u_ctrl|round_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010101000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|round_reg\(0),
	datab => \u_ctrl|round_reg\(2),
	datac => \u_ctrl|round_reg\(3),
	datad => \u_ctrl|round_reg\(1),
	combout => \Mux2~0_combout\);

-- Location: LCCOMB_X23_Y24_N8
\gen_4x:2:u_key|k3_out[0]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out[0]~27_combout\ = reg_k0(6) $ (reg_k2(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k0(6),
	datad => reg_k2(3),
	combout => \gen_4x:2:u_key|k3_out[0]~27_combout\);

-- Location: LCCOMB_X23_Y28_N4
\gen_4x:2:u_key|k3_out[0]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out[0]~28_combout\ = reg_k2(0) $ (\Mux2~0_combout\ $ (\gen_4x:2:u_key|k3_out[0]~27_combout\ $ (\gen_4x:1:u_key|k3_out~52_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(0),
	datab => \Mux2~0_combout\,
	datac => \gen_4x:2:u_key|k3_out[0]~27_combout\,
	datad => \gen_4x:1:u_key|k3_out~52_combout\,
	combout => \gen_4x:2:u_key|k3_out[0]~28_combout\);

-- Location: LCCOMB_X23_Y28_N24
\gen_4x:3:u_key|k3_out~121\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~121_combout\ = reg_k0(7) $ (reg_k0(29) $ (\gen_4x:2:u_key|k3_out[0]~28_combout\ $ (reg_k2(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(7),
	datab => reg_k0(29),
	datac => \gen_4x:2:u_key|k3_out[0]~28_combout\,
	datad => reg_k2(4),
	combout => \gen_4x:3:u_key|k3_out~121_combout\);

-- Location: LCCOMB_X23_Y26_N24
\gen_4x:3:u_key|k3_out~111\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~111_combout\ = reg_k2(1) $ (reg_k1(31) $ (reg_k3(29) $ (reg_k0(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(1),
	datab => reg_k1(31),
	datac => reg_k3(29),
	datad => reg_k0(30),
	combout => \gen_4x:3:u_key|k3_out~111_combout\);

-- Location: LCCOMB_X24_Y24_N28
\gen_4x:3:u_key|k3_out~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~23_combout\ = reg_k1(5) $ (reg_k1(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(5),
	datad => reg_k1(3),
	combout => \gen_4x:3:u_key|k3_out~23_combout\);

-- Location: LCCOMB_X23_Y26_N22
\gen_4x:3:u_key|k3_out~112\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~112_combout\ = reg_k1(29) $ (\gen_4x:3:u_key|k3_out~111_combout\ $ (\gen_4x:3:u_key|k3_out~23_combout\ $ (\gen_4x:0:u_key|rot1[5]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(29),
	datab => \gen_4x:3:u_key|k3_out~111_combout\,
	datac => \gen_4x:3:u_key|k3_out~23_combout\,
	datad => \gen_4x:0:u_key|rot1[5]~1_combout\,
	combout => \gen_4x:3:u_key|k3_out~112_combout\);

-- Location: LCCOMB_X24_Y27_N26
\gen_4x:3:u_key|k3_out~113\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~113_combout\ = \gen_4x:1:u_key|k3_out~64_combout\ $ (\gen_4x:3:u_key|k3_out~121_combout\ $ (!\gen_4x:3:u_key|k3_out~112_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~64_combout\,
	datab => \gen_4x:3:u_key|k3_out~121_combout\,
	datad => \gen_4x:3:u_key|k3_out~112_combout\,
	combout => \gen_4x:3:u_key|k3_out~113_combout\);

-- Location: FF_X24_Y27_N27
\reg_k3[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_key|k3_out~113_combout\,
	asdata => \key_in[29]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(29));

-- Location: LCCOMB_X25_Y29_N28
\gen_4x:0:u_key|rot1[25]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[25]~18_combout\ = reg_k1(26) $ (reg_k3(29))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(26),
	datad => reg_k3(29),
	combout => \gen_4x:0:u_key|rot1[25]~18_combout\);

-- Location: LCCOMB_X26_Y26_N18
\gen_4x:0:u_key|k3_out~113\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~113_combout\ = reg_k3(28) $ (\gen_4x:0:u_key|rot1[25]~18_combout\ $ (reg_k0(25) $ (!reg_k1(25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(28),
	datab => \gen_4x:0:u_key|rot1[25]~18_combout\,
	datac => reg_k0(25),
	datad => reg_k1(25),
	combout => \gen_4x:0:u_key|k3_out~113_combout\);

-- Location: FF_X26_Y26_N19
\reg_k0[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~113_combout\,
	asdata => \key_in[25]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(25));

-- Location: LCCOMB_X25_Y29_N14
\gen_4x:2:u_key|k3_out~85\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~85_combout\ = reg_k2(22) $ (reg_k0(25) $ (reg_k1(26) $ (reg_k3(29))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(22),
	datab => reg_k0(25),
	datac => reg_k1(26),
	datad => reg_k3(29),
	combout => \gen_4x:2:u_key|k3_out~85_combout\);

-- Location: LCCOMB_X25_Y29_N18
\gen_4x:2:u_key|k3_out~91\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~91_combout\ = reg_k3(28) $ (reg_k1(22) $ (reg_k3(20) $ (reg_k2(19))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(28),
	datab => reg_k1(22),
	datac => reg_k3(20),
	datad => reg_k2(19),
	combout => \gen_4x:2:u_key|k3_out~91_combout\);

-- Location: LCCOMB_X25_Y29_N12
\gen_4x:2:u_key|k3_out~92\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~92_combout\ = reg_k1(25) $ (reg_k3(19) $ (\gen_4x:0:u_key|rot1[27]~2_combout\ $ (\gen_4x:2:u_key|k3_out~91_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(25),
	datab => reg_k3(19),
	datac => \gen_4x:0:u_key|rot1[27]~2_combout\,
	datad => \gen_4x:2:u_key|k3_out~91_combout\,
	combout => \gen_4x:2:u_key|k3_out~92_combout\);

-- Location: LCCOMB_X25_Y29_N10
\gen_4x:2:u_key|k3_out~93\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~93_combout\ = reg_k1(23) $ (\gen_4x:2:u_key|k3_out~85_combout\ $ (\gen_4x:1:u_key|k3_out~54_combout\ $ (!\gen_4x:2:u_key|k3_out~92_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(23),
	datab => \gen_4x:2:u_key|k3_out~85_combout\,
	datac => \gen_4x:1:u_key|k3_out~54_combout\,
	datad => \gen_4x:2:u_key|k3_out~92_combout\,
	combout => \gen_4x:2:u_key|k3_out~93_combout\);

-- Location: LCCOMB_X25_Y29_N24
\reg_k2[19]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[19]~feeder_combout\ = \gen_4x:2:u_key|k3_out~93_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~93_combout\,
	combout => \reg_k2[19]~feeder_combout\);

-- Location: FF_X25_Y29_N25
\reg_k2[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[19]~feeder_combout\,
	asdata => \key_in[19]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(19));

-- Location: LCCOMB_X25_Y27_N22
\gen_4x:3:u_key|k3_out~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~64_combout\ = reg_k0(16) $ (reg_k2(19) $ (\gen_4x:1:u_key|k3_out~119_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(16),
	datab => reg_k2(19),
	datad => \gen_4x:1:u_key|k3_out~119_combout\,
	combout => \gen_4x:3:u_key|k3_out~64_combout\);

-- Location: LCCOMB_X26_Y29_N22
\gen_4x:3:u_key|k3_out~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~65_combout\ = reg_k2(18) $ (reg_k0(15) $ (reg_k1(17) $ (reg_k1(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(18),
	datab => reg_k0(15),
	datac => reg_k1(17),
	datad => reg_k1(15),
	combout => \gen_4x:3:u_key|k3_out~65_combout\);

-- Location: LCCOMB_X26_Y29_N0
\gen_4x:3:u_key|k3_out~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~66_combout\ = \gen_4x:3:u_key|k3_out~63_combout\ $ (\gen_4x:3:u_key|k3_out~64_combout\ $ (\gen_4x:3:u_key|k3_out~65_combout\ $ (!\gen_4x:1:u_key|k3_out~116_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~63_combout\,
	datab => \gen_4x:3:u_key|k3_out~64_combout\,
	datac => \gen_4x:3:u_key|k3_out~65_combout\,
	datad => \gen_4x:1:u_key|k3_out~116_combout\,
	combout => \gen_4x:3:u_key|k3_out~66_combout\);

-- Location: LCCOMB_X26_Y29_N26
\reg_k3[15]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[15]~feeder_combout\ = \gen_4x:3:u_key|k3_out~66_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~66_combout\,
	combout => \reg_k3[15]~feeder_combout\);

-- Location: FF_X26_Y29_N27
\reg_k3[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[15]~feeder_combout\,
	asdata => \key_in[15]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(15));

-- Location: LCCOMB_X28_Y27_N18
\gen_4x:0:u_key|rot1[11]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[11]~22_combout\ = reg_k3(15) $ (reg_k1(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(15),
	datad => reg_k1(12),
	combout => \gen_4x:0:u_key|rot1[11]~22_combout\);

-- Location: LCCOMB_X27_Y27_N16
\gen_4x:2:u_key|k3_out~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~44_combout\ = \gen_4x:0:u_key|rot1[13]~26_combout\ $ (\gen_4x:0:u_key|rot1[11]~22_combout\ $ (\gen_4x:1:u_key|k3_out~86_combout\ $ (\gen_4x:0:u_key|rot1[12]~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[13]~26_combout\,
	datab => \gen_4x:0:u_key|rot1[11]~22_combout\,
	datac => \gen_4x:1:u_key|k3_out~86_combout\,
	datad => \gen_4x:0:u_key|rot1[12]~25_combout\,
	combout => \gen_4x:2:u_key|k3_out~44_combout\);

-- Location: LCCOMB_X26_Y24_N4
\gen_4x:2:u_key|k3_out~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~43_combout\ = reg_k3(6) $ (reg_k1(9) $ (reg_k2(5) $ (reg_k3(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(6),
	datab => reg_k1(9),
	datac => reg_k2(5),
	datad => reg_k3(5),
	combout => \gen_4x:2:u_key|k3_out~43_combout\);

-- Location: LCCOMB_X27_Y27_N18
\gen_4x:2:u_key|k3_out~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~45_combout\ = \gen_4x:1:u_key|k3_out~76_combout\ $ (\gen_4x:2:u_key|k3_out~44_combout\ $ (reg_k1(8) $ (!\gen_4x:2:u_key|k3_out~43_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~76_combout\,
	datab => \gen_4x:2:u_key|k3_out~44_combout\,
	datac => reg_k1(8),
	datad => \gen_4x:2:u_key|k3_out~43_combout\,
	combout => \gen_4x:2:u_key|k3_out~45_combout\);

-- Location: LCCOMB_X24_Y23_N26
\reg_k2[5]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[5]~feeder_combout\ = \gen_4x:2:u_key|k3_out~45_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~45_combout\,
	combout => \reg_k2[5]~feeder_combout\);

-- Location: FF_X24_Y23_N27
\reg_k2[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[5]~feeder_combout\,
	asdata => \key_in[5]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(5));

-- Location: LCCOMB_X26_Y24_N28
\gen_4x:0:u_key|k3_out~124\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~124_combout\ = reg_k3(12) $ (\gen_4x:0:u_key|rot1[7]~23_combout\ $ (reg_k0(8) $ (!reg_k1(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(12),
	datab => \gen_4x:0:u_key|rot1[7]~23_combout\,
	datac => reg_k0(8),
	datad => reg_k1(9),
	combout => \gen_4x:0:u_key|k3_out~124_combout\);

-- Location: FF_X26_Y24_N29
\reg_k0[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~124_combout\,
	asdata => \key_in[8]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(8));

-- Location: LCCOMB_X25_Y26_N2
\gen_4x:1:u_key|k3_out~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~52_combout\ = reg_k2(5) $ (reg_k0(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k2(5),
	datad => reg_k0(8),
	combout => \gen_4x:1:u_key|k3_out~52_combout\);

-- Location: LCCOMB_X27_Y25_N0
\gen_4x:1:u_key|k3_out~87\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~87_combout\ = \gen_4x:0:u_key|rot1[7]~23_combout\ $ (\gen_4x:1:u_key|k3_out~52_combout\ $ (reg_k1(5) $ (!\gen_4x:1:u_key|k3_out~64_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[7]~23_combout\,
	datab => \gen_4x:1:u_key|k3_out~52_combout\,
	datac => reg_k1(5),
	datad => \gen_4x:1:u_key|k3_out~64_combout\,
	combout => \gen_4x:1:u_key|k3_out~87_combout\);

-- Location: FF_X27_Y25_N1
\reg_k1[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~87_combout\,
	asdata => \key_in[5]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(5));

-- Location: LCCOMB_X23_Y26_N28
\gen_4x:0:u_key|rot1[4]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[4]~16_combout\ = reg_k3(8) $ (reg_k1(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(8),
	datad => reg_k1(5),
	combout => \gen_4x:0:u_key|rot1[4]~16_combout\);

-- Location: LCCOMB_X26_Y26_N24
\gen_4x:0:u_key|k3_out~119\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~119_combout\ = reg_k3(7) $ (\gen_4x:0:u_key|rot1[4]~16_combout\ $ (reg_k0(4) $ (!reg_k1(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(7),
	datab => \gen_4x:0:u_key|rot1[4]~16_combout\,
	datac => reg_k0(4),
	datad => reg_k1(4),
	combout => \gen_4x:0:u_key|k3_out~119_combout\);

-- Location: FF_X26_Y26_N25
\reg_k0[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~119_combout\,
	asdata => \key_in[4]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(4));

-- Location: LCCOMB_X26_Y26_N4
\gen_4x:1:u_key|k3_out[0]~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out[0]~61_combout\ = reg_k0(4) $ (reg_k2(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k0(4),
	datad => reg_k2(1),
	combout => \gen_4x:1:u_key|k3_out[0]~61_combout\);

-- Location: LCCOMB_X23_Y27_N20
\Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (\u_ctrl|round_reg\(2) & ((\u_ctrl|round_reg\(0) & (!\u_ctrl|round_reg\(3) & \u_ctrl|round_reg\(1))) # (!\u_ctrl|round_reg\(0) & (\u_ctrl|round_reg\(3))))) # (!\u_ctrl|round_reg\(2) & (\u_ctrl|round_reg\(0) $ 
-- (((\u_ctrl|round_reg\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101100101100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|round_reg\(0),
	datab => \u_ctrl|round_reg\(2),
	datac => \u_ctrl|round_reg\(3),
	datad => \u_ctrl|round_reg\(1),
	combout => \Mux1~0_combout\);

-- Location: LCCOMB_X26_Y26_N30
\gen_4x:2:u_key|k3_out~116\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~116_combout\ = reg_k1(0) $ (\gen_4x:0:u_key|rot1[2]~12_combout\ $ (\gen_4x:1:u_key|k3_out[0]~61_combout\ $ (\Mux1~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(0),
	datab => \gen_4x:0:u_key|rot1[2]~12_combout\,
	datac => \gen_4x:1:u_key|k3_out[0]~61_combout\,
	datad => \Mux1~0_combout\,
	combout => \gen_4x:2:u_key|k3_out~116_combout\);

-- Location: LCCOMB_X23_Y25_N16
\gen_4x:3:u_key|k3_out~103\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~103_combout\ = \gen_4x:3:u_key|k3_out~102_combout\ $ (reg_k1(26) $ (reg_k1(2) $ (\gen_4x:3:u_key|k3_out~98_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~102_combout\,
	datab => reg_k1(26),
	datac => reg_k1(2),
	datad => \gen_4x:3:u_key|k3_out~98_combout\,
	combout => \gen_4x:3:u_key|k3_out~103_combout\);

-- Location: LCCOMB_X23_Y25_N22
\gen_4x:3:u_key|k3_out~104\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~104_combout\ = \gen_4x:3:u_key|k3_out~101_combout\ $ (\gen_4x:2:u_key|k3_out~116_combout\ $ (!\gen_4x:3:u_key|k3_out~103_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~101_combout\,
	datab => \gen_4x:2:u_key|k3_out~116_combout\,
	datad => \gen_4x:3:u_key|k3_out~103_combout\,
	combout => \gen_4x:3:u_key|k3_out~104_combout\);

-- Location: FF_X23_Y25_N23
\reg_k3[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_key|k3_out~104_combout\,
	asdata => \key_in[26]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(26));

-- Location: LCCOMB_X25_Y25_N20
\gen_4x:0:u_key|rot1[22]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[22]~3_combout\ = reg_k3(26) $ (reg_k1(23))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k3(26),
	datad => reg_k1(23),
	combout => \gen_4x:0:u_key|rot1[22]~3_combout\);

-- Location: LCCOMB_X32_Y25_N16
\gen_4x:1:u_key|k3_out~112\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~112_combout\ = \gen_4x:1:u_key|k3_out~111_combout\ $ (\gen_4x:0:u_key|rot1[22]~3_combout\ $ (reg_k1(18) $ (!\gen_4x:0:u_key|rot1[20]~24_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~111_combout\,
	datab => \gen_4x:0:u_key|rot1[22]~3_combout\,
	datac => reg_k1(18),
	datad => \gen_4x:0:u_key|rot1[20]~24_combout\,
	combout => \gen_4x:1:u_key|k3_out~112_combout\);

-- Location: FF_X32_Y25_N17
\reg_k1[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~112_combout\,
	asdata => \key_in[18]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(18));

-- Location: LCCOMB_X31_Y23_N22
\gen_4x:0:u_key|k3_out~114\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~114_combout\ = reg_k3(21) $ (reg_k1(18) $ (reg_k0(18) $ (!\gen_4x:0:u_key|rot1[18]~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(21),
	datab => reg_k1(18),
	datac => reg_k0(18),
	datad => \gen_4x:0:u_key|rot1[18]~19_combout\,
	combout => \gen_4x:0:u_key|k3_out~114_combout\);

-- Location: FF_X31_Y23_N23
\reg_k0[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~114_combout\,
	asdata => \key_in[18]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(18));

-- Location: LCCOMB_X25_Y27_N18
\gen_4x:1:u_key|k3_out~102\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~102_combout\ = reg_k2(15) $ (reg_k0(18) $ (reg_k2(14) $ (reg_k0(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(15),
	datab => reg_k0(18),
	datac => reg_k2(14),
	datad => reg_k0(17),
	combout => \gen_4x:1:u_key|k3_out~102_combout\);

-- Location: LCCOMB_X25_Y27_N16
\gen_4x:1:u_key|k3_out~103\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~103_combout\ = \gen_4x:0:u_key|rot1[18]~19_combout\ $ (\gen_4x:1:u_key|k3_out~102_combout\ $ (reg_k1(14) $ (!\gen_4x:0:u_key|rot1[16]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[18]~19_combout\,
	datab => \gen_4x:1:u_key|k3_out~102_combout\,
	datac => reg_k1(14),
	datad => \gen_4x:0:u_key|rot1[16]~6_combout\,
	combout => \gen_4x:1:u_key|k3_out~103_combout\);

-- Location: FF_X25_Y27_N17
\reg_k1[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~103_combout\,
	asdata => \key_in[14]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(14));

-- Location: LCCOMB_X26_Y27_N26
\gen_4x:0:u_key|rot1[13]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[13]~26_combout\ = reg_k1(14) $ (reg_k3(17))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(14),
	datad => reg_k3(17),
	combout => \gen_4x:0:u_key|rot1[13]~26_combout\);

-- Location: LCCOMB_X26_Y24_N24
\gen_4x:1:u_key|k3_out~95\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~95_combout\ = \gen_4x:1:u_key|k3_out~86_combout\ $ (\gen_4x:0:u_key|rot1[13]~26_combout\ $ (reg_k1(9) $ (!\gen_4x:1:u_key|k3_out~82_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~86_combout\,
	datab => \gen_4x:0:u_key|rot1[13]~26_combout\,
	datac => reg_k1(9),
	datad => \gen_4x:1:u_key|k3_out~82_combout\,
	combout => \gen_4x:1:u_key|k3_out~95_combout\);

-- Location: FF_X26_Y24_N25
\reg_k1[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~95_combout\,
	asdata => \key_in[9]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(9));

-- Location: LCCOMB_X27_Y23_N16
\gen_4x:1:u_key|k3_out~88\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~88_combout\ = reg_k1(9) $ (\gen_4x:1:u_key|k3_out~82_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k1(9),
	datac => \gen_4x:1:u_key|k3_out~82_combout\,
	combout => \gen_4x:1:u_key|k3_out~88_combout\);

-- Location: LCCOMB_X27_Y23_N14
\gen_4x:3:u_key|k3_out~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~24_combout\ = reg_k2(7) $ (\gen_4x:3:u_key|k3_out~22_combout\ $ (\gen_4x:3:u_key|k3_out~23_combout\ $ (reg_k3(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(7),
	datab => \gen_4x:3:u_key|k3_out~22_combout\,
	datac => \gen_4x:3:u_key|k3_out~23_combout\,
	datad => reg_k3(3),
	combout => \gen_4x:3:u_key|k3_out~24_combout\);

-- Location: LCCOMB_X27_Y23_N28
\gen_4x:3:u_key|k3_out~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~25_combout\ = \gen_4x:3:u_key|k3_out~19_combout\ $ (\gen_4x:1:u_key|k3_out~88_combout\ $ (\gen_4x:3:u_key|k3_out~24_combout\ $ (!\gen_4x:1:u_key|k3_out~132_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~19_combout\,
	datab => \gen_4x:1:u_key|k3_out~88_combout\,
	datac => \gen_4x:3:u_key|k3_out~24_combout\,
	datad => \gen_4x:1:u_key|k3_out~132_combout\,
	combout => \gen_4x:3:u_key|k3_out~25_combout\);

-- Location: LCCOMB_X27_Y23_N0
\reg_k3[3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[3]~feeder_combout\ = \gen_4x:3:u_key|k3_out~25_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~25_combout\,
	combout => \reg_k3[3]~feeder_combout\);

-- Location: FF_X27_Y23_N1
\reg_k3[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[3]~feeder_combout\,
	asdata => \key_in[3]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(3));

-- Location: LCCOMB_X30_Y27_N28
\gen_4x:2:u_key|k3_out[1]~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out[1]~33_combout\ = reg_k1(5) $ (reg_k1(8) $ (reg_k3(2) $ (reg_k3(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(5),
	datab => reg_k1(8),
	datac => reg_k3(2),
	datad => reg_k3(11),
	combout => \gen_4x:2:u_key|k3_out[1]~33_combout\);

-- Location: LCCOMB_X27_Y23_N24
\gen_4x:2:u_key|k3_out~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~35_combout\ = \gen_4x:1:u_key|k3_out~72_combout\ $ (\gen_4x:1:u_key|k3_out~71_combout\ $ (\gen_4x:2:u_key|k3_out[1]~33_combout\ $ (\gen_4x:0:u_key|rot1[9]~20_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~72_combout\,
	datab => \gen_4x:1:u_key|k3_out~71_combout\,
	datac => \gen_4x:2:u_key|k3_out[1]~33_combout\,
	datad => \gen_4x:0:u_key|rot1[9]~20_combout\,
	combout => \gen_4x:2:u_key|k3_out~35_combout\);

-- Location: LCCOMB_X27_Y23_N12
\gen_4x:2:u_key|k3_out~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~36_combout\ = reg_k1(6) $ (reg_k3(3) $ (reg_k2(2) $ (!\gen_4x:2:u_key|k3_out~35_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(6),
	datab => reg_k3(3),
	datac => reg_k2(2),
	datad => \gen_4x:2:u_key|k3_out~35_combout\,
	combout => \gen_4x:2:u_key|k3_out~36_combout\);

-- Location: FF_X27_Y23_N13
\reg_k2[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:2:u_key|k3_out~36_combout\,
	asdata => \key_in[2]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(2));

-- Location: LCCOMB_X25_Y24_N20
\gen_4x:1:u_key|k3_out[1]~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out[1]~66_combout\ = reg_k1(6) $ (reg_k2(2) $ (reg_k3(9) $ (reg_k0(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(6),
	datab => reg_k2(2),
	datac => reg_k3(9),
	datad => reg_k0(5),
	combout => \gen_4x:1:u_key|k3_out[1]~66_combout\);

-- Location: LCCOMB_X23_Y25_N6
\gen_4x:1:u_key|k3_out[1]~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out[1]~67_combout\ = \gen_4x:0:u_key|rot1[3]~10_combout\ $ (\gen_4x:1:u_key|k3_out[1]~66_combout\ $ (reg_k1(1) $ (\gen_4x:1:u_key|k3_out[0]~61_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_key|rot1[3]~10_combout\,
	datab => \gen_4x:1:u_key|k3_out[1]~66_combout\,
	datac => reg_k1(1),
	datad => \gen_4x:1:u_key|k3_out[0]~61_combout\,
	combout => \gen_4x:1:u_key|k3_out[1]~67_combout\);

-- Location: FF_X23_Y25_N7
\reg_k1[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out[1]~67_combout\,
	asdata => \key_in[1]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(1));

-- Location: LCCOMB_X25_Y24_N6
\gen_4x:0:u_key|rot1[0]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[0]~13_combout\ = reg_k1(1) $ (reg_k3(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(1),
	datad => reg_k3(4),
	combout => \gen_4x:0:u_key|rot1[0]~13_combout\);

-- Location: LCCOMB_X23_Y27_N22
\gen_4x:2:u_key|k3_out~113\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~113_combout\ = \gen_4x:2:u_key|k3_out~112_combout\ $ (\gen_4x:1:u_key|k3_out~84_combout\ $ (\gen_4x:0:u_key|rot1[1]~11_combout\ $ (\gen_4x:1:u_key|k3_out~57_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~112_combout\,
	datab => \gen_4x:1:u_key|k3_out~84_combout\,
	datac => \gen_4x:0:u_key|rot1[1]~11_combout\,
	datad => \gen_4x:1:u_key|k3_out~57_combout\,
	combout => \gen_4x:2:u_key|k3_out~113_combout\);

-- Location: LCCOMB_X24_Y28_N8
\gen_4x:2:u_key|k3_out~114\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~114_combout\ = reg_k3(26) $ (\gen_4x:0:u_key|rot1[0]~13_combout\ $ (reg_k2(26) $ (!\gen_4x:2:u_key|k3_out~113_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(26),
	datab => \gen_4x:0:u_key|rot1[0]~13_combout\,
	datac => reg_k2(26),
	datad => \gen_4x:2:u_key|k3_out~113_combout\,
	combout => \gen_4x:2:u_key|k3_out~114_combout\);

-- Location: FF_X24_Y28_N9
\reg_k2[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:2:u_key|k3_out~114_combout\,
	asdata => \key_in[26]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(26));

-- Location: LCCOMB_X24_Y28_N2
\gen_4x:1:u_key|k3_out~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~68_combout\ = reg_k1(29) $ (reg_k2(26) $ (reg_k0(29) $ (reg_k3(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(29),
	datab => reg_k2(26),
	datac => reg_k0(29),
	datad => reg_k3(0),
	combout => \gen_4x:1:u_key|k3_out~68_combout\);

-- Location: LCCOMB_X24_Y25_N24
\gen_4x:3:u_key|k3_out~81\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~81_combout\ = \gen_4x:3:u_key|k3_out~80_combout\ $ (reg_k2(23) $ (reg_k1(20) $ (\gen_4x:3:u_key|k3_out~77_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~80_combout\,
	datab => reg_k2(23),
	datac => reg_k1(20),
	datad => \gen_4x:3:u_key|k3_out~77_combout\,
	combout => \gen_4x:3:u_key|k3_out~81_combout\);

-- Location: LCCOMB_X24_Y25_N28
\gen_4x:3:u_key|k3_out~82\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~82_combout\ = \gen_4x:2:u_key|k3_out~106_combout\ $ (\gen_4x:1:u_key|k3_out~68_combout\ $ (!\gen_4x:3:u_key|k3_out~81_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~106_combout\,
	datab => \gen_4x:1:u_key|k3_out~68_combout\,
	datad => \gen_4x:3:u_key|k3_out~81_combout\,
	combout => \gen_4x:3:u_key|k3_out~82_combout\);

-- Location: FF_X24_Y25_N29
\reg_k3[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_key|k3_out~82_combout\,
	asdata => \key_in[20]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(20));

-- Location: LCCOMB_X26_Y29_N16
\gen_4x:1:u_key|k3_out~99\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~99_combout\ = \gen_4x:1:u_key|k3_out~91_combout\ $ (\gen_4x:0:u_key|rot1[14]~27_combout\ $ (reg_k1(12) $ (\gen_4x:1:u_key|k3_out~98_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~91_combout\,
	datab => \gen_4x:0:u_key|rot1[14]~27_combout\,
	datac => reg_k1(12),
	datad => \gen_4x:1:u_key|k3_out~98_combout\,
	combout => \gen_4x:1:u_key|k3_out~99_combout\);

-- Location: LCCOMB_X28_Y28_N8
\gen_4x:1:u_key|k3_out~134\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~134_combout\ = reg_k1(17) $ (reg_k3(20) $ (!\gen_4x:1:u_key|k3_out~99_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(17),
	datab => reg_k3(20),
	datad => \gen_4x:1:u_key|k3_out~99_combout\,
	combout => \gen_4x:1:u_key|k3_out~134_combout\);

-- Location: FF_X28_Y28_N9
\reg_k1[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~134_combout\,
	asdata => \key_in[12]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(12));

-- Location: LCCOMB_X27_Y27_N24
\gen_4x:3:u_key|k3_out~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~47_combout\ = reg_k0(11) $ (reg_k0(10) $ (reg_k1(10) $ (reg_k3(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(11),
	datab => reg_k0(10),
	datac => reg_k1(10),
	datad => reg_k3(10),
	combout => \gen_4x:3:u_key|k3_out~47_combout\);

-- Location: LCCOMB_X32_Y25_N28
\gen_4x:3:u_key|k3_out~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~45_combout\ = reg_k1(18) $ (reg_k1(23) $ (reg_k3(26)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k1(18),
	datac => reg_k1(23),
	datad => reg_k3(26),
	combout => \gen_4x:3:u_key|k3_out~45_combout\);

-- Location: LCCOMB_X25_Y25_N28
\gen_4x:3:u_key|k3_out~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~46_combout\ = \gen_4x:2:u_key|k3_out~72_combout\ $ (\gen_4x:3:u_key|k3_out~45_combout\ $ (\gen_4x:1:u_key|k3_out~111_combout\ $ (\gen_4x:1:u_key|k3_out~107_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_key|k3_out~72_combout\,
	datab => \gen_4x:3:u_key|k3_out~45_combout\,
	datac => \gen_4x:1:u_key|k3_out~111_combout\,
	datad => \gen_4x:1:u_key|k3_out~107_combout\,
	combout => \gen_4x:3:u_key|k3_out~46_combout\);

-- Location: LCCOMB_X26_Y25_N0
\gen_4x:3:u_key|k3_out~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~48_combout\ = reg_k2(14) $ (reg_k1(12) $ (\gen_4x:3:u_key|k3_out~47_combout\ $ (!\gen_4x:3:u_key|k3_out~46_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(14),
	datab => reg_k1(12),
	datac => \gen_4x:3:u_key|k3_out~47_combout\,
	datad => \gen_4x:3:u_key|k3_out~46_combout\,
	combout => \gen_4x:3:u_key|k3_out~48_combout\);

-- Location: LCCOMB_X26_Y23_N18
\reg_k3[10]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[10]~feeder_combout\ = \gen_4x:3:u_key|k3_out~48_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~48_combout\,
	combout => \reg_k3[10]~feeder_combout\);

-- Location: FF_X26_Y23_N19
\reg_k3[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[10]~feeder_combout\,
	asdata => \key_in[10]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(10));

-- Location: LCCOMB_X23_Y25_N12
\gen_4x:0:u_key|rot1[6]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[6]~0_combout\ = reg_k3(10) $ (reg_k1(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(10),
	datad => reg_k1(7),
	combout => \gen_4x:0:u_key|rot1[6]~0_combout\);

-- Location: LCCOMB_X23_Y26_N20
\gen_4x:1:u_key|k3_out~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~72_combout\ = reg_k2(5) $ (reg_k1(9) $ (reg_k0(8) $ (reg_k3(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(5),
	datab => reg_k1(9),
	datac => reg_k0(8),
	datad => reg_k3(12),
	combout => \gen_4x:1:u_key|k3_out~72_combout\);

-- Location: LCCOMB_X28_Y28_N20
\gen_4x:1:u_key|k3_out~85\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~85_combout\ = \gen_4x:1:u_key|k3_out~65_combout\ $ (\gen_4x:0:u_key|rot1[6]~0_combout\ $ (reg_k1(4) $ (!\gen_4x:1:u_key|k3_out~72_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~65_combout\,
	datab => \gen_4x:0:u_key|rot1[6]~0_combout\,
	datac => reg_k1(4),
	datad => \gen_4x:1:u_key|k3_out~72_combout\,
	combout => \gen_4x:1:u_key|k3_out~85_combout\);

-- Location: FF_X28_Y28_N21
\reg_k1[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~85_combout\,
	asdata => \key_in[4]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(4));

-- Location: LCCOMB_X26_Y26_N10
\gen_4x:1:u_key|k3_out~127\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~127_combout\ = reg_k3(7) $ (reg_k1(4) $ (\gen_4x:1:u_key|k3_out[0]~56_combout\ $ (!\gen_4x:1:u_key|k3_out~126_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(7),
	datab => reg_k1(4),
	datac => \gen_4x:1:u_key|k3_out[0]~56_combout\,
	datad => \gen_4x:1:u_key|k3_out~126_combout\,
	combout => \gen_4x:1:u_key|k3_out~127_combout\);

-- Location: LCCOMB_X24_Y24_N12
\reg_k1[31]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k1[31]~feeder_combout\ = \gen_4x:1:u_key|k3_out~127_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:1:u_key|k3_out~127_combout\,
	combout => \reg_k1[31]~feeder_combout\);

-- Location: FF_X24_Y24_N13
\reg_k1[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k1[31]~feeder_combout\,
	asdata => \key_in[31]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(31));

-- Location: LCCOMB_X24_Y28_N22
\gen_4x:0:u_key|rot1[30]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[30]~9_combout\ = reg_k1(31) $ (reg_k3(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(31),
	datad => reg_k3(2),
	combout => \gen_4x:0:u_key|rot1[30]~9_combout\);

-- Location: LCCOMB_X28_Y29_N12
\gen_4x:0:u_key|k3_out~109\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~109_combout\ = reg_k3(1) $ (reg_k1(30) $ (reg_k0(30) $ (!\gen_4x:0:u_key|rot1[30]~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(1),
	datab => reg_k1(30),
	datac => reg_k0(30),
	datad => \gen_4x:0:u_key|rot1[30]~9_combout\,
	combout => \gen_4x:0:u_key|k3_out~109_combout\);

-- Location: FF_X28_Y29_N13
\reg_k0[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~109_combout\,
	asdata => \key_in[30]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(30));

-- Location: LCCOMB_X24_Y25_N0
\gen_4x:1:u_key|k3_out~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~69_combout\ = reg_k0(30) $ (reg_k2(27))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k0(30),
	datad => reg_k2(27),
	combout => \gen_4x:1:u_key|k3_out~69_combout\);

-- Location: LCCOMB_X23_Y25_N10
\gen_4x:1:u_key|k3_out~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~75_combout\ = \gen_4x:1:u_key|k3_out~74_combout\ $ (\gen_4x:1:u_key|k3_out~69_combout\ $ (reg_k1(27) $ (!\gen_4x:0:u_key|rot1[29]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~74_combout\,
	datab => \gen_4x:1:u_key|k3_out~69_combout\,
	datac => reg_k1(27),
	datad => \gen_4x:0:u_key|rot1[29]~8_combout\,
	combout => \gen_4x:1:u_key|k3_out~75_combout\);

-- Location: FF_X23_Y25_N11
\reg_k1[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~75_combout\,
	asdata => \key_in[27]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(27));

-- Location: LCCOMB_X24_Y25_N26
\gen_4x:1:u_key|k3_out~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~54_combout\ = reg_k2(24) $ (reg_k1(27) $ (reg_k0(27) $ (reg_k3(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(24),
	datab => reg_k1(27),
	datac => reg_k0(27),
	datad => reg_k3(30),
	combout => \gen_4x:1:u_key|k3_out~54_combout\);

-- Location: LCCOMB_X24_Y26_N8
\gen_4x:1:u_key|k3_out~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~55_combout\ = \gen_4x:1:u_key|k3_out~53_combout\ $ (reg_k1(24) $ (!\gen_4x:1:u_key|k3_out~54_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~53_combout\,
	datac => reg_k1(24),
	datad => \gen_4x:1:u_key|k3_out~54_combout\,
	combout => \gen_4x:1:u_key|k3_out~55_combout\);

-- Location: FF_X24_Y26_N9
\reg_k1[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~55_combout\,
	asdata => \key_in[24]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(24));

-- Location: LCCOMB_X25_Y27_N14
\gen_4x:2:u_key|k3_out~95\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~95_combout\ = reg_k2(20) $ (reg_k1(24) $ (\gen_4x:1:u_key|k3_out~53_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(20),
	datac => reg_k1(24),
	datad => \gen_4x:1:u_key|k3_out~53_combout\,
	combout => \gen_4x:2:u_key|k3_out~95_combout\);

-- Location: LCCOMB_X25_Y27_N10
\gen_4x:3:u_key|k3_out~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~68_combout\ = reg_k1(18) $ (reg_k1(16) $ (\gen_4x:0:u_key|rot1[24]~15_combout\ $ (reg_k0(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(18),
	datab => reg_k1(16),
	datac => \gen_4x:0:u_key|rot1[24]~15_combout\,
	datad => reg_k0(17),
	combout => \gen_4x:3:u_key|k3_out~68_combout\);

-- Location: LCCOMB_X25_Y27_N8
\gen_4x:3:u_key|k3_out~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~69_combout\ = \gen_4x:3:u_key|k3_out~67_combout\ $ (\gen_4x:2:u_key|k3_out~95_combout\ $ (\gen_4x:3:u_key|k3_out~64_combout\ $ (!\gen_4x:3:u_key|k3_out~68_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_key|k3_out~67_combout\,
	datab => \gen_4x:2:u_key|k3_out~95_combout\,
	datac => \gen_4x:3:u_key|k3_out~64_combout\,
	datad => \gen_4x:3:u_key|k3_out~68_combout\,
	combout => \gen_4x:3:u_key|k3_out~69_combout\);

-- Location: LCCOMB_X25_Y25_N16
\reg_k3[16]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[16]~feeder_combout\ = \gen_4x:3:u_key|k3_out~69_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~69_combout\,
	combout => \reg_k3[16]~feeder_combout\);

-- Location: FF_X25_Y25_N17
\reg_k3[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[16]~feeder_combout\,
	asdata => \key_in[16]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(16));

-- Location: LCCOMB_X25_Y25_N26
\gen_4x:1:u_key|k3_out~92\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~92_combout\ = reg_k1(13) $ (reg_k3(16) $ (reg_k2(9) $ (reg_k0(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(13),
	datab => reg_k3(16),
	datac => reg_k2(9),
	datad => reg_k0(12),
	combout => \gen_4x:1:u_key|k3_out~92_combout\);

-- Location: LCCOMB_X26_Y24_N22
\gen_4x:1:u_key|k3_out~93\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~93_combout\ = \gen_4x:1:u_key|k3_out~76_combout\ $ (reg_k1(8) $ (!\gen_4x:1:u_key|k3_out~92_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~76_combout\,
	datac => reg_k1(8),
	datad => \gen_4x:1:u_key|k3_out~92_combout\,
	combout => \gen_4x:1:u_key|k3_out~93_combout\);

-- Location: FF_X26_Y24_N23
\reg_k1[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~93_combout\,
	asdata => \key_in[8]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(8));

-- Location: LCCOMB_X25_Y28_N20
\gen_4x:3:u_key|k3_out~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~34_combout\ = reg_k1(6) $ (reg_k3(6) $ (reg_k1(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(6),
	datac => reg_k3(6),
	datad => reg_k1(8),
	combout => \gen_4x:3:u_key|k3_out~34_combout\);

-- Location: LCCOMB_X25_Y28_N26
\gen_4x:1:u_key|k3_out~140\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~140_combout\ = reg_k3(22) $ (reg_k1(14) $ (reg_k1(19) $ (\gen_4x:1:u_key|k3_out~102_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(22),
	datab => reg_k1(14),
	datac => reg_k1(19),
	datad => \gen_4x:1:u_key|k3_out~102_combout\,
	combout => \gen_4x:1:u_key|k3_out~140_combout\);

-- Location: LCCOMB_X25_Y24_N24
\gen_4x:3:u_key|k3_out~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~33_combout\ = reg_k0(7) $ (reg_k0(6) $ (reg_k2(10) $ (reg_k2(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(7),
	datab => reg_k0(6),
	datac => reg_k2(10),
	datad => reg_k2(9),
	combout => \gen_4x:3:u_key|k3_out~33_combout\);

-- Location: LCCOMB_X25_Y28_N6
\gen_4x:3:u_key|k3_out~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_key|k3_out~35_combout\ = \gen_4x:1:u_key|k3_out~99_combout\ $ (\gen_4x:3:u_key|k3_out~34_combout\ $ (\gen_4x:1:u_key|k3_out~140_combout\ $ (!\gen_4x:3:u_key|k3_out~33_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~99_combout\,
	datab => \gen_4x:3:u_key|k3_out~34_combout\,
	datac => \gen_4x:1:u_key|k3_out~140_combout\,
	datad => \gen_4x:3:u_key|k3_out~33_combout\,
	combout => \gen_4x:3:u_key|k3_out~35_combout\);

-- Location: LCCOMB_X25_Y28_N8
\reg_k3[6]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k3[6]~feeder_combout\ = \gen_4x:3:u_key|k3_out~35_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_key|k3_out~35_combout\,
	combout => \reg_k3[6]~feeder_combout\);

-- Location: FF_X25_Y28_N9
\reg_k3[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k3[6]~feeder_combout\,
	asdata => \key_in[6]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k3[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k3(6));

-- Location: LCCOMB_X25_Y28_N4
\gen_4x:0:u_key|rot1[2]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|rot1[2]~12_combout\ = reg_k1(3) $ (reg_k3(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(3),
	datac => reg_k3(6),
	combout => \gen_4x:0:u_key|rot1[2]~12_combout\);

-- Location: LCCOMB_X24_Y24_N30
\gen_4x:1:u_key|k3_out~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_key|k3_out~59_combout\ = \gen_4x:1:u_key|k3_out~58_combout\ $ (\gen_4x:0:u_key|rot1[2]~12_combout\ $ (reg_k1(30) $ (\gen_4x:1:u_key|k3_out~57_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_key|k3_out~58_combout\,
	datab => \gen_4x:0:u_key|rot1[2]~12_combout\,
	datac => reg_k1(30),
	datad => \gen_4x:1:u_key|k3_out~57_combout\,
	combout => \gen_4x:1:u_key|k3_out~59_combout\);

-- Location: FF_X24_Y24_N31
\reg_k1[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:1:u_key|k3_out~59_combout\,
	asdata => \key_in[30]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k1[30]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k1(30));

-- Location: LCCOMB_X28_Y23_N6
\gen_4x:2:u_round|x_out[17]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[17]~48_combout\ = \gen_4x:0:u_round|x_out[13]~37_combout\ $ (reg_x(11) $ (reg_k1(15) $ (reg_k2(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[13]~37_combout\,
	datab => reg_x(11),
	datac => reg_k1(15),
	datad => reg_k2(17),
	combout => \gen_4x:2:u_round|x_out[17]~48_combout\);

-- Location: IOIBUF_X51_Y34_N15
\plaintext[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(3),
	o => \plaintext[3]~input_o\);

-- Location: LCCOMB_X29_Y23_N20
\gen_4x:0:u_key|k3_out[1]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out\(1) = reg_k3(5) $ (reg_k1(2) $ (reg_k0(1) $ (\gen_4x:0:u_key|rot1[0]~13_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(5),
	datab => reg_k1(2),
	datac => reg_k0(1),
	datad => \gen_4x:0:u_key|rot1[0]~13_combout\,
	combout => \gen_4x:0:u_key|k3_out\(1));

-- Location: FF_X29_Y23_N21
\reg_k0[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out\(1),
	asdata => \key_in[1]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(1));

-- Location: IOIBUF_X27_Y0_N1
\plaintext[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(1),
	o => \plaintext[1]~input_o\);

-- Location: LCCOMB_X29_Y28_N20
\gen_4x:0:u_round|x_out[30]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[30]~4_combout\ = reg_y(30) $ (reg_k0(30) $ (((reg_x(29) & reg_x(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_y(30),
	datab => reg_k0(30),
	datac => reg_x(29),
	datad => reg_x(22),
	combout => \gen_4x:0:u_round|x_out[30]~4_combout\);

-- Location: LCCOMB_X29_Y28_N0
\gen_4x:0:u_round|x_out[30]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[30]~6_combout\ = reg_x(28) $ (\gen_4x:0:u_round|x_out[30]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(28),
	datad => \gen_4x:0:u_round|x_out[30]~4_combout\,
	combout => \gen_4x:0:u_round|x_out[30]~6_combout\);

-- Location: LCCOMB_X29_Y28_N28
\gen_4x:3:u_round|x_out[31]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[31]~4_combout\ = reg_k1(31) $ (((\gen_4x:0:u_round|x_out[30]~6_combout\ & (reg_x(21) $ (\gen_4x:0:u_round|x_out[23]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010011001101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(31),
	datab => \gen_4x:0:u_round|x_out[30]~6_combout\,
	datac => reg_x(21),
	datad => \gen_4x:0:u_round|x_out[23]~0_combout\,
	combout => \gen_4x:3:u_round|x_out[31]~4_combout\);

-- Location: LCCOMB_X29_Y28_N22
\gen_4x:2:u_round|x_out[1]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[1]~11_combout\ = \gen_4x:0:u_round|x_out[29]~5_combout\ $ (reg_k2(1) $ (reg_x(27) $ (\gen_4x:3:u_round|x_out[31]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[29]~5_combout\,
	datab => reg_k2(1),
	datac => reg_x(27),
	datad => \gen_4x:3:u_round|x_out[31]~4_combout\,
	combout => \gen_4x:2:u_round|x_out[1]~11_combout\);

-- Location: LCCOMB_X29_Y28_N24
\gen_4x:2:u_round|x_out[1]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[1]~12_combout\ = \gen_4x:0:u_round|x_out[1]~12_combout\ $ (\gen_4x:2:u_round|x_out[1]~11_combout\ $ (((\gen_4x:1:u_round|x_out\(25) & \gen_4x:1:u_round|x_out\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(25),
	datab => \gen_4x:0:u_round|x_out[1]~12_combout\,
	datac => \gen_4x:2:u_round|x_out[1]~11_combout\,
	datad => \gen_4x:1:u_round|x_out\(0),
	combout => \gen_4x:2:u_round|x_out[1]~12_combout\);

-- Location: LCCOMB_X29_Y23_N18
\reg_y~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~1_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[1]~12_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datac => \plaintext[1]~input_o\,
	datad => \gen_4x:2:u_round|x_out[1]~12_combout\,
	combout => \reg_y~1_combout\);

-- Location: FF_X29_Y23_N19
\reg_y[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~1_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(1));

-- Location: LCCOMB_X29_Y23_N6
\gen_4x:0:u_round|x_out[1]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[1]~12_combout\ = reg_k0(1) $ (reg_y(1) $ (((reg_x(0) & reg_x(25)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(0),
	datab => reg_k0(1),
	datac => reg_x(25),
	datad => reg_y(1),
	combout => \gen_4x:0:u_round|x_out[1]~12_combout\);

-- Location: IOIBUF_X53_Y11_N1
\plaintext[26]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(26),
	o => \plaintext[26]~input_o\);

-- Location: IOIBUF_X0_Y25_N8
\plaintext[16]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(16),
	o => \plaintext[16]~input_o\);

-- Location: LCCOMB_X28_Y26_N24
\gen_4x:0:u_round|x_out[0]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[0]~17_combout\ = reg_x(30) $ (\gen_4x:2:u_round|x_out[0]~9_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(30),
	datad => \gen_4x:2:u_round|x_out[0]~9_combout\,
	combout => \gen_4x:0:u_round|x_out[0]~17_combout\);

-- Location: LCCOMB_X27_Y23_N6
\gen_4x:2:u_round|x_out[4]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[4]~18_combout\ = reg_k2(4) $ (reg_k1(2) $ (\gen_4x:1:u_round|f_out~5_combout\ $ (\gen_4x:0:u_round|x_out[0]~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(4),
	datab => reg_k1(2),
	datac => \gen_4x:1:u_round|f_out~5_combout\,
	datad => \gen_4x:0:u_round|x_out[0]~17_combout\,
	combout => \gen_4x:2:u_round|x_out[4]~18_combout\);

-- Location: IOIBUF_X0_Y8_N15
\plaintext[20]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(20),
	o => \plaintext[20]~input_o\);

-- Location: IOIBUF_X16_Y0_N15
\plaintext[10]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(10),
	o => \plaintext[10]~input_o\);

-- Location: LCCOMB_X29_Y27_N8
\gen_4x:2:u_round|x_out[10]~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[10]~33_combout\ = \gen_4x:0:u_round|x_out[6]~31_combout\ $ (reg_k2(10) $ (reg_k1(8) $ (\gen_4x:1:u_round|f_out~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[6]~31_combout\,
	datab => reg_k2(10),
	datac => reg_k1(8),
	datad => \gen_4x:1:u_round|f_out~10_combout\,
	combout => \gen_4x:2:u_round|x_out[10]~33_combout\);

-- Location: LCCOMB_X29_Y27_N22
\gen_4x:2:u_round|x_out[10]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[10]~34_combout\ = \gen_4x:0:u_round|x_out[10]~34_combout\ $ (\gen_4x:2:u_round|x_out[10]~33_combout\ $ (((\gen_4x:1:u_round|x_out\(9) & \gen_4x:1:u_round|x_out\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[10]~34_combout\,
	datab => \gen_4x:2:u_round|x_out[10]~33_combout\,
	datac => \gen_4x:1:u_round|x_out\(9),
	datad => \gen_4x:1:u_round|x_out\(2),
	combout => \gen_4x:2:u_round|x_out[10]~34_combout\);

-- Location: LCCOMB_X27_Y27_N0
\reg_y~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~10_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[10]~34_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[10]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ctrl|state.INICIO~q\,
	datac => \plaintext[10]~input_o\,
	datad => \gen_4x:2:u_round|x_out[10]~34_combout\,
	combout => \reg_y~10_combout\);

-- Location: FF_X27_Y27_N1
\reg_y[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~10_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(10));

-- Location: LCCOMB_X27_Y27_N10
\gen_4x:0:u_round|x_out[10]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[10]~34_combout\ = reg_y(10) $ (reg_k0(10) $ (((reg_x(2) & reg_x(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(2),
	datab => reg_y(10),
	datac => reg_k0(10),
	datad => reg_x(9),
	combout => \gen_4x:0:u_round|x_out[10]~34_combout\);

-- Location: IOIBUF_X53_Y16_N8
\plaintext[27]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(27),
	o => \plaintext[27]~input_o\);

-- Location: LCCOMB_X30_Y23_N18
\reg_y~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~27_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[27]~70_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[27]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datab => \plaintext[27]~input_o\,
	datac => \gen_4x:2:u_round|x_out[27]~70_combout\,
	combout => \reg_y~27_combout\);

-- Location: FF_X30_Y23_N19
\reg_y[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~27_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(27));

-- Location: IOIBUF_X49_Y34_N8
\plaintext[11]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(11),
	o => \plaintext[11]~input_o\);

-- Location: LCCOMB_X30_Y24_N2
\reg_y~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~11_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[11]~36_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[11]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datac => \plaintext[11]~input_o\,
	datad => \gen_4x:2:u_round|x_out[11]~36_combout\,
	combout => \reg_y~11_combout\);

-- Location: FF_X30_Y24_N3
\reg_y[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~11_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(11));

-- Location: LCCOMB_X30_Y24_N20
\gen_4x:0:u_round|x_out[11]~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[11]~35_combout\ = reg_y(11) $ (reg_k0(11) $ (((reg_x(10) & reg_x(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(10),
	datab => reg_y(11),
	datac => reg_x(3),
	datad => reg_k0(11),
	combout => \gen_4x:0:u_round|x_out[11]~35_combout\);

-- Location: LCCOMB_X27_Y25_N16
\gen_4x:2:u_key|k3_out~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~63_combout\ = reg_k2(16) $ (reg_k3(23) $ (reg_k0(19) $ (reg_k1(20))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(16),
	datab => reg_k3(23),
	datac => reg_k0(19),
	datad => reg_k1(20),
	combout => \gen_4x:2:u_key|k3_out~63_combout\);

-- Location: LCCOMB_X26_Y23_N26
\gen_4x:2:u_key|k3_out~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~64_combout\ = reg_k1(14) $ (reg_k2(11) $ (reg_k3(20) $ (reg_k1(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(14),
	datab => reg_k2(11),
	datac => reg_k3(20),
	datad => reg_k1(17),
	combout => \gen_4x:2:u_key|k3_out~64_combout\);

-- Location: LCCOMB_X26_Y24_N18
\gen_4x:2:u_key|k3_out~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~65_combout\ = reg_k3(12) $ (\gen_4x:0:u_key|rot1[18]~19_combout\ $ (reg_k3(11) $ (\gen_4x:2:u_key|k3_out~64_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(12),
	datab => \gen_4x:0:u_key|rot1[18]~19_combout\,
	datac => reg_k3(11),
	datad => \gen_4x:2:u_key|k3_out~64_combout\,
	combout => \gen_4x:2:u_key|k3_out~65_combout\);

-- Location: LCCOMB_X27_Y25_N10
\gen_4x:2:u_key|k3_out~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_key|k3_out~66_combout\ = reg_k1(15) $ (\gen_4x:2:u_key|k3_out~63_combout\ $ (\gen_4x:2:u_key|k3_out~57_combout\ $ (!\gen_4x:2:u_key|k3_out~65_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(15),
	datab => \gen_4x:2:u_key|k3_out~63_combout\,
	datac => \gen_4x:2:u_key|k3_out~57_combout\,
	datad => \gen_4x:2:u_key|k3_out~65_combout\,
	combout => \gen_4x:2:u_key|k3_out~66_combout\);

-- Location: LCCOMB_X26_Y23_N8
\reg_k2[11]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_k2[11]~feeder_combout\ = \gen_4x:2:u_key|k3_out~66_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:2:u_key|k3_out~66_combout\,
	combout => \reg_k2[11]~feeder_combout\);

-- Location: FF_X26_Y23_N9
\reg_k2[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_k2[11]~feeder_combout\,
	asdata => \key_in[11]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k2[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k2(11));

-- Location: IOIBUF_X0_Y11_N8
\plaintext[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(7),
	o => \plaintext[7]~input_o\);

-- Location: LCCOMB_X28_Y25_N8
\reg_y~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~7_combout\ = (\u_ctrl|state.INICIO~q\ & (\gen_4x:2:u_round|x_out[7]~28_combout\ $ ((\gen_4x:0:u_round|x_out[7]~29_combout\)))) # (!\u_ctrl|state.INICIO~q\ & (((\plaintext[7]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101101001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[7]~28_combout\,
	datab => \u_ctrl|state.INICIO~q\,
	datac => \gen_4x:0:u_round|x_out[7]~29_combout\,
	datad => \plaintext[7]~input_o\,
	combout => \reg_y~7_combout\);

-- Location: FF_X28_Y25_N9
\reg_y[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~7_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(7));

-- Location: LCCOMB_X30_Y28_N28
\gen_4x:1:u_round|x_out[2]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out[2]~7_combout\ = reg_x(2) $ (reg_k1(2) $ (\gen_4x:1:u_round|f_out~5_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(2),
	datac => reg_k1(2),
	datad => \gen_4x:1:u_round|f_out~5_combout\,
	combout => \gen_4x:1:u_round|x_out[2]~7_combout\);

-- Location: LCCOMB_X30_Y25_N28
\gen_4x:2:u_round|x_out[0]~80\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[0]~80_combout\ = reg_k1(30) $ (\gen_4x:1:u_round|f_out~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(30),
	datad => \gen_4x:1:u_round|f_out~1_combout\,
	combout => \gen_4x:2:u_round|x_out[0]~80_combout\);

-- Location: LCCOMB_X29_Y25_N24
\gen_4x:1:u_round|x_out[24]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out[24]~1_combout\ = \gen_4x:0:u_round|x_out[22]~3_combout\ $ (reg_x(20) $ (reg_x(24)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[22]~3_combout\,
	datab => reg_x(20),
	datad => reg_x(24),
	combout => \gen_4x:1:u_round|x_out[24]~1_combout\);

-- Location: LCCOMB_X31_Y23_N16
\gen_4x:2:u_round|x_out[9]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[9]~32_combout\ = \gen_4x:2:u_round|x_out[9]~31_combout\ $ (\gen_4x:0:u_round|x_out[9]~32_combout\ $ (((\gen_4x:1:u_round|x_out\(8) & \gen_4x:1:u_round|x_out\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[9]~31_combout\,
	datab => \gen_4x:0:u_round|x_out[9]~32_combout\,
	datac => \gen_4x:1:u_round|x_out\(8),
	datad => \gen_4x:1:u_round|x_out\(1),
	combout => \gen_4x:2:u_round|x_out[9]~32_combout\);

-- Location: LCCOMB_X31_Y23_N18
\reg_y~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~9_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[9]~32_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[9]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[9]~input_o\,
	datab => \u_ctrl|state.INICIO~q\,
	datad => \gen_4x:2:u_round|x_out[9]~32_combout\,
	combout => \reg_y~9_combout\);

-- Location: FF_X31_Y23_N19
\reg_y[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~9_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(9));

-- Location: LCCOMB_X31_Y25_N28
\gen_4x:0:u_round|x_out[9]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[9]~32_combout\ = reg_k0(9) $ (reg_y(9) $ (((reg_x(8) & reg_x(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(9),
	datab => reg_x(8),
	datac => reg_y(9),
	datad => reg_x(1),
	combout => \gen_4x:0:u_round|x_out[9]~32_combout\);

-- Location: LCCOMB_X31_Y25_N18
\gen_4x:1:u_round|f_out~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~16_combout\ = (reg_x(14) & (!\gen_4x:0:u_round|x_out[16]~1_combout\ & (reg_x(7) $ (\gen_4x:0:u_round|x_out[9]~32_combout\)))) # (!reg_x(14) & (\gen_4x:0:u_round|x_out[16]~1_combout\ & (reg_x(7) $ 
-- (\gen_4x:0:u_round|x_out[9]~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(14),
	datab => \gen_4x:0:u_round|x_out[16]~1_combout\,
	datac => reg_x(7),
	datad => \gen_4x:0:u_round|x_out[9]~32_combout\,
	combout => \gen_4x:1:u_round|f_out~16_combout\);

-- Location: LCCOMB_X31_Y24_N0
\gen_4x:3:u_round|x_out[17]~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[17]~61_combout\ = \gen_4x:3:u_round|x_out[17]~60_combout\ $ (reg_x(17) $ (\gen_4x:1:u_round|f_out~16_combout\ $ (reg_k1(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[17]~60_combout\,
	datab => reg_x(17),
	datac => \gen_4x:1:u_round|f_out~16_combout\,
	datad => reg_k1(17),
	combout => \gen_4x:3:u_round|x_out[17]~61_combout\);

-- Location: LCCOMB_X30_Y24_N6
\gen_4x:1:u_round|f_out~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~12_combout\ = (reg_x(9) & (!\gen_4x:0:u_round|x_out[11]~35_combout\ & (reg_x(2) $ (\gen_4x:0:u_round|x_out[4]~24_combout\)))) # (!reg_x(9) & (\gen_4x:0:u_round|x_out[11]~35_combout\ & (reg_x(2) $ 
-- (\gen_4x:0:u_round|x_out[4]~24_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(9),
	datab => reg_x(2),
	datac => \gen_4x:0:u_round|x_out[4]~24_combout\,
	datad => \gen_4x:0:u_round|x_out[11]~35_combout\,
	combout => \gen_4x:1:u_round|f_out~12_combout\);

-- Location: LCCOMB_X30_Y24_N4
\gen_4x:3:u_round|x_out[12]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[12]~12_combout\ = reg_k1(12) $ (\gen_4x:1:u_round|f_out~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(12),
	datad => \gen_4x:1:u_round|f_out~12_combout\,
	combout => \gen_4x:3:u_round|x_out[12]~12_combout\);

-- Location: LCCOMB_X30_Y24_N10
\gen_4x:1:u_round|x_out[12]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(12) = reg_x(8) $ (reg_x(12) $ (\gen_4x:3:u_round|x_out[12]~12_combout\ $ (\gen_4x:0:u_round|x_out[10]~34_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(8),
	datab => reg_x(12),
	datac => \gen_4x:3:u_round|x_out[12]~12_combout\,
	datad => \gen_4x:0:u_round|x_out[10]~34_combout\,
	combout => \gen_4x:1:u_round|x_out\(12));

-- Location: LCCOMB_X31_Y27_N6
\gen_4x:3:u_round|x_out[11]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[11]~11_combout\ = reg_k1(11) $ (((\gen_4x:0:u_round|x_out[3]~26_combout\ & (reg_x(8) $ (\gen_4x:0:u_round|x_out[10]~34_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(8),
	datab => reg_k1(11),
	datac => \gen_4x:0:u_round|x_out[10]~34_combout\,
	datad => \gen_4x:0:u_round|x_out[3]~26_combout\,
	combout => \gen_4x:3:u_round|x_out[11]~11_combout\);

-- Location: LCCOMB_X31_Y27_N30
\gen_4x:2:u_round|x_out[13]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[13]~39_combout\ = reg_k2(13) $ (reg_x(7) $ (\gen_4x:0:u_round|x_out[9]~32_combout\ $ (\gen_4x:3:u_round|x_out[11]~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(13),
	datab => reg_x(7),
	datac => \gen_4x:0:u_round|x_out[9]~32_combout\,
	datad => \gen_4x:3:u_round|x_out[11]~11_combout\,
	combout => \gen_4x:2:u_round|x_out[13]~39_combout\);

-- Location: LCCOMB_X31_Y27_N16
\gen_4x:1:u_round|x_out[10]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out[10]~8_combout\ = reg_x(10) $ (reg_k1(10))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_x(10),
	datad => reg_k1(10),
	combout => \gen_4x:1:u_round|x_out[10]~8_combout\);

-- Location: IOIBUF_X53_Y8_N8
\plaintext[31]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(31),
	o => \plaintext[31]~input_o\);

-- Location: LCCOMB_X30_Y25_N30
\reg_y~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~31_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[31]~78_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[31]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datab => \plaintext[31]~input_o\,
	datad => \gen_4x:2:u_round|x_out[31]~78_combout\,
	combout => \reg_y~31_combout\);

-- Location: FF_X30_Y25_N31
\reg_y[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~31_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(31));

-- Location: LCCOMB_X30_Y25_N20
\gen_4x:3:u_round|x_out[30]~97\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[30]~97_combout\ = reg_x(30) $ (reg_x(26) $ (reg_k3(30) $ (\gen_4x:2:u_round|x_out[0]~80_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(30),
	datab => reg_x(26),
	datac => reg_k3(30),
	datad => \gen_4x:2:u_round|x_out[0]~80_combout\,
	combout => \gen_4x:3:u_round|x_out[30]~97_combout\);

-- Location: LCCOMB_X28_Y24_N18
\gen_4x:3:u_round|x_out[30]~98\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[30]~98_combout\ = \gen_4x:2:u_round|x_out[28]~96_combout\ $ (\gen_4x:3:u_round|x_out[30]~97_combout\ $ (((\gen_4x:2:u_round|x_out[29]~74_combout\ & \gen_4x:2:u_round|x_out[22]~59_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[28]~96_combout\,
	datab => \gen_4x:3:u_round|x_out[30]~97_combout\,
	datac => \gen_4x:2:u_round|x_out[29]~74_combout\,
	datad => \gen_4x:2:u_round|x_out[22]~59_combout\,
	combout => \gen_4x:3:u_round|x_out[30]~98_combout\);

-- Location: LCCOMB_X28_Y24_N22
\reg_x[30]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[30]~feeder_combout\ = \gen_4x:3:u_round|x_out[30]~98_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[30]~98_combout\,
	combout => \reg_x[30]~feeder_combout\);

-- Location: IOIBUF_X40_Y0_N8
\plaintext[62]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(62),
	o => \plaintext[62]~input_o\);

-- Location: FF_X28_Y24_N23
\reg_x[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[30]~feeder_combout\,
	asdata => \plaintext[62]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(30));

-- Location: LCCOMB_X30_Y26_N14
\gen_4x:0:u_round|x_out[31]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[31]~8_combout\ = reg_y(31) $ (reg_k0(31) $ (((reg_x(23) & reg_x(30)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(23),
	datab => reg_y(31),
	datac => reg_x(30),
	datad => reg_k0(31),
	combout => \gen_4x:0:u_round|x_out[31]~8_combout\);

-- Location: IOIBUF_X53_Y15_N8
\plaintext[24]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(24),
	o => \plaintext[24]~input_o\);

-- Location: LCCOMB_X31_Y24_N20
\gen_4x:2:u_round|x_out[15]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[15]~43_combout\ = \gen_4x:0:u_round|x_out[11]~35_combout\ $ (reg_k2(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:0:u_round|x_out[11]~35_combout\,
	datad => reg_k2(15),
	combout => \gen_4x:2:u_round|x_out[15]~43_combout\);

-- Location: LCCOMB_X31_Y27_N20
\gen_4x:1:u_round|x_out[10]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(10) = \gen_4x:0:u_round|x_out[8]~33_combout\ $ (reg_x(10) $ (reg_k1(10) $ (\gen_4x:1:u_round|f_out~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[8]~33_combout\,
	datab => reg_x(10),
	datac => reg_k1(10),
	datad => \gen_4x:1:u_round|f_out~11_combout\,
	combout => \gen_4x:1:u_round|x_out\(10));

-- Location: LCCOMB_X27_Y24_N0
\gen_4x:3:u_round|x_out[3]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[3]~5_combout\ = reg_k1(3) $ (((\gen_4x:0:u_round|x_out[27]~22_combout\ & (reg_x(0) $ (\gen_4x:0:u_round|x_out[2]~16_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011100101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[27]~22_combout\,
	datab => reg_x(0),
	datac => \gen_4x:0:u_round|x_out[2]~16_combout\,
	datad => reg_k1(3),
	combout => \gen_4x:3:u_round|x_out[3]~5_combout\);

-- Location: LCCOMB_X27_Y24_N14
\gen_4x:1:u_round|x_out[3]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(3) = reg_x(3) $ (reg_x(31) $ (\gen_4x:0:u_round|x_out[1]~12_combout\ $ (\gen_4x:3:u_round|x_out[3]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(3),
	datab => reg_x(31),
	datac => \gen_4x:0:u_round|x_out[1]~12_combout\,
	datad => \gen_4x:3:u_round|x_out[3]~5_combout\,
	combout => \gen_4x:1:u_round|x_out\(3));

-- Location: LCCOMB_X28_Y27_N24
\gen_4x:2:u_round|x_out[11]~88\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[11]~88_combout\ = \gen_4x:2:u_round|x_out[11]~35_combout\ $ (((\gen_4x:1:u_round|x_out\(10) & \gen_4x:1:u_round|x_out\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:1:u_round|x_out\(10),
	datac => \gen_4x:2:u_round|x_out[11]~35_combout\,
	datad => \gen_4x:1:u_round|x_out\(3),
	combout => \gen_4x:2:u_round|x_out[11]~88_combout\);

-- Location: LCCOMB_X29_Y26_N10
\gen_4x:0:u_round|x_out[12]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[12]~39_combout\ = reg_x(10) $ (\gen_4x:0:u_round|x_out[12]~36_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_x(10),
	datac => \gen_4x:0:u_round|x_out[12]~36_combout\,
	combout => \gen_4x:0:u_round|x_out[12]~39_combout\);

-- Location: LCCOMB_X29_Y26_N30
\gen_4x:3:u_round|x_out[13]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[13]~14_combout\ = reg_k1(13) $ (reg_x(9) $ (((\gen_4x:0:u_round|x_out[5]~28_combout\ & \gen_4x:0:u_round|x_out[12]~39_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(13),
	datab => \gen_4x:0:u_round|x_out[5]~28_combout\,
	datac => reg_x(9),
	datad => \gen_4x:0:u_round|x_out[12]~39_combout\,
	combout => \gen_4x:3:u_round|x_out[13]~14_combout\);

-- Location: LCCOMB_X28_Y27_N14
\gen_4x:3:u_round|x_out[13]~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[13]~51_combout\ = reg_x(13) $ (reg_k3(13) $ (\gen_4x:3:u_round|x_out[13]~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(13),
	datab => reg_k3(13),
	datad => \gen_4x:3:u_round|x_out[13]~14_combout\,
	combout => \gen_4x:3:u_round|x_out[13]~51_combout\);

-- Location: LCCOMB_X28_Y27_N20
\gen_4x:3:u_round|x_out[13]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[13]~52_combout\ = \gen_4x:2:u_round|x_out[11]~88_combout\ $ (\gen_4x:3:u_round|x_out[13]~51_combout\ $ (((\gen_4x:2:u_round|x_out[12]~38_combout\ & \gen_4x:2:u_round|x_out[5]~23_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[12]~38_combout\,
	datab => \gen_4x:2:u_round|x_out[11]~88_combout\,
	datac => \gen_4x:3:u_round|x_out[13]~51_combout\,
	datad => \gen_4x:2:u_round|x_out[5]~23_combout\,
	combout => \gen_4x:3:u_round|x_out[13]~52_combout\);

-- Location: LCCOMB_X28_Y27_N10
\reg_x[13]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[13]~feeder_combout\ = \gen_4x:3:u_round|x_out[13]~52_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[13]~52_combout\,
	combout => \reg_x[13]~feeder_combout\);

-- Location: IOIBUF_X0_Y11_N1
\plaintext[45]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(45),
	o => \plaintext[45]~input_o\);

-- Location: FF_X28_Y27_N11
\reg_x[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[13]~feeder_combout\,
	asdata => \plaintext[45]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(13));

-- Location: LCCOMB_X31_Y28_N28
\gen_4x:0:u_round|x_out[21]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[21]~25_combout\ = reg_y(21) $ (reg_k0(21) $ (((reg_x(20) & reg_x(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_y(21),
	datab => reg_x(20),
	datac => reg_x(13),
	datad => reg_k0(21),
	combout => \gen_4x:0:u_round|x_out[21]~25_combout\);

-- Location: LCCOMB_X31_Y28_N26
\gen_4x:1:u_round|f_out~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~7_combout\ = (reg_x(26) & (!\gen_4x:2:u_round|x_out[28]~6_combout\ & (reg_x(19) $ (\gen_4x:0:u_round|x_out[21]~25_combout\)))) # (!reg_x(26) & (\gen_4x:2:u_round|x_out[28]~6_combout\ & (reg_x(19) $ 
-- (\gen_4x:0:u_round|x_out[21]~25_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(26),
	datab => reg_x(19),
	datac => \gen_4x:2:u_round|x_out[28]~6_combout\,
	datad => \gen_4x:0:u_round|x_out[21]~25_combout\,
	combout => \gen_4x:1:u_round|f_out~7_combout\);

-- Location: LCCOMB_X30_Y27_N4
\gen_4x:1:u_round|x_out[29]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(29) = reg_x(29) $ (reg_k1(29) $ (\gen_4x:0:u_round|x_out[27]~22_combout\ $ (\gen_4x:1:u_round|f_out~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(29),
	datab => reg_k1(29),
	datac => \gen_4x:0:u_round|x_out[27]~22_combout\,
	datad => \gen_4x:1:u_round|f_out~7_combout\,
	combout => \gen_4x:1:u_round|x_out\(29));

-- Location: LCCOMB_X31_Y27_N28
\gen_4x:2:u_round|x_out[5]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[5]~23_combout\ = \gen_4x:2:u_round|x_out[5]~22_combout\ $ (\gen_4x:2:u_round|x_out[5]~21_combout\ $ (((\gen_4x:1:u_round|x_out\(4) & \gen_4x:1:u_round|x_out\(29)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(4),
	datab => \gen_4x:2:u_round|x_out[5]~22_combout\,
	datac => \gen_4x:1:u_round|x_out\(29),
	datad => \gen_4x:2:u_round|x_out[5]~21_combout\,
	combout => \gen_4x:2:u_round|x_out[5]~23_combout\);

-- Location: LCCOMB_X31_Y27_N0
\reg_y~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~5_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[5]~23_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[5]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[5]~input_o\,
	datab => \u_ctrl|state.INICIO~q\,
	datad => \gen_4x:2:u_round|x_out[5]~23_combout\,
	combout => \reg_y~5_combout\);

-- Location: FF_X31_Y27_N1
\reg_y[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~5_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(5));

-- Location: LCCOMB_X29_Y26_N18
\gen_4x:2:u_round|x_out[5]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[5]~22_combout\ = reg_k0(5) $ (reg_y(5) $ (((reg_x(4) & reg_x(29)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(4),
	datab => reg_x(29),
	datac => reg_k0(5),
	datad => reg_y(5),
	combout => \gen_4x:2:u_round|x_out[5]~22_combout\);

-- Location: LCCOMB_X29_Y26_N16
\gen_4x:0:u_round|x_out[5]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[5]~28_combout\ = reg_x(3) $ (\gen_4x:2:u_round|x_out[5]~22_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(3),
	datad => \gen_4x:2:u_round|x_out[5]~22_combout\,
	combout => \gen_4x:0:u_round|x_out[5]~28_combout\);

-- Location: LCCOMB_X30_Y26_N28
\gen_4x:1:u_round|f_out~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~9_combout\ = (reg_x(4) & (!\gen_4x:2:u_round|x_out[6]~26_combout\ & (reg_x(29) $ (\gen_4x:0:u_round|x_out[31]~8_combout\)))) # (!reg_x(4) & (\gen_4x:2:u_round|x_out[6]~26_combout\ & (reg_x(29) $ 
-- (\gen_4x:0:u_round|x_out[31]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(4),
	datab => reg_x(29),
	datac => \gen_4x:0:u_round|x_out[31]~8_combout\,
	datad => \gen_4x:2:u_round|x_out[6]~26_combout\,
	combout => \gen_4x:1:u_round|f_out~9_combout\);

-- Location: LCCOMB_X31_Y26_N30
\gen_4x:1:u_round|x_out[7]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(7) = reg_x(7) $ (reg_k1(7) $ (\gen_4x:0:u_round|x_out[5]~28_combout\ $ (\gen_4x:1:u_round|f_out~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(7),
	datab => reg_k1(7),
	datac => \gen_4x:0:u_round|x_out[5]~28_combout\,
	datad => \gen_4x:1:u_round|f_out~9_combout\,
	combout => \gen_4x:1:u_round|x_out\(7));

-- Location: LCCOMB_X32_Y24_N22
\gen_4x:2:u_round|x_out[15]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[15]~44_combout\ = \gen_4x:3:u_round|x_out[13]~14_combout\ $ (\gen_4x:2:u_round|x_out[15]~43_combout\ $ (((\gen_4x:1:u_round|x_out\(14) & \gen_4x:1:u_round|x_out\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[13]~14_combout\,
	datab => \gen_4x:2:u_round|x_out[15]~43_combout\,
	datac => \gen_4x:1:u_round|x_out\(14),
	datad => \gen_4x:1:u_round|x_out\(7),
	combout => \gen_4x:2:u_round|x_out[15]~44_combout\);

-- Location: IOIBUF_X53_Y8_N15
\plaintext[15]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(15),
	o => \plaintext[15]~input_o\);

-- Location: LCCOMB_X32_Y24_N10
\reg_y~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~15_combout\ = (\u_ctrl|state.INICIO~q\ & (\gen_4x:0:u_round|x_out[15]~40_combout\ $ ((\gen_4x:2:u_round|x_out[15]~44_combout\)))) # (!\u_ctrl|state.INICIO~q\ & (((\plaintext[15]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101101001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[15]~40_combout\,
	datab => \u_ctrl|state.INICIO~q\,
	datac => \gen_4x:2:u_round|x_out[15]~44_combout\,
	datad => \plaintext[15]~input_o\,
	combout => \reg_y~15_combout\);

-- Location: FF_X32_Y24_N11
\reg_y[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~15_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(15));

-- Location: LCCOMB_X31_Y25_N30
\gen_4x:0:u_round|x_out[15]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[15]~40_combout\ = reg_y(15) $ (reg_k0(15) $ (((reg_x(7) & reg_x(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(7),
	datab => reg_x(14),
	datac => reg_y(15),
	datad => reg_k0(15),
	combout => \gen_4x:0:u_round|x_out[15]~40_combout\);

-- Location: IOIBUF_X38_Y0_N22
\plaintext[22]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(22),
	o => \plaintext[22]~input_o\);

-- Location: LCCOMB_X31_Y25_N8
\reg_y~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~22_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[22]~59_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[22]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datac => \plaintext[22]~input_o\,
	datad => \gen_4x:2:u_round|x_out[22]~59_combout\,
	combout => \reg_y~22_combout\);

-- Location: FF_X31_Y25_N9
\reg_y[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~22_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(22));

-- Location: LCCOMB_X32_Y25_N12
\gen_4x:0:u_key|k3_out~108\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~108_combout\ = reg_k3(26) $ (reg_k1(23) $ (reg_k0(22) $ (!\gen_4x:0:u_key|rot1[21]~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(26),
	datab => reg_k1(23),
	datac => reg_k0(22),
	datad => \gen_4x:0:u_key|rot1[21]~7_combout\,
	combout => \gen_4x:0:u_key|k3_out~108_combout\);

-- Location: FF_X32_Y25_N13
\reg_k0[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~108_combout\,
	asdata => \key_in[22]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(22));

-- Location: LCCOMB_X31_Y25_N6
\gen_4x:0:u_round|x_out[22]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[22]~3_combout\ = reg_y(22) $ (reg_k0(22) $ (((reg_x(14) & reg_x(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(14),
	datab => reg_y(22),
	datac => reg_k0(22),
	datad => reg_x(21),
	combout => \gen_4x:0:u_round|x_out[22]~3_combout\);

-- Location: LCCOMB_X31_Y25_N0
\gen_4x:1:u_round|f_out~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~21_combout\ = (reg_x(13) & (!\gen_4x:0:u_round|x_out[15]~40_combout\ & (reg_x(20) $ (\gen_4x:0:u_round|x_out[22]~3_combout\)))) # (!reg_x(13) & (\gen_4x:0:u_round|x_out[15]~40_combout\ & (reg_x(20) $ 
-- (\gen_4x:0:u_round|x_out[22]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(13),
	datab => reg_x(20),
	datac => \gen_4x:0:u_round|x_out[15]~40_combout\,
	datad => \gen_4x:0:u_round|x_out[22]~3_combout\,
	combout => \gen_4x:1:u_round|f_out~21_combout\);

-- Location: LCCOMB_X32_Y26_N6
\gen_4x:0:u_round|x_out[21]~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[21]~47_combout\ = reg_x(19) $ (\gen_4x:0:u_round|x_out[21]~25_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(19),
	datad => \gen_4x:0:u_round|x_out[21]~25_combout\,
	combout => \gen_4x:0:u_round|x_out[21]~47_combout\);

-- Location: LCCOMB_X32_Y26_N12
\gen_4x:1:u_round|x_out[23]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(23) = reg_k1(23) $ (reg_x(23) $ (\gen_4x:1:u_round|f_out~21_combout\ $ (\gen_4x:0:u_round|x_out[21]~47_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(23),
	datab => reg_x(23),
	datac => \gen_4x:1:u_round|f_out~21_combout\,
	datad => \gen_4x:0:u_round|x_out[21]~47_combout\,
	combout => \gen_4x:1:u_round|x_out\(23));

-- Location: IOIBUF_X53_Y20_N22
\plaintext[14]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(14),
	o => \plaintext[14]~input_o\);

-- Location: LCCOMB_X30_Y24_N16
\reg_y~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~14_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[14]~42_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[14]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datac => \plaintext[14]~input_o\,
	datad => \gen_4x:2:u_round|x_out[14]~42_combout\,
	combout => \reg_y~14_combout\);

-- Location: FF_X30_Y24_N17
\reg_y[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~14_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(14));

-- Location: LCCOMB_X29_Y24_N2
\gen_4x:0:u_round|x_out[14]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[14]~38_combout\ = reg_y(14) $ (reg_k0(14) $ (((reg_x(6) & reg_x(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(6),
	datab => reg_y(14),
	datac => reg_x(13),
	datad => reg_k0(14),
	combout => \gen_4x:0:u_round|x_out[14]~38_combout\);

-- Location: LCCOMB_X29_Y24_N6
\gen_4x:1:u_round|f_out~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~20_combout\ = (reg_x(19) & (!\gen_4x:0:u_round|x_out[21]~25_combout\ & (\gen_4x:0:u_round|x_out[14]~38_combout\ $ (reg_x(12))))) # (!reg_x(19) & (\gen_4x:0:u_round|x_out[21]~25_combout\ & (\gen_4x:0:u_round|x_out[14]~38_combout\ $ 
-- (reg_x(12)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(19),
	datab => \gen_4x:0:u_round|x_out[14]~38_combout\,
	datac => reg_x(12),
	datad => \gen_4x:0:u_round|x_out[21]~25_combout\,
	combout => \gen_4x:1:u_round|f_out~20_combout\);

-- Location: LCCOMB_X30_Y23_N30
\gen_4x:2:u_round|x_out[24]~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[24]~63_combout\ = \gen_4x:0:u_round|x_out[20]~46_combout\ $ (reg_k2(24) $ (reg_k1(22) $ (\gen_4x:1:u_round|f_out~20_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[20]~46_combout\,
	datab => reg_k2(24),
	datac => reg_k1(22),
	datad => \gen_4x:1:u_round|f_out~20_combout\,
	combout => \gen_4x:2:u_round|x_out[24]~63_combout\);

-- Location: LCCOMB_X31_Y26_N4
\gen_4x:2:u_round|x_out[8]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[8]~30_combout\ = \gen_4x:2:u_round|x_out[8]~29_combout\ $ (\gen_4x:3:u_round|x_out[6]~9_combout\ $ (((\gen_4x:1:u_round|x_out\(0) & \gen_4x:1:u_round|x_out\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[8]~29_combout\,
	datab => \gen_4x:1:u_round|x_out\(0),
	datac => \gen_4x:1:u_round|x_out\(7),
	datad => \gen_4x:3:u_round|x_out[6]~9_combout\,
	combout => \gen_4x:2:u_round|x_out[8]~30_combout\);

-- Location: LCCOMB_X31_Y26_N16
\reg_y~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~8_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[8]~30_combout\ $ (\gen_4x:0:u_round|x_out[8]~30_combout\)))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[8]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[8]~input_o\,
	datab => \u_ctrl|state.INICIO~q\,
	datac => \gen_4x:2:u_round|x_out[8]~30_combout\,
	datad => \gen_4x:0:u_round|x_out[8]~30_combout\,
	combout => \reg_y~8_combout\);

-- Location: FF_X31_Y26_N17
\reg_y[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~8_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(8));

-- Location: LCCOMB_X31_Y24_N24
\gen_4x:0:u_round|x_out[8]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[8]~30_combout\ = reg_y(8) $ (reg_k0(8) $ (((reg_x(7) & reg_x(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(7),
	datab => reg_y(8),
	datac => reg_k0(8),
	datad => reg_x(0),
	combout => \gen_4x:0:u_round|x_out[8]~30_combout\);

-- Location: LCCOMB_X31_Y24_N6
\gen_4x:1:u_round|f_out~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~15_combout\ = (reg_x(13) & (!\gen_4x:0:u_round|x_out[15]~40_combout\ & (reg_x(6) $ (\gen_4x:0:u_round|x_out[8]~30_combout\)))) # (!reg_x(13) & (\gen_4x:0:u_round|x_out[15]~40_combout\ & (reg_x(6) $ 
-- (\gen_4x:0:u_round|x_out[8]~30_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(13),
	datab => reg_x(6),
	datac => \gen_4x:0:u_round|x_out[15]~40_combout\,
	datad => \gen_4x:0:u_round|x_out[8]~30_combout\,
	combout => \gen_4x:1:u_round|f_out~15_combout\);

-- Location: LCCOMB_X29_Y24_N24
\gen_4x:0:u_round|x_out[14]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[14]~41_combout\ = reg_x(12) $ (\gen_4x:0:u_round|x_out[14]~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(12),
	datad => \gen_4x:0:u_round|x_out[14]~38_combout\,
	combout => \gen_4x:0:u_round|x_out[14]~41_combout\);

-- Location: LCCOMB_X29_Y27_N12
\gen_4x:1:u_round|x_out[16]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(16) = reg_x(16) $ (reg_k1(16) $ (\gen_4x:1:u_round|f_out~15_combout\ $ (\gen_4x:0:u_round|x_out[14]~41_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(16),
	datab => reg_k1(16),
	datac => \gen_4x:1:u_round|f_out~15_combout\,
	datad => \gen_4x:0:u_round|x_out[14]~41_combout\,
	combout => \gen_4x:1:u_round|x_out\(16));

-- Location: LCCOMB_X29_Y23_N26
\gen_4x:2:u_round|x_out[24]~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[24]~64_combout\ = \gen_4x:0:u_round|x_out[24]~7_combout\ $ (\gen_4x:2:u_round|x_out[24]~63_combout\ $ (((\gen_4x:1:u_round|x_out\(23) & \gen_4x:1:u_round|x_out\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[24]~7_combout\,
	datab => \gen_4x:1:u_round|x_out\(23),
	datac => \gen_4x:2:u_round|x_out[24]~63_combout\,
	datad => \gen_4x:1:u_round|x_out\(16),
	combout => \gen_4x:2:u_round|x_out[24]~64_combout\);

-- Location: LCCOMB_X29_Y23_N28
\reg_y~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~24_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[24]~64_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[24]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datab => \plaintext[24]~input_o\,
	datac => \gen_4x:2:u_round|x_out[24]~64_combout\,
	combout => \reg_y~24_combout\);

-- Location: FF_X29_Y23_N29
\reg_y[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~24_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(24));

-- Location: LCCOMB_X30_Y26_N24
\gen_4x:0:u_round|x_out[24]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[24]~7_combout\ = reg_y(24) $ (reg_k0(24) $ (((reg_x(23) & reg_x(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(23),
	datab => reg_x(16),
	datac => reg_y(24),
	datad => reg_k0(24),
	combout => \gen_4x:0:u_round|x_out[24]~7_combout\);

-- Location: LCCOMB_X30_Y26_N8
\gen_4x:1:u_round|f_out~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~2_combout\ = (reg_x(29) & (!\gen_4x:0:u_round|x_out[31]~8_combout\ & (reg_x(22) $ (\gen_4x:0:u_round|x_out[24]~7_combout\)))) # (!reg_x(29) & (\gen_4x:0:u_round|x_out[31]~8_combout\ & (reg_x(22) $ 
-- (\gen_4x:0:u_round|x_out[24]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(29),
	datab => reg_x(22),
	datac => \gen_4x:0:u_round|x_out[31]~8_combout\,
	datad => \gen_4x:0:u_round|x_out[24]~7_combout\,
	combout => \gen_4x:1:u_round|f_out~2_combout\);

-- Location: LCCOMB_X30_Y26_N2
\gen_4x:2:u_round|x_out[2]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[2]~13_combout\ = reg_k1(0) $ (reg_k2(2) $ (\gen_4x:1:u_round|f_out~2_combout\ $ (\gen_4x:0:u_round|x_out[30]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(0),
	datab => reg_k2(2),
	datac => \gen_4x:1:u_round|f_out~2_combout\,
	datad => \gen_4x:0:u_round|x_out[30]~6_combout\,
	combout => \gen_4x:2:u_round|x_out[2]~13_combout\);

-- Location: LCCOMB_X27_Y26_N12
\gen_4x:2:u_round|x_out[2]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[2]~14_combout\ = \gen_4x:0:u_round|x_out[2]~16_combout\ $ (\gen_4x:2:u_round|x_out[2]~13_combout\ $ (((\gen_4x:1:u_round|x_out\(26) & \gen_4x:1:u_round|x_out\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(26),
	datab => \gen_4x:0:u_round|x_out[2]~16_combout\,
	datac => \gen_4x:2:u_round|x_out[2]~13_combout\,
	datad => \gen_4x:1:u_round|x_out\(1),
	combout => \gen_4x:2:u_round|x_out[2]~14_combout\);

-- Location: IOIBUF_X38_Y0_N8
\plaintext[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(2),
	o => \plaintext[2]~input_o\);

-- Location: LCCOMB_X30_Y23_N28
\reg_y~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~2_combout\ = (\u_ctrl|state.INICIO~q\ & (\gen_4x:2:u_round|x_out[2]~14_combout\)) # (!\u_ctrl|state.INICIO~q\ & ((\plaintext[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datac => \gen_4x:2:u_round|x_out[2]~14_combout\,
	datad => \plaintext[2]~input_o\,
	combout => \reg_y~2_combout\);

-- Location: FF_X30_Y23_N29
\reg_y[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~2_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(2));

-- Location: LCCOMB_X30_Y23_N0
\gen_4x:0:u_round|x_out[2]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[2]~16_combout\ = reg_y(2) $ (reg_k0(2) $ (((reg_x(26) & reg_x(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(26),
	datab => reg_y(2),
	datac => reg_k0(2),
	datad => reg_x(1),
	combout => \gen_4x:0:u_round|x_out[2]~16_combout\);

-- Location: LCCOMB_X31_Y27_N2
\gen_4x:1:u_round|f_out~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~11_combout\ = (\gen_4x:0:u_round|x_out[9]~32_combout\ & (!reg_x(7) & (\gen_4x:0:u_round|x_out[2]~16_combout\ $ (reg_x(0))))) # (!\gen_4x:0:u_round|x_out[9]~32_combout\ & (reg_x(7) & (\gen_4x:0:u_round|x_out[2]~16_combout\ $ 
-- (reg_x(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[9]~32_combout\,
	datab => reg_x(7),
	datac => \gen_4x:0:u_round|x_out[2]~16_combout\,
	datad => reg_x(0),
	combout => \gen_4x:1:u_round|f_out~11_combout\);

-- Location: LCCOMB_X31_Y27_N10
\gen_4x:3:u_round|x_out[10]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[10]~44_combout\ = reg_k3(10) $ (\gen_4x:1:u_round|x_out[10]~8_combout\ $ (reg_x(6) $ (\gen_4x:1:u_round|f_out~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(10),
	datab => \gen_4x:1:u_round|x_out[10]~8_combout\,
	datac => reg_x(6),
	datad => \gen_4x:1:u_round|f_out~11_combout\,
	combout => \gen_4x:3:u_round|x_out[10]~44_combout\);

-- Location: LCCOMB_X31_Y23_N12
\gen_4x:3:u_round|x_out[10]~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[10]~45_combout\ = \gen_4x:2:u_round|x_out[8]~30_combout\ $ (\gen_4x:3:u_round|x_out[10]~44_combout\ $ (((\gen_4x:2:u_round|x_out[2]~14_combout\ & \gen_4x:2:u_round|x_out[9]~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[8]~30_combout\,
	datab => \gen_4x:3:u_round|x_out[10]~44_combout\,
	datac => \gen_4x:2:u_round|x_out[2]~14_combout\,
	datad => \gen_4x:2:u_round|x_out[9]~32_combout\,
	combout => \gen_4x:3:u_round|x_out[10]~45_combout\);

-- Location: LCCOMB_X31_Y23_N0
\reg_x[10]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[10]~feeder_combout\ = \gen_4x:3:u_round|x_out[10]~45_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[10]~45_combout\,
	combout => \reg_x[10]~feeder_combout\);

-- Location: IOIBUF_X0_Y23_N22
\plaintext[42]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(42),
	o => \plaintext[42]~input_o\);

-- Location: FF_X31_Y23_N1
\reg_x[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[10]~feeder_combout\,
	asdata => \plaintext[42]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(10));

-- Location: LCCOMB_X31_Y24_N28
\gen_4x:2:u_round|x_out[18]~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[18]~51_combout\ = \gen_4x:2:u_round|x_out[18]~50_combout\ $ (\gen_4x:0:u_round|x_out[18]~15_combout\ $ (((\gen_4x:1:u_round|x_out\(17) & \gen_4x:1:u_round|x_out\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[18]~50_combout\,
	datab => \gen_4x:1:u_round|x_out\(17),
	datac => \gen_4x:1:u_round|x_out\(10),
	datad => \gen_4x:0:u_round|x_out[18]~15_combout\,
	combout => \gen_4x:2:u_round|x_out[18]~51_combout\);

-- Location: IOIBUF_X38_Y34_N1
\plaintext[18]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(18),
	o => \plaintext[18]~input_o\);

-- Location: LCCOMB_X31_Y23_N4
\reg_y~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~18_combout\ = (\u_ctrl|state.INICIO~q\ & (\gen_4x:2:u_round|x_out[18]~51_combout\)) # (!\u_ctrl|state.INICIO~q\ & ((\plaintext[18]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ctrl|state.INICIO~q\,
	datac => \gen_4x:2:u_round|x_out[18]~51_combout\,
	datad => \plaintext[18]~input_o\,
	combout => \reg_y~18_combout\);

-- Location: FF_X31_Y23_N5
\reg_y[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~18_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(18));

-- Location: LCCOMB_X31_Y23_N6
\gen_4x:0:u_round|x_out[18]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[18]~15_combout\ = reg_k0(18) $ (reg_y(18) $ (((reg_x(10) & reg_x(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(18),
	datab => reg_x(10),
	datac => reg_y(18),
	datad => reg_x(17),
	combout => \gen_4x:0:u_round|x_out[18]~15_combout\);

-- Location: LCCOMB_X31_Y23_N2
\gen_4x:0:u_round|x_out[18]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[18]~43_combout\ = reg_x(16) $ (\gen_4x:0:u_round|x_out[18]~15_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(16),
	datad => \gen_4x:0:u_round|x_out[18]~15_combout\,
	combout => \gen_4x:0:u_round|x_out[18]~43_combout\);

-- Location: LCCOMB_X28_Y26_N30
\gen_4x:2:u_round|x_out[22]~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[22]~58_combout\ = \gen_4x:1:u_round|f_out~18_combout\ $ (reg_k1(20) $ (\gen_4x:0:u_round|x_out[18]~43_combout\ $ (reg_k2(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|f_out~18_combout\,
	datab => reg_k1(20),
	datac => \gen_4x:0:u_round|x_out[18]~43_combout\,
	datad => reg_k2(22),
	combout => \gen_4x:2:u_round|x_out[22]~58_combout\);

-- Location: LCCOMB_X27_Y24_N8
\gen_4x:0:u_round|x_out[19]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[19]~44_combout\ = reg_x(17) $ (\gen_4x:0:u_round|x_out[19]~20_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(17),
	datad => \gen_4x:0:u_round|x_out[19]~20_combout\,
	combout => \gen_4x:0:u_round|x_out[19]~44_combout\);

-- Location: LCCOMB_X27_Y24_N2
\gen_4x:1:u_round|f_out~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~19_combout\ = (\gen_4x:0:u_round|x_out[13]~37_combout\ & (!reg_x(11) & (reg_x(18) $ (\gen_4x:0:u_round|x_out[20]~23_combout\)))) # (!\gen_4x:0:u_round|x_out[13]~37_combout\ & (reg_x(11) & (reg_x(18) $ 
-- (\gen_4x:0:u_round|x_out[20]~23_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[13]~37_combout\,
	datab => reg_x(11),
	datac => reg_x(18),
	datad => \gen_4x:0:u_round|x_out[20]~23_combout\,
	combout => \gen_4x:1:u_round|f_out~19_combout\);

-- Location: LCCOMB_X27_Y24_N16
\gen_4x:1:u_round|x_out[21]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(21) = reg_k1(21) $ (reg_x(21) $ (\gen_4x:0:u_round|x_out[19]~44_combout\ $ (\gen_4x:1:u_round|f_out~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(21),
	datab => reg_x(21),
	datac => \gen_4x:0:u_round|x_out[19]~44_combout\,
	datad => \gen_4x:1:u_round|f_out~19_combout\,
	combout => \gen_4x:1:u_round|x_out\(21));

-- Location: LCCOMB_X28_Y26_N4
\gen_4x:2:u_round|x_out[22]~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[22]~59_combout\ = \gen_4x:0:u_round|x_out[22]~3_combout\ $ (\gen_4x:2:u_round|x_out[22]~58_combout\ $ (((\gen_4x:1:u_round|x_out\(14) & \gen_4x:1:u_round|x_out\(21)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[22]~3_combout\,
	datab => \gen_4x:1:u_round|x_out\(14),
	datac => \gen_4x:2:u_round|x_out[22]~58_combout\,
	datad => \gen_4x:1:u_round|x_out\(21),
	combout => \gen_4x:2:u_round|x_out[22]~59_combout\);

-- Location: LCCOMB_X31_Y24_N26
\gen_4x:2:u_round|x_out[15]~98\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[15]~98_combout\ = reg_k2(15) $ (\gen_4x:0:u_round|x_out[15]~40_combout\ $ (\gen_4x:0:u_round|x_out[11]~35_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k2(15),
	datac => \gen_4x:0:u_round|x_out[15]~40_combout\,
	datad => \gen_4x:0:u_round|x_out[11]~35_combout\,
	combout => \gen_4x:2:u_round|x_out[15]~98_combout\);

-- Location: LCCOMB_X28_Y26_N14
\gen_4x:2:u_round|x_out[15]~91\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[15]~91_combout\ = \gen_4x:3:u_round|x_out[13]~14_combout\ $ (\gen_4x:2:u_round|x_out[15]~98_combout\ $ (((\gen_4x:1:u_round|x_out\(14) & \gen_4x:1:u_round|x_out\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[13]~14_combout\,
	datab => \gen_4x:1:u_round|x_out\(14),
	datac => \gen_4x:2:u_round|x_out[15]~98_combout\,
	datad => \gen_4x:1:u_round|x_out\(7),
	combout => \gen_4x:2:u_round|x_out[15]~91_combout\);

-- Location: LCCOMB_X28_Y26_N10
\gen_4x:1:u_round|f_out~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~18_combout\ = (reg_x(17) & (!\gen_4x:0:u_round|x_out[19]~20_combout\ & (reg_x(10) $ (\gen_4x:0:u_round|x_out[12]~36_combout\)))) # (!reg_x(17) & (\gen_4x:0:u_round|x_out[19]~20_combout\ & (reg_x(10) $ 
-- (\gen_4x:0:u_round|x_out[12]~36_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(17),
	datab => reg_x(10),
	datac => \gen_4x:0:u_round|x_out[12]~36_combout\,
	datad => \gen_4x:0:u_round|x_out[19]~20_combout\,
	combout => \gen_4x:1:u_round|f_out~18_combout\);

-- Location: LCCOMB_X28_Y26_N28
\gen_4x:1:u_round|x_out[20]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(20) = reg_x(20) $ (reg_k1(20) $ (\gen_4x:0:u_round|x_out[18]~43_combout\ $ (\gen_4x:1:u_round|f_out~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(20),
	datab => reg_k1(20),
	datac => \gen_4x:0:u_round|x_out[18]~43_combout\,
	datad => \gen_4x:1:u_round|f_out~18_combout\,
	combout => \gen_4x:1:u_round|x_out\(20));

-- Location: LCCOMB_X29_Y26_N6
\gen_4x:3:u_round|x_out[13]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[13]~13_combout\ = reg_k1(13) $ (((\gen_4x:0:u_round|x_out[5]~28_combout\ & (reg_x(10) $ (\gen_4x:0:u_round|x_out[12]~36_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(13),
	datab => reg_x(10),
	datac => \gen_4x:0:u_round|x_out[12]~36_combout\,
	datad => \gen_4x:0:u_round|x_out[5]~28_combout\,
	combout => \gen_4x:3:u_round|x_out[13]~13_combout\);

-- Location: LCCOMB_X29_Y26_N12
\gen_4x:1:u_round|x_out[13]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(13) = reg_x(9) $ (reg_x(13) $ (\gen_4x:0:u_round|x_out[11]~35_combout\ $ (\gen_4x:3:u_round|x_out[13]~13_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(9),
	datab => reg_x(13),
	datac => \gen_4x:0:u_round|x_out[11]~35_combout\,
	datad => \gen_4x:3:u_round|x_out[13]~13_combout\,
	combout => \gen_4x:1:u_round|x_out\(13));

-- Location: LCCOMB_X30_Y26_N10
\gen_4x:3:u_round|x_out[19]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[19]~15_combout\ = reg_k1(19) $ (((\gen_4x:0:u_round|x_out[18]~43_combout\ & (reg_x(9) $ (\gen_4x:0:u_round|x_out[11]~35_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(9),
	datab => reg_k1(19),
	datac => \gen_4x:0:u_round|x_out[11]~35_combout\,
	datad => \gen_4x:0:u_round|x_out[18]~43_combout\,
	combout => \gen_4x:3:u_round|x_out[19]~15_combout\);

-- Location: LCCOMB_X30_Y26_N30
\gen_4x:2:u_round|x_out[21]~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[21]~56_combout\ = reg_k2(21) $ (reg_x(15) $ (\gen_4x:0:u_round|x_out[17]~9_combout\ $ (\gen_4x:3:u_round|x_out[19]~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(21),
	datab => reg_x(15),
	datac => \gen_4x:0:u_round|x_out[17]~9_combout\,
	datad => \gen_4x:3:u_round|x_out[19]~15_combout\,
	combout => \gen_4x:2:u_round|x_out[21]~56_combout\);

-- Location: LCCOMB_X28_Y26_N16
\gen_4x:3:u_round|x_out[23]~78\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[23]~78_combout\ = \gen_4x:3:u_round|x_out[23]~77_combout\ $ (\gen_4x:2:u_round|x_out[21]~56_combout\ $ (((\gen_4x:1:u_round|x_out\(20) & \gen_4x:1:u_round|x_out\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[23]~77_combout\,
	datab => \gen_4x:1:u_round|x_out\(20),
	datac => \gen_4x:1:u_round|x_out\(13),
	datad => \gen_4x:2:u_round|x_out[21]~56_combout\,
	combout => \gen_4x:3:u_round|x_out[23]~78_combout\);

-- Location: LCCOMB_X28_Y26_N6
\gen_4x:3:u_round|x_out[23]~79\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[23]~79_combout\ = \gen_4x:1:u_round|f_out~21_combout\ $ (\gen_4x:3:u_round|x_out[23]~78_combout\ $ (((\gen_4x:2:u_round|x_out[22]~59_combout\ & \gen_4x:2:u_round|x_out[15]~91_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|f_out~21_combout\,
	datab => \gen_4x:2:u_round|x_out[22]~59_combout\,
	datac => \gen_4x:2:u_round|x_out[15]~91_combout\,
	datad => \gen_4x:3:u_round|x_out[23]~78_combout\,
	combout => \gen_4x:3:u_round|x_out[23]~79_combout\);

-- Location: LCCOMB_X28_Y26_N8
\reg_x[23]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[23]~feeder_combout\ = \gen_4x:3:u_round|x_out[23]~79_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[23]~79_combout\,
	combout => \reg_x[23]~feeder_combout\);

-- Location: IOIBUF_X0_Y30_N1
\plaintext[55]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(55),
	o => \plaintext[55]~input_o\);

-- Location: FF_X28_Y26_N9
\reg_x[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[23]~feeder_combout\,
	asdata => \plaintext[55]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(23));

-- Location: IOIBUF_X0_Y15_N1
\plaintext[25]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(25),
	o => \plaintext[25]~input_o\);

-- Location: LCCOMB_X26_Y26_N14
\reg_y~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~25_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[25]~66_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[25]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datab => \plaintext[25]~input_o\,
	datac => \gen_4x:2:u_round|x_out[25]~66_combout\,
	combout => \reg_y~25_combout\);

-- Location: FF_X26_Y26_N15
\reg_y[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~25_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(25));

-- Location: LCCOMB_X26_Y26_N16
\gen_4x:0:u_round|x_out[25]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[25]~14_combout\ = reg_k0(25) $ (reg_y(25) $ (((reg_x(24) & reg_x(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(24),
	datab => reg_k0(25),
	datac => reg_y(25),
	datad => reg_x(17),
	combout => \gen_4x:0:u_round|x_out[25]~14_combout\);

-- Location: LCCOMB_X28_Y26_N22
\gen_4x:0:u_round|x_out[25]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[25]~19_combout\ = reg_x(23) $ (\gen_4x:0:u_round|x_out[25]~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(23),
	datad => \gen_4x:0:u_round|x_out[25]~14_combout\,
	combout => \gen_4x:0:u_round|x_out[25]~19_combout\);

-- Location: LCCOMB_X28_Y23_N10
\gen_4x:2:u_round|x_out[29]~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[29]~73_combout\ = reg_k1(27) $ (reg_k2(29) $ (\gen_4x:1:u_round|f_out~6_combout\ $ (\gen_4x:0:u_round|x_out[25]~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(27),
	datab => reg_k2(29),
	datac => \gen_4x:1:u_round|f_out~6_combout\,
	datad => \gen_4x:0:u_round|x_out[25]~19_combout\,
	combout => \gen_4x:2:u_round|x_out[29]~73_combout\);

-- Location: LCCOMB_X28_Y24_N8
\gen_4x:2:u_round|x_out[29]~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[29]~74_combout\ = \gen_4x:0:u_round|x_out[29]~5_combout\ $ (\gen_4x:2:u_round|x_out[29]~73_combout\ $ (((\gen_4x:1:u_round|x_out\(21) & \gen_4x:1:u_round|x_out\(28)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(21),
	datab => \gen_4x:0:u_round|x_out[29]~5_combout\,
	datac => \gen_4x:2:u_round|x_out[29]~73_combout\,
	datad => \gen_4x:1:u_round|x_out\(28),
	combout => \gen_4x:2:u_round|x_out[29]~74_combout\);

-- Location: IOIBUF_X20_Y0_N8
\plaintext[29]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(29),
	o => \plaintext[29]~input_o\);

-- Location: LCCOMB_X28_Y24_N2
\reg_y~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~29_combout\ = (\u_ctrl|state.INICIO~q\ & (\gen_4x:2:u_round|x_out[29]~74_combout\)) # (!\u_ctrl|state.INICIO~q\ & ((\plaintext[29]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ctrl|state.INICIO~q\,
	datac => \gen_4x:2:u_round|x_out[29]~74_combout\,
	datad => \plaintext[29]~input_o\,
	combout => \reg_y~29_combout\);

-- Location: FF_X28_Y24_N3
\reg_y[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~29_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(29));

-- Location: LCCOMB_X29_Y28_N14
\gen_4x:3:u_round|x_out[28]~91\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[28]~91_combout\ = reg_x(28) $ (reg_k3(28) $ (reg_x(24) $ (\gen_4x:3:u_round|x_out[28]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(28),
	datab => reg_k3(28),
	datac => reg_x(24),
	datad => \gen_4x:3:u_round|x_out[28]~6_combout\,
	combout => \gen_4x:3:u_round|x_out[28]~91_combout\);

-- Location: LCCOMB_X29_Y25_N10
\gen_4x:1:u_round|x_out[24]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out[24]~0_combout\ = reg_k1(24) $ (((\gen_4x:0:u_round|x_out[16]~2_combout\ & (reg_x(21) $ (\gen_4x:0:u_round|x_out[23]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110001101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(21),
	datab => reg_k1(24),
	datac => \gen_4x:0:u_round|x_out[16]~2_combout\,
	datad => \gen_4x:0:u_round|x_out[23]~0_combout\,
	combout => \gen_4x:1:u_round|x_out[24]~0_combout\);

-- Location: LCCOMB_X29_Y25_N22
\gen_4x:2:u_round|x_out[26]~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[26]~67_combout\ = \gen_4x:0:u_round|x_out[22]~3_combout\ $ (reg_x(20) $ (reg_k2(26) $ (\gen_4x:1:u_round|x_out[24]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[22]~3_combout\,
	datab => reg_x(20),
	datac => reg_k2(26),
	datad => \gen_4x:1:u_round|x_out[24]~0_combout\,
	combout => \gen_4x:2:u_round|x_out[26]~67_combout\);

-- Location: LCCOMB_X29_Y28_N8
\gen_4x:3:u_round|x_out[28]~92\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[28]~92_combout\ = \gen_4x:3:u_round|x_out[28]~91_combout\ $ (\gen_4x:2:u_round|x_out[26]~67_combout\ $ (((\gen_4x:1:u_round|x_out\(25) & \gen_4x:1:u_round|x_out\(18)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(25),
	datab => \gen_4x:3:u_round|x_out[28]~91_combout\,
	datac => \gen_4x:1:u_round|x_out\(18),
	datad => \gen_4x:2:u_round|x_out[26]~67_combout\,
	combout => \gen_4x:3:u_round|x_out[28]~92_combout\);

-- Location: LCCOMB_X29_Y28_N12
\gen_4x:3:u_round|x_out[28]~93\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[28]~93_combout\ = \gen_4x:3:u_round|x_out[28]~92_combout\ $ (((\gen_4x:2:u_round|x_out[20]~55_combout\ & \gen_4x:2:u_round|x_out[27]~70_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[20]~55_combout\,
	datab => \gen_4x:2:u_round|x_out[27]~70_combout\,
	datad => \gen_4x:3:u_round|x_out[28]~92_combout\,
	combout => \gen_4x:3:u_round|x_out[28]~93_combout\);

-- Location: IOIBUF_X27_Y0_N22
\plaintext[60]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(60),
	o => \plaintext[60]~input_o\);

-- Location: FF_X29_Y28_N13
\reg_x[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_round|x_out[28]~93_combout\,
	asdata => \plaintext[60]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(28));

-- Location: LCCOMB_X29_Y28_N30
\gen_4x:0:u_round|x_out[29]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[29]~5_combout\ = reg_k0(29) $ (reg_y(29) $ (((reg_x(21) & reg_x(28)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(21),
	datab => reg_k0(29),
	datac => reg_y(29),
	datad => reg_x(28),
	combout => \gen_4x:0:u_round|x_out[29]~5_combout\);

-- Location: LCCOMB_X28_Y25_N16
\gen_4x:1:u_round|f_out~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~8_combout\ = (reg_x(2) & (!\gen_4x:0:u_round|x_out[4]~24_combout\ & (reg_x(27) $ (\gen_4x:0:u_round|x_out[29]~5_combout\)))) # (!reg_x(2) & (\gen_4x:0:u_round|x_out[4]~24_combout\ & (reg_x(27) $ 
-- (\gen_4x:0:u_round|x_out[29]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(2),
	datab => reg_x(27),
	datac => \gen_4x:0:u_round|x_out[29]~5_combout\,
	datad => \gen_4x:0:u_round|x_out[4]~24_combout\,
	combout => \gen_4x:1:u_round|f_out~8_combout\);

-- Location: LCCOMB_X28_Y25_N14
\gen_4x:1:u_round|x_out[5]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(5) = reg_k1(5) $ (reg_x(5) $ (\gen_4x:0:u_round|x_out[3]~26_combout\ $ (\gen_4x:1:u_round|f_out~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(5),
	datab => reg_x(5),
	datac => \gen_4x:0:u_round|x_out[3]~26_combout\,
	datad => \gen_4x:1:u_round|f_out~8_combout\,
	combout => \gen_4x:1:u_round|x_out\(5));

-- Location: LCCOMB_X30_Y27_N10
\gen_4x:2:u_round|x_out[13]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[13]~40_combout\ = \gen_4x:0:u_round|x_out[13]~37_combout\ $ (\gen_4x:2:u_round|x_out[13]~39_combout\ $ (((\gen_4x:1:u_round|x_out\(12) & \gen_4x:1:u_round|x_out\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[13]~37_combout\,
	datab => \gen_4x:1:u_round|x_out\(12),
	datac => \gen_4x:2:u_round|x_out[13]~39_combout\,
	datad => \gen_4x:1:u_round|x_out\(5),
	combout => \gen_4x:2:u_round|x_out[13]~40_combout\);

-- Location: LCCOMB_X28_Y24_N28
\reg_y~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~13_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[13]~40_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[13]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[13]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \gen_4x:2:u_round|x_out[13]~40_combout\,
	combout => \reg_y~13_combout\);

-- Location: FF_X28_Y24_N29
\reg_y[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~13_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(13));

-- Location: LCCOMB_X28_Y24_N30
\gen_4x:0:u_round|x_out[13]~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[13]~37_combout\ = reg_k0(13) $ (reg_y(13) $ (((reg_x(5) & reg_x(12)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(13),
	datab => reg_x(5),
	datac => reg_x(12),
	datad => reg_y(13),
	combout => \gen_4x:0:u_round|x_out[13]~37_combout\);

-- Location: LCCOMB_X28_Y24_N4
\gen_4x:1:u_round|f_out~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~13_combout\ = (reg_x(11) & (!\gen_4x:0:u_round|x_out[13]~37_combout\ & (reg_x(4) $ (\gen_4x:2:u_round|x_out[6]~26_combout\)))) # (!reg_x(11) & (\gen_4x:0:u_round|x_out[13]~37_combout\ & (reg_x(4) $ 
-- (\gen_4x:2:u_round|x_out[6]~26_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(11),
	datab => reg_x(4),
	datac => \gen_4x:0:u_round|x_out[13]~37_combout\,
	datad => \gen_4x:2:u_round|x_out[6]~26_combout\,
	combout => \gen_4x:1:u_round|f_out~13_combout\);

-- Location: LCCOMB_X28_Y24_N10
\gen_4x:2:u_round|x_out[16]~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[16]~45_combout\ = reg_k1(14) $ (\gen_4x:1:u_round|f_out~13_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(14),
	datac => \gen_4x:1:u_round|f_out~13_combout\,
	combout => \gen_4x:2:u_round|x_out[16]~45_combout\);

-- Location: LCCOMB_X26_Y25_N22
\gen_4x:2:u_round|x_out[16]~99\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[16]~99_combout\ = reg_x(10) $ (reg_k2(16) $ (\gen_4x:0:u_round|x_out[16]~1_combout\ $ (\gen_4x:0:u_round|x_out[12]~36_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(10),
	datab => reg_k2(16),
	datac => \gen_4x:0:u_round|x_out[16]~1_combout\,
	datad => \gen_4x:0:u_round|x_out[12]~36_combout\,
	combout => \gen_4x:2:u_round|x_out[16]~99_combout\);

-- Location: LCCOMB_X27_Y28_N6
\gen_4x:1:u_round|x_out[15]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out[15]~5_combout\ = reg_k1(15) $ (reg_x(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k1(15),
	datad => reg_x(15),
	combout => \gen_4x:1:u_round|x_out[15]~5_combout\);

-- Location: LCCOMB_X28_Y25_N28
\gen_4x:1:u_round|x_out[15]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(15) = \gen_4x:0:u_round|x_out[13]~37_combout\ $ (reg_x(11) $ (\gen_4x:1:u_round|x_out[15]~5_combout\ $ (\gen_4x:1:u_round|f_out~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[13]~37_combout\,
	datab => reg_x(11),
	datac => \gen_4x:1:u_round|x_out[15]~5_combout\,
	datad => \gen_4x:1:u_round|f_out~14_combout\,
	combout => \gen_4x:1:u_round|x_out\(15));

-- Location: LCCOMB_X29_Y27_N28
\gen_4x:2:u_round|x_out[16]~92\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[16]~92_combout\ = \gen_4x:2:u_round|x_out[16]~45_combout\ $ (\gen_4x:2:u_round|x_out[16]~99_combout\ $ (((\gen_4x:1:u_round|x_out\(8) & \gen_4x:1:u_round|x_out\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(8),
	datab => \gen_4x:2:u_round|x_out[16]~45_combout\,
	datac => \gen_4x:2:u_round|x_out[16]~99_combout\,
	datad => \gen_4x:1:u_round|x_out\(15),
	combout => \gen_4x:2:u_round|x_out[16]~92_combout\);

-- Location: LCCOMB_X32_Y24_N2
\gen_4x:3:u_round|x_out[17]~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[17]~62_combout\ = \gen_4x:2:u_round|x_out[15]~44_combout\ $ (\gen_4x:3:u_round|x_out[17]~61_combout\ $ (((\gen_4x:2:u_round|x_out[16]~92_combout\ & \gen_4x:2:u_round|x_out[9]~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[15]~44_combout\,
	datab => \gen_4x:3:u_round|x_out[17]~61_combout\,
	datac => \gen_4x:2:u_round|x_out[16]~92_combout\,
	datad => \gen_4x:2:u_round|x_out[9]~32_combout\,
	combout => \gen_4x:3:u_round|x_out[17]~62_combout\);

-- Location: LCCOMB_X32_Y24_N8
\reg_x[17]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[17]~feeder_combout\ = \gen_4x:3:u_round|x_out[17]~62_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[17]~62_combout\,
	combout => \reg_x[17]~feeder_combout\);

-- Location: IOIBUF_X53_Y22_N1
\plaintext[49]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(49),
	o => \plaintext[49]~input_o\);

-- Location: FF_X32_Y24_N9
\reg_x[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[17]~feeder_combout\,
	asdata => \plaintext[49]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(17));

-- Location: LCCOMB_X31_Y25_N24
\gen_4x:0:u_round|x_out[15]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[15]~42_combout\ = reg_x(13) $ (\gen_4x:0:u_round|x_out[15]~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(13),
	datac => \gen_4x:0:u_round|x_out[15]~40_combout\,
	combout => \gen_4x:0:u_round|x_out[15]~42_combout\);

-- Location: LCCOMB_X31_Y24_N4
\gen_4x:1:u_round|x_out[17]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(17) = reg_k1(17) $ (reg_x(17) $ (\gen_4x:1:u_round|f_out~16_combout\ $ (\gen_4x:0:u_round|x_out[15]~42_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(17),
	datab => reg_x(17),
	datac => \gen_4x:1:u_round|f_out~16_combout\,
	datad => \gen_4x:0:u_round|x_out[15]~42_combout\,
	combout => \gen_4x:1:u_round|x_out\(17));

-- Location: LCCOMB_X32_Y26_N26
\gen_4x:2:u_round|x_out[25]~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[25]~65_combout\ = reg_k2(25) $ (reg_k1(23) $ (\gen_4x:1:u_round|f_out~21_combout\ $ (\gen_4x:0:u_round|x_out[21]~47_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(25),
	datab => reg_k1(23),
	datac => \gen_4x:1:u_round|f_out~21_combout\,
	datad => \gen_4x:0:u_round|x_out[21]~47_combout\,
	combout => \gen_4x:2:u_round|x_out[25]~65_combout\);

-- Location: LCCOMB_X29_Y25_N28
\gen_4x:1:u_round|x_out[24]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(24) = \gen_4x:0:u_round|x_out[22]~3_combout\ $ (reg_x(24) $ (reg_x(20) $ (\gen_4x:1:u_round|x_out[24]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[22]~3_combout\,
	datab => reg_x(24),
	datac => reg_x(20),
	datad => \gen_4x:1:u_round|x_out[24]~0_combout\,
	combout => \gen_4x:1:u_round|x_out\(24));

-- Location: LCCOMB_X31_Y24_N8
\gen_4x:2:u_round|x_out[25]~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[25]~66_combout\ = \gen_4x:0:u_round|x_out[25]~14_combout\ $ (\gen_4x:2:u_round|x_out[25]~65_combout\ $ (((\gen_4x:1:u_round|x_out\(17) & \gen_4x:1:u_round|x_out\(24)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[25]~14_combout\,
	datab => \gen_4x:1:u_round|x_out\(17),
	datac => \gen_4x:2:u_round|x_out[25]~65_combout\,
	datad => \gen_4x:1:u_round|x_out\(24),
	combout => \gen_4x:2:u_round|x_out[25]~66_combout\);

-- Location: LCCOMB_X27_Y26_N20
\gen_4x:1:u_round|f_out~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~4_combout\ = (reg_x(23) & (!\gen_4x:0:u_round|x_out[25]~14_combout\ & (reg_x(16) $ (\gen_4x:0:u_round|x_out[18]~15_combout\)))) # (!reg_x(23) & (\gen_4x:0:u_round|x_out[25]~14_combout\ & (reg_x(16) $ 
-- (\gen_4x:0:u_round|x_out[18]~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(23),
	datab => reg_x(16),
	datac => \gen_4x:0:u_round|x_out[25]~14_combout\,
	datad => \gen_4x:0:u_round|x_out[18]~15_combout\,
	combout => \gen_4x:1:u_round|f_out~4_combout\);

-- Location: LCCOMB_X30_Y23_N22
\gen_4x:3:u_round|x_out[26]~86\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[26]~86_combout\ = \gen_4x:3:u_round|x_out[26]~85_combout\ $ (\gen_4x:1:u_round|f_out~4_combout\ $ (((\gen_4x:1:u_round|x_out\(16) & \gen_4x:1:u_round|x_out\(23)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[26]~85_combout\,
	datab => \gen_4x:1:u_round|f_out~4_combout\,
	datac => \gen_4x:1:u_round|x_out\(16),
	datad => \gen_4x:1:u_round|x_out\(23),
	combout => \gen_4x:3:u_round|x_out[26]~86_combout\);

-- Location: LCCOMB_X30_Y23_N16
\gen_4x:3:u_round|x_out[26]~87\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[26]~87_combout\ = \gen_4x:2:u_round|x_out[24]~63_combout\ $ (\gen_4x:3:u_round|x_out[26]~86_combout\ $ (((\gen_4x:2:u_round|x_out[25]~66_combout\ & \gen_4x:2:u_round|x_out[18]~51_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[24]~63_combout\,
	datab => \gen_4x:2:u_round|x_out[25]~66_combout\,
	datac => \gen_4x:3:u_round|x_out[26]~86_combout\,
	datad => \gen_4x:2:u_round|x_out[18]~51_combout\,
	combout => \gen_4x:3:u_round|x_out[26]~87_combout\);

-- Location: LCCOMB_X30_Y23_N10
\reg_x[26]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[26]~feeder_combout\ = \gen_4x:3:u_round|x_out[26]~87_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[26]~87_combout\,
	combout => \reg_x[26]~feeder_combout\);

-- Location: IOIBUF_X38_Y0_N1
\plaintext[58]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(58),
	o => \plaintext[58]~input_o\);

-- Location: FF_X30_Y23_N11
\reg_x[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[26]~feeder_combout\,
	asdata => \plaintext[58]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(26));

-- Location: LCCOMB_X30_Y28_N8
\gen_4x:2:u_round|x_out[0]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[0]~7_combout\ = reg_k2(0) $ (reg_x(26) $ (\gen_4x:2:u_round|x_out[28]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k2(0),
	datac => reg_x(26),
	datad => \gen_4x:2:u_round|x_out[28]~6_combout\,
	combout => \gen_4x:2:u_round|x_out[0]~7_combout\);

-- Location: LCCOMB_X28_Y25_N26
\gen_4x:1:u_round|x_out[31]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out[31]~2_combout\ = reg_x(27) $ (reg_x(31) $ (\gen_4x:0:u_round|x_out[29]~5_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_x(27),
	datac => reg_x(31),
	datad => \gen_4x:0:u_round|x_out[29]~5_combout\,
	combout => \gen_4x:1:u_round|x_out[31]~2_combout\);

-- Location: LCCOMB_X29_Y25_N18
\gen_4x:1:u_round|f_out~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~0_combout\ = (reg_x(21) & (!\gen_4x:0:u_round|x_out[23]~0_combout\ & (reg_x(28) $ (\gen_4x:0:u_round|x_out[30]~4_combout\)))) # (!reg_x(21) & (\gen_4x:0:u_round|x_out[23]~0_combout\ & (reg_x(28) $ 
-- (\gen_4x:0:u_round|x_out[30]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(21),
	datab => reg_x(28),
	datac => \gen_4x:0:u_round|x_out[30]~4_combout\,
	datad => \gen_4x:0:u_round|x_out[23]~0_combout\,
	combout => \gen_4x:1:u_round|f_out~0_combout\);

-- Location: LCCOMB_X29_Y25_N12
\gen_4x:1:u_round|x_out[31]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(31) = reg_k1(31) $ (\gen_4x:1:u_round|x_out[31]~2_combout\ $ (\gen_4x:1:u_round|f_out~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(31),
	datac => \gen_4x:1:u_round|x_out[31]~2_combout\,
	datad => \gen_4x:1:u_round|f_out~0_combout\,
	combout => \gen_4x:1:u_round|x_out\(31));

-- Location: LCCOMB_X29_Y25_N14
\gen_4x:2:u_round|x_out[0]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[0]~8_combout\ = \gen_4x:2:u_round|x_out[0]~7_combout\ $ (((\gen_4x:1:u_round|x_out\(31) & (\gen_4x:1:u_round|x_out[24]~0_combout\ $ (\gen_4x:1:u_round|x_out[24]~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out[24]~0_combout\,
	datab => \gen_4x:1:u_round|x_out[24]~1_combout\,
	datac => \gen_4x:2:u_round|x_out[0]~7_combout\,
	datad => \gen_4x:1:u_round|x_out\(31),
	combout => \gen_4x:2:u_round|x_out[0]~8_combout\);

-- Location: LCCOMB_X30_Y25_N10
\gen_4x:3:u_round|x_out[2]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[2]~22_combout\ = reg_x(30) $ (\gen_4x:2:u_round|x_out[0]~80_combout\ $ (reg_k3(2) $ (\gen_4x:2:u_round|x_out[0]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(30),
	datab => \gen_4x:2:u_round|x_out[0]~80_combout\,
	datac => reg_k3(2),
	datad => \gen_4x:2:u_round|x_out[0]~8_combout\,
	combout => \gen_4x:3:u_round|x_out[2]~22_combout\);

-- Location: LCCOMB_X31_Y28_N12
\gen_4x:3:u_round|x_out[2]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[2]~23_combout\ = \gen_4x:1:u_round|x_out[2]~7_combout\ $ (\gen_4x:3:u_round|x_out[2]~22_combout\ $ (((\gen_4x:2:u_round|x_out[26]~68_combout\ & \gen_4x:2:u_round|x_out[1]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[26]~68_combout\,
	datab => \gen_4x:1:u_round|x_out[2]~7_combout\,
	datac => \gen_4x:3:u_round|x_out[2]~22_combout\,
	datad => \gen_4x:2:u_round|x_out[1]~12_combout\,
	combout => \gen_4x:3:u_round|x_out[2]~23_combout\);

-- Location: LCCOMB_X31_Y28_N16
\reg_x[2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[2]~feeder_combout\ = \gen_4x:3:u_round|x_out[2]~23_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[2]~23_combout\,
	combout => \reg_x[2]~feeder_combout\);

-- Location: IOIBUF_X53_Y12_N1
\plaintext[34]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(34),
	o => \plaintext[34]~input_o\);

-- Location: FF_X31_Y28_N17
\reg_x[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[2]~feeder_combout\,
	asdata => \plaintext[34]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(2));

-- Location: LCCOMB_X31_Y26_N12
\gen_4x:3:u_round|x_out[6]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[6]~9_combout\ = reg_k1(6) $ (reg_x(2) $ (((\gen_4x:0:u_round|x_out[5]~28_combout\ & \gen_4x:0:u_round|x_out[30]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(6),
	datab => reg_x(2),
	datac => \gen_4x:0:u_round|x_out[5]~28_combout\,
	datad => \gen_4x:0:u_round|x_out[30]~6_combout\,
	combout => \gen_4x:3:u_round|x_out[6]~9_combout\);

-- Location: LCCOMB_X32_Y24_N24
\gen_4x:3:u_round|x_out[6]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[6]~34_combout\ = reg_x(6) $ (reg_k3(6) $ (\gen_4x:3:u_round|x_out[6]~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(6),
	datac => reg_k3(6),
	datad => \gen_4x:3:u_round|x_out[6]~9_combout\,
	combout => \gen_4x:3:u_round|x_out[6]~34_combout\);

-- Location: LCCOMB_X28_Y23_N20
\gen_4x:0:u_round|x_out[20]~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[20]~45_combout\ = reg_k0(20) $ (!reg_y(20))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k0(20),
	datad => reg_y(20),
	combout => \gen_4x:0:u_round|x_out[20]~45_combout\);

-- Location: LCCOMB_X28_Y23_N18
\gen_4x:0:u_round|x_out[20]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[20]~46_combout\ = reg_x(18) $ (\gen_4x:0:u_round|x_out[20]~45_combout\ $ (((!reg_x(12)) # (!reg_x(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(18),
	datab => \gen_4x:0:u_round|x_out[20]~45_combout\,
	datac => reg_x(19),
	datad => reg_x(12),
	combout => \gen_4x:0:u_round|x_out[20]~46_combout\);

-- Location: LCCOMB_X29_Y24_N20
\gen_4x:3:u_round|x_out[28]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[28]~16_combout\ = reg_x(24) $ (reg_k1(28) $ (((\gen_4x:0:u_round|x_out[20]~46_combout\ & \gen_4x:0:u_round|x_out[27]~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(24),
	datab => reg_k1(28),
	datac => \gen_4x:0:u_round|x_out[20]~46_combout\,
	datad => \gen_4x:0:u_round|x_out[27]~22_combout\,
	combout => \gen_4x:3:u_round|x_out[28]~16_combout\);

-- Location: LCCOMB_X29_Y24_N4
\gen_4x:1:u_round|x_out[22]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(22) = \gen_4x:0:u_round|x_out[20]~46_combout\ $ (reg_x(22) $ (reg_k1(22) $ (\gen_4x:1:u_round|f_out~20_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[20]~46_combout\,
	datab => reg_x(22),
	datac => reg_k1(22),
	datad => \gen_4x:1:u_round|f_out~20_combout\,
	combout => \gen_4x:1:u_round|x_out\(22));

-- Location: LCCOMB_X29_Y24_N22
\gen_4x:2:u_round|x_out[30]~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[30]~76_combout\ = \gen_4x:2:u_round|x_out[30]~75_combout\ $ (\gen_4x:3:u_round|x_out[28]~16_combout\ $ (((\gen_4x:1:u_round|x_out\(22) & \gen_4x:1:u_round|x_out\(29)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[30]~75_combout\,
	datab => \gen_4x:3:u_round|x_out[28]~16_combout\,
	datac => \gen_4x:1:u_round|x_out\(22),
	datad => \gen_4x:1:u_round|x_out\(29),
	combout => \gen_4x:2:u_round|x_out[30]~76_combout\);

-- Location: LCCOMB_X29_Y24_N28
\gen_4x:2:u_round|x_out[30]~83\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[30]~83_combout\ = \gen_4x:2:u_round|x_out[30]~76_combout\ $ (\gen_4x:0:u_round|x_out[30]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \gen_4x:2:u_round|x_out[30]~76_combout\,
	datad => \gen_4x:0:u_round|x_out[30]~4_combout\,
	combout => \gen_4x:2:u_round|x_out[30]~83_combout\);

-- Location: LCCOMB_X29_Y24_N18
\gen_4x:3:u_round|x_out[6]~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[6]~35_combout\ = \gen_4x:2:u_round|x_out[4]~82_combout\ $ (\gen_4x:3:u_round|x_out[6]~34_combout\ $ (((\gen_4x:2:u_round|x_out[5]~23_combout\ & \gen_4x:2:u_round|x_out[30]~83_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[4]~82_combout\,
	datab => \gen_4x:3:u_round|x_out[6]~34_combout\,
	datac => \gen_4x:2:u_round|x_out[5]~23_combout\,
	datad => \gen_4x:2:u_round|x_out[30]~83_combout\,
	combout => \gen_4x:3:u_round|x_out[6]~35_combout\);

-- Location: LCCOMB_X29_Y24_N0
\reg_x[6]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[6]~feeder_combout\ = \gen_4x:3:u_round|x_out[6]~35_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[6]~35_combout\,
	combout => \reg_x[6]~feeder_combout\);

-- Location: IOIBUF_X36_Y0_N1
\plaintext[38]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(38),
	o => \plaintext[38]~input_o\);

-- Location: FF_X29_Y24_N1
\reg_x[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[6]~feeder_combout\,
	asdata => \plaintext[38]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(6));

-- Location: LCCOMB_X28_Y25_N0
\gen_4x:0:u_round|x_out[7]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[7]~29_combout\ = reg_k0(7) $ (reg_y(7) $ (((reg_x(31) & reg_x(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(7),
	datab => reg_y(7),
	datac => reg_x(31),
	datad => reg_x(6),
	combout => \gen_4x:0:u_round|x_out[7]~29_combout\);

-- Location: LCCOMB_X29_Y27_N20
\gen_4x:2:u_round|x_out[11]~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[11]~35_combout\ = reg_x(5) $ (reg_k2(11) $ (\gen_4x:0:u_round|x_out[7]~29_combout\ $ (\gen_4x:3:u_round|x_out[9]~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(5),
	datab => reg_k2(11),
	datac => \gen_4x:0:u_round|x_out[7]~29_combout\,
	datad => \gen_4x:3:u_round|x_out[9]~10_combout\,
	combout => \gen_4x:2:u_round|x_out[11]~35_combout\);

-- Location: LCCOMB_X30_Y23_N4
\gen_4x:2:u_round|x_out[11]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[11]~36_combout\ = \gen_4x:0:u_round|x_out[11]~35_combout\ $ (\gen_4x:2:u_round|x_out[11]~35_combout\ $ (((\gen_4x:1:u_round|x_out\(10) & \gen_4x:1:u_round|x_out\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(10),
	datab => \gen_4x:0:u_round|x_out[11]~35_combout\,
	datac => \gen_4x:2:u_round|x_out[11]~35_combout\,
	datad => \gen_4x:1:u_round|x_out\(3),
	combout => \gen_4x:2:u_round|x_out[11]~36_combout\);

-- Location: LCCOMB_X30_Y23_N24
\gen_4x:3:u_round|x_out[19]~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[19]~66_combout\ = \gen_4x:3:u_round|x_out[19]~65_combout\ $ (\gen_4x:2:u_round|x_out[17]~49_combout\ $ (((\gen_4x:2:u_round|x_out[11]~36_combout\ & \gen_4x:2:u_round|x_out[18]~51_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[19]~65_combout\,
	datab => \gen_4x:2:u_round|x_out[11]~36_combout\,
	datac => \gen_4x:2:u_round|x_out[17]~49_combout\,
	datad => \gen_4x:2:u_round|x_out[18]~51_combout\,
	combout => \gen_4x:3:u_round|x_out[19]~66_combout\);

-- Location: LCCOMB_X30_Y23_N8
\reg_x[19]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[19]~feeder_combout\ = \gen_4x:3:u_round|x_out[19]~66_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[19]~66_combout\,
	combout => \reg_x[19]~feeder_combout\);

-- Location: IOIBUF_X45_Y34_N8
\plaintext[51]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(51),
	o => \plaintext[51]~input_o\);

-- Location: FF_X30_Y23_N9
\reg_x[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[19]~feeder_combout\,
	asdata => \plaintext[51]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(19));

-- Location: LCCOMB_X30_Y23_N6
\gen_4x:2:u_round|x_out[27]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[27]~17_combout\ = reg_y(27) $ (reg_k0(27) $ (((reg_x(26) & reg_x(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(26),
	datab => reg_y(27),
	datac => reg_x(19),
	datad => reg_k0(27),
	combout => \gen_4x:2:u_round|x_out[27]~17_combout\);

-- Location: LCCOMB_X30_Y26_N20
\gen_4x:0:u_round|x_out[24]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[24]~10_combout\ = (!reg_x(16)) # (!reg_x(23))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(23),
	datad => reg_x(16),
	combout => \gen_4x:0:u_round|x_out[24]~10_combout\);

-- Location: LCCOMB_X30_Y26_N6
\gen_4x:0:u_round|x_out[24]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[24]~11_combout\ = reg_y(24) $ (reg_k0(24) $ (reg_x(22) $ (!\gen_4x:0:u_round|x_out[24]~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_y(24),
	datab => reg_k0(24),
	datac => reg_x(22),
	datad => \gen_4x:0:u_round|x_out[24]~10_combout\,
	combout => \gen_4x:0:u_round|x_out[24]~11_combout\);

-- Location: LCCOMB_X27_Y26_N6
\gen_4x:1:u_round|x_out[26]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(26) = reg_x(26) $ (reg_k1(26) $ (\gen_4x:0:u_round|x_out[24]~11_combout\ $ (\gen_4x:1:u_round|f_out~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(26),
	datab => reg_k1(26),
	datac => \gen_4x:0:u_round|x_out[24]~11_combout\,
	datad => \gen_4x:1:u_round|f_out~4_combout\,
	combout => \gen_4x:1:u_round|x_out\(26));

-- Location: LCCOMB_X30_Y26_N18
\gen_4x:2:u_round|x_out[27]~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[27]~70_combout\ = \gen_4x:2:u_round|x_out[27]~69_combout\ $ (\gen_4x:2:u_round|x_out[27]~17_combout\ $ (((\gen_4x:1:u_round|x_out\(19) & \gen_4x:1:u_round|x_out\(26)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(19),
	datab => \gen_4x:2:u_round|x_out[27]~69_combout\,
	datac => \gen_4x:2:u_round|x_out[27]~17_combout\,
	datad => \gen_4x:1:u_round|x_out\(26),
	combout => \gen_4x:2:u_round|x_out[27]~70_combout\);

-- Location: LCCOMB_X27_Y24_N26
\gen_4x:3:u_round|x_out[3]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[3]~24_combout\ = reg_k1(3) $ (reg_k3(3) $ (reg_x(31) $ (reg_x(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(3),
	datab => reg_k3(3),
	datac => reg_x(31),
	datad => reg_x(3),
	combout => \gen_4x:3:u_round|x_out[3]~24_combout\);

-- Location: LCCOMB_X29_Y23_N10
\gen_4x:3:u_round|x_out[3]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[3]~25_combout\ = \gen_4x:3:u_round|x_out[3]~24_combout\ $ (((\gen_4x:0:u_round|x_out[27]~22_combout\ & (reg_x(0) $ (\gen_4x:0:u_round|x_out[2]~16_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(0),
	datab => \gen_4x:0:u_round|x_out[2]~16_combout\,
	datac => \gen_4x:3:u_round|x_out[3]~24_combout\,
	datad => \gen_4x:0:u_round|x_out[27]~22_combout\,
	combout => \gen_4x:3:u_round|x_out[3]~25_combout\);

-- Location: LCCOMB_X29_Y28_N16
\gen_4x:3:u_round|x_out[3]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[3]~26_combout\ = \gen_4x:3:u_round|x_out[3]~25_combout\ $ (\gen_4x:2:u_round|x_out[1]~11_combout\ $ (((\gen_4x:1:u_round|x_out\(25) & \gen_4x:1:u_round|x_out\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(25),
	datab => \gen_4x:3:u_round|x_out[3]~25_combout\,
	datac => \gen_4x:2:u_round|x_out[1]~11_combout\,
	datad => \gen_4x:1:u_round|x_out\(0),
	combout => \gen_4x:3:u_round|x_out[3]~26_combout\);

-- Location: LCCOMB_X29_Y28_N4
\gen_4x:3:u_round|x_out[3]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[3]~27_combout\ = \gen_4x:3:u_round|x_out[3]~26_combout\ $ (((\gen_4x:2:u_round|x_out[2]~14_combout\ & \gen_4x:2:u_round|x_out[27]~70_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[2]~14_combout\,
	datab => \gen_4x:2:u_round|x_out[27]~70_combout\,
	datad => \gen_4x:3:u_round|x_out[3]~26_combout\,
	combout => \gen_4x:3:u_round|x_out[3]~27_combout\);

-- Location: IOIBUF_X9_Y34_N22
\plaintext[35]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(35),
	o => \plaintext[35]~input_o\);

-- Location: FF_X29_Y28_N5
\reg_x[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_round|x_out[3]~27_combout\,
	asdata => \plaintext[35]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(3));

-- Location: LCCOMB_X30_Y24_N14
\gen_4x:0:u_round|x_out[4]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[4]~24_combout\ = reg_y(4) $ (reg_k0(4) $ (((reg_x(3) & reg_x(28)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_y(4),
	datab => reg_x(3),
	datac => reg_x(28),
	datad => reg_k0(4),
	combout => \gen_4x:0:u_round|x_out[4]~24_combout\);

-- Location: LCCOMB_X28_Y24_N20
\gen_4x:2:u_round|x_out[4]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[4]~19_combout\ = \gen_4x:2:u_round|x_out[4]~18_combout\ $ (\gen_4x:0:u_round|x_out[4]~24_combout\ $ (((\gen_4x:1:u_round|x_out\(3) & \gen_4x:1:u_round|x_out\(28)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(3),
	datab => \gen_4x:2:u_round|x_out[4]~18_combout\,
	datac => \gen_4x:0:u_round|x_out[4]~24_combout\,
	datad => \gen_4x:1:u_round|x_out\(28),
	combout => \gen_4x:2:u_round|x_out[4]~19_combout\);

-- Location: LCCOMB_X30_Y24_N8
\gen_4x:3:u_round|x_out[12]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[12]~50_combout\ = \gen_4x:3:u_round|x_out[12]~49_combout\ $ (((\gen_4x:2:u_round|x_out[4]~19_combout\ & \gen_4x:2:u_round|x_out[11]~36_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[12]~49_combout\,
	datab => \gen_4x:2:u_round|x_out[4]~19_combout\,
	datad => \gen_4x:2:u_round|x_out[11]~36_combout\,
	combout => \gen_4x:3:u_round|x_out[12]~50_combout\);

-- Location: IOIBUF_X53_Y30_N1
\plaintext[44]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(44),
	o => \plaintext[44]~input_o\);

-- Location: FF_X30_Y24_N9
\reg_x[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:3:u_round|x_out[12]~50_combout\,
	asdata => \plaintext[44]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(12));

-- Location: LCCOMB_X28_Y25_N2
\gen_4x:1:u_round|f_out~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~14_combout\ = (reg_x(5) & (!\gen_4x:0:u_round|x_out[7]~29_combout\ & (reg_x(12) $ (\gen_4x:0:u_round|x_out[14]~38_combout\)))) # (!reg_x(5) & (\gen_4x:0:u_round|x_out[7]~29_combout\ & (reg_x(12) $ 
-- (\gen_4x:0:u_round|x_out[14]~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(5),
	datab => reg_x(12),
	datac => \gen_4x:0:u_round|x_out[7]~29_combout\,
	datad => \gen_4x:0:u_round|x_out[14]~38_combout\,
	combout => \gen_4x:1:u_round|f_out~14_combout\);

-- Location: LCCOMB_X32_Y25_N18
\gen_4x:3:u_round|x_out[15]~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[15]~55_combout\ = reg_x(11) $ (\gen_4x:1:u_round|f_out~14_combout\ $ (reg_k3(15) $ (\gen_4x:1:u_round|x_out[15]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(11),
	datab => \gen_4x:1:u_round|f_out~14_combout\,
	datac => reg_k3(15),
	datad => \gen_4x:1:u_round|x_out[15]~5_combout\,
	combout => \gen_4x:3:u_round|x_out[15]~55_combout\);

-- Location: LCCOMB_X29_Y25_N6
\gen_4x:2:u_round|x_out[13]~90\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[13]~90_combout\ = \gen_4x:2:u_round|x_out[13]~39_combout\ $ (((\gen_4x:1:u_round|x_out\(5) & \gen_4x:1:u_round|x_out\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(5),
	datac => \gen_4x:1:u_round|x_out\(12),
	datad => \gen_4x:2:u_round|x_out[13]~39_combout\,
	combout => \gen_4x:2:u_round|x_out[13]~90_combout\);

-- Location: LCCOMB_X31_Y25_N10
\gen_4x:3:u_round|x_out[15]~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[15]~56_combout\ = \gen_4x:3:u_round|x_out[15]~55_combout\ $ (\gen_4x:2:u_round|x_out[13]~90_combout\ $ (((\gen_4x:2:u_round|x_out[7]~85_combout\ & \gen_4x:2:u_round|x_out[14]~42_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[7]~85_combout\,
	datab => \gen_4x:3:u_round|x_out[15]~55_combout\,
	datac => \gen_4x:2:u_round|x_out[13]~90_combout\,
	datad => \gen_4x:2:u_round|x_out[14]~42_combout\,
	combout => \gen_4x:3:u_round|x_out[15]~56_combout\);

-- Location: LCCOMB_X31_Y25_N12
\reg_x[15]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[15]~feeder_combout\ = \gen_4x:3:u_round|x_out[15]~56_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[15]~56_combout\,
	combout => \reg_x[15]~feeder_combout\);

-- Location: IOIBUF_X0_Y14_N1
\plaintext[47]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(47),
	o => \plaintext[47]~input_o\);

-- Location: FF_X31_Y25_N13
\reg_x[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[15]~feeder_combout\,
	asdata => \plaintext[47]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(15));

-- Location: LCCOMB_X30_Y27_N12
\gen_4x:1:u_round|f_out~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~17_combout\ = (\gen_4x:0:u_round|x_out[17]~9_combout\ & (!reg_x(15) & (reg_x(8) $ (\gen_4x:0:u_round|x_out[10]~34_combout\)))) # (!\gen_4x:0:u_round|x_out[17]~9_combout\ & (reg_x(15) & (reg_x(8) $ 
-- (\gen_4x:0:u_round|x_out[10]~34_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[17]~9_combout\,
	datab => reg_x(8),
	datac => \gen_4x:0:u_round|x_out[10]~34_combout\,
	datad => reg_x(15),
	combout => \gen_4x:1:u_round|f_out~17_combout\);

-- Location: LCCOMB_X30_Y27_N20
\gen_4x:2:u_round|x_out[20]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[20]~54_combout\ = reg_k1(18) $ (\gen_4x:0:u_round|x_out[16]~2_combout\ $ (reg_k2(20) $ (\gen_4x:1:u_round|f_out~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(18),
	datab => \gen_4x:0:u_round|x_out[16]~2_combout\,
	datac => reg_k2(20),
	datad => \gen_4x:1:u_round|f_out~17_combout\,
	combout => \gen_4x:2:u_round|x_out[20]~54_combout\);

-- Location: LCCOMB_X30_Y26_N0
\gen_4x:1:u_round|x_out[19]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(19) = reg_x(19) $ (reg_x(15) $ (\gen_4x:0:u_round|x_out[17]~9_combout\ $ (\gen_4x:3:u_round|x_out[19]~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(19),
	datab => reg_x(15),
	datac => \gen_4x:0:u_round|x_out[17]~9_combout\,
	datad => \gen_4x:3:u_round|x_out[19]~15_combout\,
	combout => \gen_4x:1:u_round|x_out\(19));

-- Location: LCCOMB_X30_Y27_N18
\gen_4x:2:u_round|x_out[20]~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[20]~55_combout\ = \gen_4x:0:u_round|x_out[20]~23_combout\ $ (\gen_4x:2:u_round|x_out[20]~54_combout\ $ (((\gen_4x:1:u_round|x_out\(12) & \gen_4x:1:u_round|x_out\(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[20]~23_combout\,
	datab => \gen_4x:2:u_round|x_out[20]~54_combout\,
	datac => \gen_4x:1:u_round|x_out\(12),
	datad => \gen_4x:1:u_round|x_out\(19),
	combout => \gen_4x:2:u_round|x_out[20]~55_combout\);

-- Location: LCCOMB_X28_Y23_N2
\reg_y~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~20_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[20]~55_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[20]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ctrl|state.INICIO~q\,
	datac => \plaintext[20]~input_o\,
	datad => \gen_4x:2:u_round|x_out[20]~55_combout\,
	combout => \reg_y~20_combout\);

-- Location: FF_X28_Y23_N3
\reg_y[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~20_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(20));

-- Location: LCCOMB_X28_Y23_N0
\gen_4x:0:u_round|x_out[20]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[20]~23_combout\ = reg_k0(20) $ (reg_y(20) $ (((reg_x(19) & reg_x(12)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(20),
	datab => reg_y(20),
	datac => reg_x(19),
	datad => reg_x(12),
	combout => \gen_4x:0:u_round|x_out[20]~23_combout\);

-- Location: LCCOMB_X27_Y24_N20
\gen_4x:3:u_round|x_out[28]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[28]~6_combout\ = reg_k1(28) $ (((\gen_4x:0:u_round|x_out[27]~22_combout\ & (reg_x(18) $ (\gen_4x:0:u_round|x_out[20]~23_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011001101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[27]~22_combout\,
	datab => reg_k1(28),
	datac => reg_x(18),
	datad => \gen_4x:0:u_round|x_out[20]~23_combout\,
	combout => \gen_4x:3:u_round|x_out[28]~6_combout\);

-- Location: LCCOMB_X27_Y24_N22
\gen_4x:1:u_round|x_out[28]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(28) = reg_x(24) $ (\gen_4x:3:u_round|x_out[28]~6_combout\ $ (reg_x(28) $ (\gen_4x:0:u_round|x_out[26]~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(24),
	datab => \gen_4x:3:u_round|x_out[28]~6_combout\,
	datac => reg_x(28),
	datad => \gen_4x:0:u_round|x_out[26]~18_combout\,
	combout => \gen_4x:1:u_round|x_out\(28));

-- Location: LCCOMB_X28_Y24_N14
\gen_4x:2:u_round|x_out[4]~82\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[4]~82_combout\ = \gen_4x:2:u_round|x_out[4]~18_combout\ $ (((\gen_4x:1:u_round|x_out\(3) & \gen_4x:1:u_round|x_out\(28))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(3),
	datac => \gen_4x:2:u_round|x_out[4]~18_combout\,
	datad => \gen_4x:1:u_round|x_out\(28),
	combout => \gen_4x:2:u_round|x_out[4]~82_combout\);

-- Location: LCCOMB_X27_Y26_N4
\gen_4x:0:u_round|x_out[31]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[31]~13_combout\ = reg_x(29) $ (\gen_4x:0:u_round|x_out[31]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(29),
	datad => \gen_4x:0:u_round|x_out[31]~8_combout\,
	combout => \gen_4x:0:u_round|x_out[31]~13_combout\);

-- Location: LCCOMB_X28_Y26_N26
\gen_4x:1:u_round|f_out~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~3_combout\ = (reg_x(30) & (!\gen_4x:2:u_round|x_out[0]~9_combout\ & (reg_x(23) $ (\gen_4x:0:u_round|x_out[25]~14_combout\)))) # (!reg_x(30) & (\gen_4x:2:u_round|x_out[0]~9_combout\ & (reg_x(23) $ 
-- (\gen_4x:0:u_round|x_out[25]~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(30),
	datab => \gen_4x:2:u_round|x_out[0]~9_combout\,
	datac => reg_x(23),
	datad => \gen_4x:0:u_round|x_out[25]~14_combout\,
	combout => \gen_4x:1:u_round|f_out~3_combout\);

-- Location: LCCOMB_X27_Y26_N16
\gen_4x:2:u_round|x_out[3]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[3]~15_combout\ = reg_k1(1) $ (\gen_4x:0:u_round|x_out[31]~13_combout\ $ (reg_k2(3) $ (\gen_4x:1:u_round|f_out~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(1),
	datab => \gen_4x:0:u_round|x_out[31]~13_combout\,
	datac => reg_k2(3),
	datad => \gen_4x:1:u_round|f_out~3_combout\,
	combout => \gen_4x:2:u_round|x_out[3]~15_combout\);

-- Location: LCCOMB_X27_Y25_N4
\gen_4x:3:u_round|x_out[5]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[5]~30_combout\ = reg_k3(5) $ (reg_k1(5) $ (reg_x(1) $ (!reg_x(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(5),
	datab => reg_k1(5),
	datac => reg_x(1),
	datad => reg_x(5),
	combout => \gen_4x:3:u_round|x_out[5]~30_combout\);

-- Location: LCCOMB_X27_Y25_N14
\gen_4x:3:u_round|x_out[5]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[5]~31_combout\ = \gen_4x:3:u_round|x_out[5]~30_combout\ $ (!\gen_4x:1:u_round|f_out~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \gen_4x:3:u_round|x_out[5]~30_combout\,
	datad => \gen_4x:1:u_round|f_out~8_combout\,
	combout => \gen_4x:3:u_round|x_out[5]~31_combout\);

-- Location: LCCOMB_X27_Y26_N28
\gen_4x:3:u_round|x_out[5]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[5]~32_combout\ = \gen_4x:2:u_round|x_out[3]~15_combout\ $ (\gen_4x:3:u_round|x_out[5]~31_combout\ $ (((\gen_4x:1:u_round|x_out\(27) & \gen_4x:1:u_round|x_out\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(27),
	datab => \gen_4x:2:u_round|x_out[3]~15_combout\,
	datac => \gen_4x:1:u_round|x_out\(2),
	datad => \gen_4x:3:u_round|x_out[5]~31_combout\,
	combout => \gen_4x:3:u_round|x_out[5]~32_combout\);

-- Location: LCCOMB_X28_Y24_N24
\gen_4x:3:u_round|x_out[5]~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[5]~33_combout\ = \gen_4x:3:u_round|x_out[5]~32_combout\ $ (((\gen_4x:2:u_round|x_out[29]~74_combout\ & (\gen_4x:0:u_round|x_out[4]~24_combout\ $ (\gen_4x:2:u_round|x_out[4]~82_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111101100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[4]~24_combout\,
	datab => \gen_4x:2:u_round|x_out[4]~82_combout\,
	datac => \gen_4x:2:u_round|x_out[29]~74_combout\,
	datad => \gen_4x:3:u_round|x_out[5]~32_combout\,
	combout => \gen_4x:3:u_round|x_out[5]~33_combout\);

-- Location: LCCOMB_X28_Y24_N0
\reg_x[5]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[5]~feeder_combout\ = \gen_4x:3:u_round|x_out[5]~33_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[5]~33_combout\,
	combout => \reg_x[5]~feeder_combout\);

-- Location: IOIBUF_X0_Y24_N15
\plaintext[37]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(37),
	o => \plaintext[37]~input_o\);

-- Location: FF_X28_Y24_N1
\reg_x[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[5]~feeder_combout\,
	asdata => \plaintext[37]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(5));

-- Location: IOIBUF_X0_Y8_N22
\plaintext[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(6),
	o => \plaintext[6]~input_o\);

-- Location: LCCOMB_X30_Y25_N22
\gen_4x:2:u_round|x_out[6]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[6]~24_combout\ = reg_k2(6) $ (\gen_4x:0:u_round|x_out[2]~16_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(6),
	datac => \gen_4x:0:u_round|x_out[2]~16_combout\,
	combout => \gen_4x:2:u_round|x_out[6]~24_combout\);

-- Location: LCCOMB_X30_Y25_N24
\gen_4x:2:u_round|x_out[6]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[6]~25_combout\ = \gen_4x:3:u_round|x_out[4]~8_combout\ $ (\gen_4x:2:u_round|x_out[6]~24_combout\ $ (((\gen_4x:1:u_round|x_out\(30) & \gen_4x:1:u_round|x_out\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[4]~8_combout\,
	datab => \gen_4x:1:u_round|x_out\(30),
	datac => \gen_4x:2:u_round|x_out[6]~24_combout\,
	datad => \gen_4x:1:u_round|x_out\(5),
	combout => \gen_4x:2:u_round|x_out[6]~25_combout\);

-- Location: LCCOMB_X28_Y24_N26
\reg_y~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~6_combout\ = (\u_ctrl|state.INICIO~q\ & (\gen_4x:2:u_round|x_out[6]~26_combout\ $ (((\gen_4x:2:u_round|x_out[6]~25_combout\))))) # (!\u_ctrl|state.INICIO~q\ & (((\plaintext[6]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[6]~26_combout\,
	datab => \plaintext[6]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \gen_4x:2:u_round|x_out[6]~25_combout\,
	combout => \reg_y~6_combout\);

-- Location: FF_X28_Y24_N27
\reg_y[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~6_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(6));

-- Location: LCCOMB_X28_Y24_N6
\gen_4x:2:u_round|x_out[6]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[6]~26_combout\ = reg_y(6) $ (reg_k0(6) $ (((reg_x(30) & reg_x(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(30),
	datab => reg_x(5),
	datac => reg_y(6),
	datad => reg_k0(6),
	combout => \gen_4x:2:u_round|x_out[6]~26_combout\);

-- Location: LCCOMB_X28_Y24_N16
\gen_4x:0:u_round|x_out[6]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[6]~31_combout\ = reg_x(4) $ (\gen_4x:2:u_round|x_out[6]~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(4),
	datad => \gen_4x:2:u_round|x_out[6]~26_combout\,
	combout => \gen_4x:0:u_round|x_out[6]~31_combout\);

-- Location: LCCOMB_X29_Y27_N30
\gen_4x:1:u_round|x_out[8]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(8) = reg_x(8) $ (reg_k1(8) $ (\gen_4x:0:u_round|x_out[6]~31_combout\ $ (\gen_4x:1:u_round|f_out~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(8),
	datab => reg_k1(8),
	datac => \gen_4x:0:u_round|x_out[6]~31_combout\,
	datad => \gen_4x:1:u_round|f_out~10_combout\,
	combout => \gen_4x:1:u_round|x_out\(8));

-- Location: LCCOMB_X26_Y25_N30
\gen_4x:2:u_round|x_out[16]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[16]~46_combout\ = reg_k2(16) $ (reg_x(10) $ (\gen_4x:0:u_round|x_out[12]~36_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k2(16),
	datac => reg_x(10),
	datad => \gen_4x:0:u_round|x_out[12]~36_combout\,
	combout => \gen_4x:2:u_round|x_out[16]~46_combout\);

-- Location: LCCOMB_X29_Y27_N2
\gen_4x:2:u_round|x_out[16]~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[16]~47_combout\ = \gen_4x:2:u_round|x_out[16]~45_combout\ $ (\gen_4x:2:u_round|x_out[16]~46_combout\ $ (((\gen_4x:1:u_round|x_out\(15) & \gen_4x:1:u_round|x_out\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(15),
	datab => \gen_4x:1:u_round|x_out\(8),
	datac => \gen_4x:2:u_round|x_out[16]~45_combout\,
	datad => \gen_4x:2:u_round|x_out[16]~46_combout\,
	combout => \gen_4x:2:u_round|x_out[16]~47_combout\);

-- Location: LCCOMB_X31_Y25_N14
\reg_y~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~16_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:0:u_round|x_out[16]~1_combout\ $ (\gen_4x:2:u_round|x_out[16]~47_combout\)))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[16]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datab => \plaintext[16]~input_o\,
	datac => \gen_4x:0:u_round|x_out[16]~1_combout\,
	datad => \gen_4x:2:u_round|x_out[16]~47_combout\,
	combout => \reg_y~16_combout\);

-- Location: FF_X31_Y25_N15
\reg_y[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~16_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(16));

-- Location: LCCOMB_X26_Y25_N12
\gen_4x:0:u_key|k3_out~107\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_key|k3_out~107_combout\ = reg_k1(16) $ (reg_k3(19) $ (reg_k0(16) $ (!\gen_4x:0:u_key|rot1[16]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(16),
	datab => reg_k3(19),
	datac => reg_k0(16),
	datad => \gen_4x:0:u_key|rot1[16]~6_combout\,
	combout => \gen_4x:0:u_key|k3_out~107_combout\);

-- Location: FF_X26_Y25_N13
\reg_k0[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \gen_4x:0:u_key|k3_out~107_combout\,
	asdata => \key_in[16]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \reg_k0[28]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_k0(16));

-- Location: LCCOMB_X31_Y25_N2
\gen_4x:0:u_round|x_out[16]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[16]~1_combout\ = reg_y(16) $ (reg_k0(16) $ (((reg_x(15) & reg_x(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(15),
	datab => reg_x(8),
	datac => reg_y(16),
	datad => reg_k0(16),
	combout => \gen_4x:0:u_round|x_out[16]~1_combout\);

-- Location: LCCOMB_X31_Y25_N16
\gen_4x:0:u_round|x_out[16]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[16]~2_combout\ = reg_x(14) $ (\gen_4x:0:u_round|x_out[16]~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(14),
	datad => \gen_4x:0:u_round|x_out[16]~1_combout\,
	combout => \gen_4x:0:u_round|x_out[16]~2_combout\);

-- Location: LCCOMB_X30_Y27_N30
\gen_4x:1:u_round|x_out[18]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(18) = reg_k1(18) $ (reg_x(18) $ (\gen_4x:0:u_round|x_out[16]~2_combout\ $ (\gen_4x:1:u_round|f_out~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(18),
	datab => reg_x(18),
	datac => \gen_4x:0:u_round|x_out[16]~2_combout\,
	datad => \gen_4x:1:u_round|f_out~17_combout\,
	combout => \gen_4x:1:u_round|x_out\(18));

-- Location: LCCOMB_X29_Y28_N18
\gen_4x:2:u_round|x_out[26]~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[26]~68_combout\ = \gen_4x:0:u_round|x_out[26]~18_combout\ $ (\gen_4x:2:u_round|x_out[26]~67_combout\ $ (((\gen_4x:1:u_round|x_out\(25) & \gen_4x:1:u_round|x_out\(18)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(25),
	datab => \gen_4x:0:u_round|x_out[26]~18_combout\,
	datac => \gen_4x:1:u_round|x_out\(18),
	datad => \gen_4x:2:u_round|x_out[26]~67_combout\,
	combout => \gen_4x:2:u_round|x_out[26]~68_combout\);

-- Location: LCCOMB_X29_Y28_N2
\reg_y~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~26_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[26]~68_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[26]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datac => \plaintext[26]~input_o\,
	datad => \gen_4x:2:u_round|x_out[26]~68_combout\,
	combout => \reg_y~26_combout\);

-- Location: FF_X29_Y28_N3
\reg_y[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~26_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(26));

-- Location: LCCOMB_X27_Y24_N12
\gen_4x:0:u_round|x_out[26]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[26]~18_combout\ = reg_k0(26) $ (reg_y(26) $ (((reg_x(18) & reg_x(25)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(26),
	datab => reg_x(18),
	datac => reg_x(25),
	datad => reg_y(26),
	combout => \gen_4x:0:u_round|x_out[26]~18_combout\);

-- Location: LCCOMB_X27_Y24_N30
\gen_4x:1:u_round|f_out~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~5_combout\ = (reg_x(24) & (!\gen_4x:0:u_round|x_out[26]~18_combout\ & (reg_x(31) $ (\gen_4x:0:u_round|x_out[1]~12_combout\)))) # (!reg_x(24) & (\gen_4x:0:u_round|x_out[26]~18_combout\ & (reg_x(31) $ 
-- (\gen_4x:0:u_round|x_out[1]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(24),
	datab => reg_x(31),
	datac => \gen_4x:0:u_round|x_out[1]~12_combout\,
	datad => \gen_4x:0:u_round|x_out[26]~18_combout\,
	combout => \gen_4x:1:u_round|f_out~5_combout\);

-- Location: LCCOMB_X27_Y23_N8
\gen_4x:1:u_round|x_out[2]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(2) = reg_x(2) $ (reg_k1(2) $ (\gen_4x:1:u_round|f_out~5_combout\ $ (\gen_4x:0:u_round|x_out[0]~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(2),
	datab => reg_k1(2),
	datac => \gen_4x:1:u_round|f_out~5_combout\,
	datad => \gen_4x:0:u_round|x_out[0]~17_combout\,
	combout => \gen_4x:1:u_round|x_out\(2));

-- Location: LCCOMB_X27_Y26_N26
\gen_4x:2:u_round|x_out[3]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[3]~16_combout\ = \gen_4x:0:u_round|x_out[3]~21_combout\ $ (\gen_4x:2:u_round|x_out[3]~15_combout\ $ (((\gen_4x:1:u_round|x_out\(27) & \gen_4x:1:u_round|x_out\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(27),
	datab => \gen_4x:0:u_round|x_out[3]~21_combout\,
	datac => \gen_4x:1:u_round|x_out\(2),
	datad => \gen_4x:2:u_round|x_out[3]~15_combout\,
	combout => \gen_4x:2:u_round|x_out[3]~16_combout\);

-- Location: LCCOMB_X31_Y28_N20
\reg_y~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~3_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[3]~16_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[3]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \plaintext[3]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \gen_4x:2:u_round|x_out[3]~16_combout\,
	combout => \reg_y~3_combout\);

-- Location: FF_X31_Y28_N21
\reg_y[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~3_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(3));

-- Location: LCCOMB_X31_Y28_N14
\gen_4x:0:u_round|x_out[3]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[3]~21_combout\ = reg_k0(3) $ (reg_y(3) $ (((reg_x(27) & reg_x(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k0(3),
	datab => reg_y(3),
	datac => reg_x(27),
	datad => reg_x(2),
	combout => \gen_4x:0:u_round|x_out[3]~21_combout\);

-- Location: LCCOMB_X31_Y28_N24
\gen_4x:0:u_round|x_out[3]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[3]~26_combout\ = \gen_4x:0:u_round|x_out[3]~21_combout\ $ (reg_x(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \gen_4x:0:u_round|x_out[3]~21_combout\,
	datad => reg_x(1),
	combout => \gen_4x:0:u_round|x_out[3]~26_combout\);

-- Location: LCCOMB_X31_Y28_N6
\gen_4x:3:u_round|x_out[4]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[4]~8_combout\ = reg_x(0) $ (reg_k1(4) $ (((\gen_4x:0:u_round|x_out[28]~27_combout\ & \gen_4x:0:u_round|x_out[3]~26_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(0),
	datab => reg_k1(4),
	datac => \gen_4x:0:u_round|x_out[28]~27_combout\,
	datad => \gen_4x:0:u_round|x_out[3]~26_combout\,
	combout => \gen_4x:3:u_round|x_out[4]~8_combout\);

-- Location: LCCOMB_X27_Y26_N0
\gen_4x:3:u_round|x_out[4]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[4]~28_combout\ = reg_k3(4) $ (reg_x(4) $ (\gen_4x:3:u_round|x_out[4]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_k3(4),
	datac => reg_x(4),
	datad => \gen_4x:3:u_round|x_out[4]~8_combout\,
	combout => \gen_4x:3:u_round|x_out[4]~28_combout\);

-- Location: LCCOMB_X27_Y26_N2
\gen_4x:2:u_round|x_out[2]~81\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[2]~81_combout\ = \gen_4x:2:u_round|x_out[2]~13_combout\ $ (((\gen_4x:1:u_round|x_out\(26) & \gen_4x:1:u_round|x_out\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(26),
	datac => \gen_4x:2:u_round|x_out[2]~13_combout\,
	datad => \gen_4x:1:u_round|x_out\(1),
	combout => \gen_4x:2:u_round|x_out[2]~81_combout\);

-- Location: LCCOMB_X27_Y26_N10
\gen_4x:3:u_round|x_out[4]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[4]~29_combout\ = \gen_4x:3:u_round|x_out[4]~28_combout\ $ (\gen_4x:2:u_round|x_out[2]~81_combout\ $ (((\gen_4x:2:u_round|x_out[28]~72_combout\ & \gen_4x:2:u_round|x_out[3]~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[28]~72_combout\,
	datab => \gen_4x:3:u_round|x_out[4]~28_combout\,
	datac => \gen_4x:2:u_round|x_out[3]~16_combout\,
	datad => \gen_4x:2:u_round|x_out[2]~81_combout\,
	combout => \gen_4x:3:u_round|x_out[4]~29_combout\);

-- Location: LCCOMB_X29_Y26_N26
\reg_x[4]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[4]~feeder_combout\ = \gen_4x:3:u_round|x_out[4]~29_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[4]~29_combout\,
	combout => \reg_x[4]~feeder_combout\);

-- Location: IOIBUF_X53_Y26_N15
\plaintext[36]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(36),
	o => \plaintext[36]~input_o\);

-- Location: FF_X29_Y26_N27
\reg_x[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[4]~feeder_combout\,
	asdata => \plaintext[36]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(4));

-- Location: LCCOMB_X31_Y28_N30
\gen_4x:3:u_round|x_out[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[4]~7_combout\ = reg_k1(4) $ (((\gen_4x:0:u_round|x_out[3]~26_combout\ & (reg_x(26) $ (\gen_4x:2:u_round|x_out[28]~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(26),
	datab => reg_k1(4),
	datac => \gen_4x:2:u_round|x_out[28]~6_combout\,
	datad => \gen_4x:0:u_round|x_out[3]~26_combout\,
	combout => \gen_4x:3:u_round|x_out[4]~7_combout\);

-- Location: LCCOMB_X31_Y27_N22
\gen_4x:1:u_round|x_out[4]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(4) = \gen_4x:0:u_round|x_out[2]~16_combout\ $ (reg_x(4) $ (\gen_4x:3:u_round|x_out[4]~7_combout\ $ (reg_x(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[2]~16_combout\,
	datab => reg_x(4),
	datac => \gen_4x:3:u_round|x_out[4]~7_combout\,
	datad => reg_x(0),
	combout => \gen_4x:1:u_round|x_out\(4));

-- Location: LCCOMB_X31_Y27_N18
\gen_4x:2:u_round|x_out[12]~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[12]~37_combout\ = \gen_4x:0:u_round|x_out[8]~33_combout\ $ (reg_k2(12) $ (reg_k1(10) $ (\gen_4x:1:u_round|f_out~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[8]~33_combout\,
	datab => reg_k2(12),
	datac => reg_k1(10),
	datad => \gen_4x:1:u_round|f_out~11_combout\,
	combout => \gen_4x:2:u_round|x_out[12]~37_combout\);

-- Location: LCCOMB_X31_Y27_N14
\gen_4x:2:u_round|x_out[12]~89\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[12]~89_combout\ = \gen_4x:2:u_round|x_out[12]~37_combout\ $ (((\gen_4x:1:u_round|x_out\(11) & \gen_4x:1:u_round|x_out\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:1:u_round|x_out\(11),
	datac => \gen_4x:1:u_round|x_out\(4),
	datad => \gen_4x:2:u_round|x_out[12]~37_combout\,
	combout => \gen_4x:2:u_round|x_out[12]~89_combout\);

-- Location: LCCOMB_X30_Y25_N16
\gen_4x:2:u_round|x_out[6]~84\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[6]~84_combout\ = \gen_4x:2:u_round|x_out[6]~26_combout\ $ (\gen_4x:2:u_round|x_out[6]~25_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:2:u_round|x_out[6]~26_combout\,
	datad => \gen_4x:2:u_round|x_out[6]~25_combout\,
	combout => \gen_4x:2:u_round|x_out[6]~84_combout\);

-- Location: LCCOMB_X31_Y25_N20
\gen_4x:3:u_round|x_out[14]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[14]~54_combout\ = \gen_4x:3:u_round|x_out[14]~53_combout\ $ (\gen_4x:2:u_round|x_out[12]~89_combout\ $ (((\gen_4x:2:u_round|x_out[6]~84_combout\ & \gen_4x:2:u_round|x_out[13]~40_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[14]~53_combout\,
	datab => \gen_4x:2:u_round|x_out[12]~89_combout\,
	datac => \gen_4x:2:u_round|x_out[6]~84_combout\,
	datad => \gen_4x:2:u_round|x_out[13]~40_combout\,
	combout => \gen_4x:3:u_round|x_out[14]~54_combout\);

-- Location: LCCOMB_X31_Y25_N22
\reg_x[14]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[14]~feeder_combout\ = \gen_4x:3:u_round|x_out[14]~54_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[14]~54_combout\,
	combout => \reg_x[14]~feeder_combout\);

-- Location: IOIBUF_X53_Y25_N1
\plaintext[46]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(46),
	o => \plaintext[46]~input_o\);

-- Location: FF_X31_Y25_N23
\reg_x[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[14]~feeder_combout\,
	asdata => \plaintext[46]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(14));

-- Location: LCCOMB_X29_Y26_N24
\gen_4x:1:u_round|x_out[14]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(14) = \gen_4x:0:u_round|x_out[12]~39_combout\ $ (reg_x(14) $ (reg_k1(14) $ (\gen_4x:1:u_round|f_out~13_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[12]~39_combout\,
	datab => reg_x(14),
	datac => reg_k1(14),
	datad => \gen_4x:1:u_round|f_out~13_combout\,
	combout => \gen_4x:1:u_round|x_out\(14));

-- Location: LCCOMB_X28_Y26_N20
\gen_4x:2:u_round|x_out[22]~95\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[22]~95_combout\ = \gen_4x:2:u_round|x_out[22]~58_combout\ $ (((\gen_4x:1:u_round|x_out\(14) & \gen_4x:1:u_round|x_out\(21))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:1:u_round|x_out\(14),
	datac => \gen_4x:2:u_round|x_out[22]~58_combout\,
	datad => \gen_4x:1:u_round|x_out\(21),
	combout => \gen_4x:2:u_round|x_out[22]~95_combout\);

-- Location: LCCOMB_X31_Y24_N2
\gen_4x:2:u_round|x_out[23]~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[23]~61_combout\ = reg_x(17) $ (\gen_4x:0:u_round|x_out[19]~20_combout\ $ (reg_k2(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_x(17),
	datac => \gen_4x:0:u_round|x_out[19]~20_combout\,
	datad => reg_k2(23),
	combout => \gen_4x:2:u_round|x_out[23]~61_combout\);

-- Location: LCCOMB_X29_Y24_N30
\gen_4x:2:u_round|x_out[23]~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[23]~62_combout\ = \gen_4x:2:u_round|x_out[23]~60_combout\ $ (\gen_4x:2:u_round|x_out[23]~61_combout\ $ (((\gen_4x:1:u_round|x_out\(15) & \gen_4x:1:u_round|x_out\(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[23]~60_combout\,
	datab => \gen_4x:2:u_round|x_out[23]~61_combout\,
	datac => \gen_4x:1:u_round|x_out\(15),
	datad => \gen_4x:1:u_round|x_out\(22),
	combout => \gen_4x:2:u_round|x_out[23]~62_combout\);

-- Location: LCCOMB_X29_Y24_N16
\gen_4x:2:u_round|x_out[23]~94\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[23]~94_combout\ = \gen_4x:0:u_round|x_out[23]~0_combout\ $ (\gen_4x:2:u_round|x_out[23]~62_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:0:u_round|x_out[23]~0_combout\,
	datac => \gen_4x:2:u_round|x_out[23]~62_combout\,
	combout => \gen_4x:2:u_round|x_out[23]~94_combout\);

-- Location: LCCOMB_X28_Y26_N2
\gen_4x:3:u_round|x_out[24]~81\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[24]~81_combout\ = \gen_4x:3:u_round|x_out[24]~80_combout\ $ (\gen_4x:2:u_round|x_out[22]~95_combout\ $ (((\gen_4x:2:u_round|x_out[16]~92_combout\ & \gen_4x:2:u_round|x_out[23]~94_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[24]~80_combout\,
	datab => \gen_4x:2:u_round|x_out[22]~95_combout\,
	datac => \gen_4x:2:u_round|x_out[16]~92_combout\,
	datad => \gen_4x:2:u_round|x_out[23]~94_combout\,
	combout => \gen_4x:3:u_round|x_out[24]~81_combout\);

-- Location: LCCOMB_X28_Y26_N18
\reg_x[24]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[24]~feeder_combout\ = \gen_4x:3:u_round|x_out[24]~81_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[24]~81_combout\,
	combout => \reg_x[24]~feeder_combout\);

-- Location: IOIBUF_X51_Y34_N8
\plaintext[56]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(56),
	o => \plaintext[56]~input_o\);

-- Location: FF_X28_Y26_N19
\reg_x[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[24]~feeder_combout\,
	asdata => \plaintext[56]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(24));

-- Location: LCCOMB_X28_Y26_N0
\gen_4x:2:u_round|x_out[0]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[0]~9_combout\ = reg_y(0) $ (reg_k0(0) $ (((reg_x(24) & reg_x(31)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_y(0),
	datab => reg_x(24),
	datac => reg_k0(0),
	datad => reg_x(31),
	combout => \gen_4x:2:u_round|x_out[0]~9_combout\);

-- Location: LCCOMB_X28_Y26_N12
\gen_4x:1:u_round|f_out~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~10_combout\ = (reg_x(30) & (!\gen_4x:2:u_round|x_out[0]~9_combout\ & (reg_x(5) $ (\gen_4x:0:u_round|x_out[7]~29_combout\)))) # (!reg_x(30) & (\gen_4x:2:u_round|x_out[0]~9_combout\ & (reg_x(5) $ 
-- (\gen_4x:0:u_round|x_out[7]~29_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(30),
	datab => \gen_4x:2:u_round|x_out[0]~9_combout\,
	datac => reg_x(5),
	datad => \gen_4x:0:u_round|x_out[7]~29_combout\,
	combout => \gen_4x:1:u_round|f_out~10_combout\);

-- Location: LCCOMB_X29_Y25_N20
\gen_4x:1:u_round|x_out[6]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out[6]~4_combout\ = reg_x(2) $ (reg_x(6) $ (\gen_4x:0:u_round|x_out[4]~24_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(2),
	datab => reg_x(6),
	datad => \gen_4x:0:u_round|x_out[4]~24_combout\,
	combout => \gen_4x:1:u_round|x_out[6]~4_combout\);

-- Location: LCCOMB_X29_Y25_N30
\gen_4x:1:u_round|x_out[6]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(6) = reg_k1(6) $ (\gen_4x:1:u_round|x_out[6]~4_combout\ $ (((\gen_4x:0:u_round|x_out[30]~6_combout\ & \gen_4x:0:u_round|x_out[5]~28_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[30]~6_combout\,
	datab => reg_k1(6),
	datac => \gen_4x:0:u_round|x_out[5]~28_combout\,
	datad => \gen_4x:1:u_round|x_out[6]~4_combout\,
	combout => \gen_4x:1:u_round|x_out\(6));

-- Location: LCCOMB_X28_Y25_N20
\gen_4x:2:u_round|x_out[7]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[7]~27_combout\ = reg_k1(5) $ (reg_k2(7) $ (\gen_4x:0:u_round|x_out[3]~26_combout\ $ (\gen_4x:1:u_round|f_out~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(5),
	datab => reg_k2(7),
	datac => \gen_4x:0:u_round|x_out[3]~26_combout\,
	datad => \gen_4x:1:u_round|f_out~8_combout\,
	combout => \gen_4x:2:u_round|x_out[7]~27_combout\);

-- Location: LCCOMB_X29_Y25_N0
\gen_4x:2:u_round|x_out[7]~85\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[7]~85_combout\ = \gen_4x:0:u_round|x_out[7]~29_combout\ $ (\gen_4x:2:u_round|x_out[7]~27_combout\ $ (((\gen_4x:1:u_round|x_out\(31) & \gen_4x:1:u_round|x_out\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(31),
	datab => \gen_4x:0:u_round|x_out[7]~29_combout\,
	datac => \gen_4x:1:u_round|x_out\(6),
	datad => \gen_4x:2:u_round|x_out[7]~27_combout\,
	combout => \gen_4x:2:u_round|x_out[7]~85_combout\);

-- Location: LCCOMB_X29_Y25_N26
\gen_4x:3:u_round|x_out[8]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[8]~40_combout\ = (\gen_4x:2:u_round|x_out[7]~85_combout\ & (\gen_4x:2:u_round|x_out[0]~9_combout\ $ (\gen_4x:2:u_round|x_out[0]~80_combout\ $ (\gen_4x:2:u_round|x_out[0]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[0]~9_combout\,
	datab => \gen_4x:2:u_round|x_out[0]~80_combout\,
	datac => \gen_4x:2:u_round|x_out[0]~8_combout\,
	datad => \gen_4x:2:u_round|x_out[7]~85_combout\,
	combout => \gen_4x:3:u_round|x_out[8]~40_combout\);

-- Location: LCCOMB_X29_Y25_N8
\gen_4x:3:u_round|x_out[8]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[8]~41_combout\ = \gen_4x:3:u_round|x_out[8]~39_combout\ $ (\gen_4x:1:u_round|f_out~10_combout\ $ (\gen_4x:3:u_round|x_out[8]~40_combout\ $ (\gen_4x:2:u_round|x_out[6]~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[8]~39_combout\,
	datab => \gen_4x:1:u_round|f_out~10_combout\,
	datac => \gen_4x:3:u_round|x_out[8]~40_combout\,
	datad => \gen_4x:2:u_round|x_out[6]~25_combout\,
	combout => \gen_4x:3:u_round|x_out[8]~41_combout\);

-- Location: LCCOMB_X31_Y25_N4
\reg_x[8]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[8]~feeder_combout\ = \gen_4x:3:u_round|x_out[8]~41_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[8]~41_combout\,
	combout => \reg_x[8]~feeder_combout\);

-- Location: IOIBUF_X0_Y14_N15
\plaintext[40]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(40),
	o => \plaintext[40]~input_o\);

-- Location: FF_X31_Y25_N5
\reg_x[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[8]~feeder_combout\,
	asdata => \plaintext[40]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(8));

-- Location: LCCOMB_X30_Y24_N24
\gen_4x:2:u_round|x_out[14]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[14]~41_combout\ = reg_k2(14) $ (reg_x(8) $ (\gen_4x:3:u_round|x_out[12]~12_combout\ $ (\gen_4x:0:u_round|x_out[10]~34_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(14),
	datab => reg_x(8),
	datac => \gen_4x:3:u_round|x_out[12]~12_combout\,
	datad => \gen_4x:0:u_round|x_out[10]~34_combout\,
	combout => \gen_4x:2:u_round|x_out[14]~41_combout\);

-- Location: LCCOMB_X30_Y24_N18
\gen_4x:2:u_round|x_out[14]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[14]~42_combout\ = \gen_4x:0:u_round|x_out[14]~38_combout\ $ (\gen_4x:2:u_round|x_out[14]~41_combout\ $ (((\gen_4x:1:u_round|x_out\(6) & \gen_4x:1:u_round|x_out\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[14]~38_combout\,
	datab => \gen_4x:2:u_round|x_out[14]~41_combout\,
	datac => \gen_4x:1:u_round|x_out\(6),
	datad => \gen_4x:1:u_round|x_out\(13),
	combout => \gen_4x:2:u_round|x_out[14]~42_combout\);

-- Location: LCCOMB_X28_Y23_N22
\gen_4x:3:u_round|x_out[22]~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[22]~74_combout\ = reg_k3(22) $ (reg_x(18))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_k3(22),
	datad => reg_x(18),
	combout => \gen_4x:3:u_round|x_out[22]~74_combout\);

-- Location: LCCOMB_X30_Y23_N26
\gen_4x:3:u_round|x_out[22]~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[22]~75_combout\ = reg_x(22) $ (\gen_4x:3:u_round|x_out[22]~74_combout\ $ (reg_k1(22) $ (\gen_4x:1:u_round|f_out~20_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(22),
	datab => \gen_4x:3:u_round|x_out[22]~74_combout\,
	datac => reg_k1(22),
	datad => \gen_4x:1:u_round|f_out~20_combout\,
	combout => \gen_4x:3:u_round|x_out[22]~75_combout\);

-- Location: LCCOMB_X30_Y27_N26
\gen_4x:2:u_round|x_out[20]~93\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[20]~93_combout\ = \gen_4x:2:u_round|x_out[20]~54_combout\ $ (((\gen_4x:1:u_round|x_out\(12) & \gen_4x:1:u_round|x_out\(19))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:2:u_round|x_out[20]~54_combout\,
	datac => \gen_4x:1:u_round|x_out\(12),
	datad => \gen_4x:1:u_round|x_out\(19),
	combout => \gen_4x:2:u_round|x_out[20]~93_combout\);

-- Location: LCCOMB_X30_Y24_N12
\gen_4x:3:u_round|x_out[22]~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[22]~76_combout\ = \gen_4x:3:u_round|x_out[22]~75_combout\ $ (\gen_4x:2:u_round|x_out[20]~93_combout\ $ (((\gen_4x:2:u_round|x_out[21]~57_combout\ & \gen_4x:2:u_round|x_out[14]~42_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[21]~57_combout\,
	datab => \gen_4x:2:u_round|x_out[14]~42_combout\,
	datac => \gen_4x:3:u_round|x_out[22]~75_combout\,
	datad => \gen_4x:2:u_round|x_out[20]~93_combout\,
	combout => \gen_4x:3:u_round|x_out[22]~76_combout\);

-- Location: LCCOMB_X30_Y24_N26
\reg_x[22]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[22]~feeder_combout\ = \gen_4x:3:u_round|x_out[22]~76_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[22]~76_combout\,
	combout => \reg_x[22]~feeder_combout\);

-- Location: IOIBUF_X38_Y34_N15
\plaintext[54]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(54),
	o => \plaintext[54]~input_o\);

-- Location: FF_X30_Y24_N27
\reg_x[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[22]~feeder_combout\,
	asdata => \plaintext[54]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(22));

-- Location: IOIBUF_X51_Y34_N1
\plaintext[23]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(23),
	o => \plaintext[23]~input_o\);

-- Location: LCCOMB_X29_Y24_N8
\reg_y~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~23_combout\ = (\u_ctrl|state.INICIO~q\ & (\gen_4x:2:u_round|x_out[23]~62_combout\ $ (((\gen_4x:0:u_round|x_out[23]~0_combout\))))) # (!\u_ctrl|state.INICIO~q\ & (((\plaintext[23]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[23]~62_combout\,
	datab => \plaintext[23]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \gen_4x:0:u_round|x_out[23]~0_combout\,
	combout => \reg_y~23_combout\);

-- Location: FF_X29_Y24_N9
\reg_y[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~23_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(23));

-- Location: LCCOMB_X29_Y25_N16
\gen_4x:0:u_round|x_out[23]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[23]~0_combout\ = reg_k0(23) $ (reg_y(23) $ (((reg_x(15) & reg_x(22)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(15),
	datab => reg_k0(23),
	datac => reg_x(22),
	datad => reg_y(23),
	combout => \gen_4x:0:u_round|x_out[23]~0_combout\);

-- Location: LCCOMB_X28_Y25_N30
\gen_4x:3:u_round|x_out[31]~99\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[31]~99_combout\ = reg_k3(31) $ (reg_x(27) $ (reg_x(31) $ (\gen_4x:3:u_round|x_out[31]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k3(31),
	datab => reg_x(27),
	datac => reg_x(31),
	datad => \gen_4x:3:u_round|x_out[31]~4_combout\,
	combout => \gen_4x:3:u_round|x_out[31]~99_combout\);

-- Location: LCCOMB_X29_Y24_N26
\gen_4x:3:u_round|x_out[31]~100\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[31]~100_combout\ = \gen_4x:3:u_round|x_out[31]~99_combout\ $ (\gen_4x:2:u_round|x_out[29]~73_combout\ $ (((\gen_4x:1:u_round|x_out\(21) & \gen_4x:1:u_round|x_out\(28)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(21),
	datab => \gen_4x:1:u_round|x_out\(28),
	datac => \gen_4x:3:u_round|x_out[31]~99_combout\,
	datad => \gen_4x:2:u_round|x_out[29]~73_combout\,
	combout => \gen_4x:3:u_round|x_out[31]~100_combout\);

-- Location: LCCOMB_X29_Y24_N12
\gen_4x:3:u_round|x_out[31]~101\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[31]~101_combout\ = \gen_4x:3:u_round|x_out[31]~100_combout\ $ (((\gen_4x:2:u_round|x_out[30]~83_combout\ & (\gen_4x:2:u_round|x_out[23]~62_combout\ $ (\gen_4x:0:u_round|x_out[23]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[23]~62_combout\,
	datab => \gen_4x:0:u_round|x_out[23]~0_combout\,
	datac => \gen_4x:3:u_round|x_out[31]~100_combout\,
	datad => \gen_4x:2:u_round|x_out[30]~83_combout\,
	combout => \gen_4x:3:u_round|x_out[31]~101_combout\);

-- Location: LCCOMB_X29_Y24_N10
\reg_x[31]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[31]~feeder_combout\ = \gen_4x:3:u_round|x_out[31]~101_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[31]~101_combout\,
	combout => \reg_x[31]~feeder_combout\);

-- Location: IOIBUF_X40_Y0_N15
\plaintext[63]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(63),
	o => \plaintext[63]~input_o\);

-- Location: FF_X29_Y24_N11
\reg_x[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[31]~feeder_combout\,
	asdata => \plaintext[63]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(31));

-- Location: LCCOMB_X31_Y24_N14
\gen_4x:0:u_round|x_out[8]~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[8]~33_combout\ = reg_x(6) $ (\gen_4x:0:u_round|x_out[8]~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(6),
	datad => \gen_4x:0:u_round|x_out[8]~30_combout\,
	combout => \gen_4x:0:u_round|x_out[8]~33_combout\);

-- Location: LCCOMB_X29_Y27_N16
\gen_4x:3:u_round|x_out[9]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[9]~10_combout\ = reg_k1(9) $ (((\gen_4x:0:u_round|x_out[8]~33_combout\ & (\gen_4x:0:u_round|x_out[1]~12_combout\ $ (reg_x(31))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[1]~12_combout\,
	datab => reg_x(31),
	datac => reg_k1(9),
	datad => \gen_4x:0:u_round|x_out[8]~33_combout\,
	combout => \gen_4x:3:u_round|x_out[9]~10_combout\);

-- Location: LCCOMB_X28_Y25_N18
\gen_4x:3:u_round|x_out[9]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[9]~42_combout\ = reg_x(5) $ (reg_k3(9) $ (reg_x(9) $ (\gen_4x:3:u_round|x_out[9]~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(5),
	datab => reg_k3(9),
	datac => reg_x(9),
	datad => \gen_4x:3:u_round|x_out[9]~10_combout\,
	combout => \gen_4x:3:u_round|x_out[9]~42_combout\);

-- Location: LCCOMB_X28_Y25_N24
\gen_4x:3:u_round|x_out[9]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[9]~43_combout\ = \gen_4x:2:u_round|x_out[7]~28_combout\ $ (\gen_4x:3:u_round|x_out[9]~42_combout\ $ (((\gen_4x:2:u_round|x_out[8]~86_combout\ & \gen_4x:2:u_round|x_out[1]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[7]~28_combout\,
	datab => \gen_4x:3:u_round|x_out[9]~42_combout\,
	datac => \gen_4x:2:u_round|x_out[8]~86_combout\,
	datad => \gen_4x:2:u_round|x_out[1]~12_combout\,
	combout => \gen_4x:3:u_round|x_out[9]~43_combout\);

-- Location: LCCOMB_X28_Y25_N12
\reg_x[9]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[9]~feeder_combout\ = \gen_4x:3:u_round|x_out[9]~43_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[9]~43_combout\,
	combout => \reg_x[9]~feeder_combout\);

-- Location: IOIBUF_X9_Y34_N15
\plaintext[41]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(41),
	o => \plaintext[41]~input_o\);

-- Location: FF_X28_Y25_N13
\reg_x[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[9]~feeder_combout\,
	asdata => \plaintext[41]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(9));

-- Location: LCCOMB_X29_Y27_N14
\gen_4x:1:u_round|x_out[9]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(9) = reg_x(5) $ (reg_x(9) $ (\gen_4x:0:u_round|x_out[7]~29_combout\ $ (\gen_4x:3:u_round|x_out[9]~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(5),
	datab => reg_x(9),
	datac => \gen_4x:0:u_round|x_out[7]~29_combout\,
	datad => \gen_4x:3:u_round|x_out[9]~10_combout\,
	combout => \gen_4x:1:u_round|x_out\(9));

-- Location: LCCOMB_X29_Y27_N6
\gen_4x:2:u_round|x_out[17]~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[17]~49_combout\ = \gen_4x:1:u_round|f_out~14_combout\ $ (\gen_4x:2:u_round|x_out[17]~48_combout\ $ (((\gen_4x:1:u_round|x_out\(9) & \gen_4x:1:u_round|x_out\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|f_out~14_combout\,
	datab => \gen_4x:2:u_round|x_out[17]~48_combout\,
	datac => \gen_4x:1:u_round|x_out\(9),
	datad => \gen_4x:1:u_round|x_out\(16),
	combout => \gen_4x:2:u_round|x_out[17]~49_combout\);

-- Location: LCCOMB_X30_Y26_N4
\gen_4x:1:u_round|x_out[25]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out[25]~3_combout\ = reg_k1(25) $ (((\gen_4x:0:u_round|x_out[24]~11_combout\ & (reg_x(15) $ (\gen_4x:0:u_round|x_out[17]~9_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011100101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[24]~11_combout\,
	datab => reg_x(15),
	datac => \gen_4x:0:u_round|x_out[17]~9_combout\,
	datad => reg_k1(25),
	combout => \gen_4x:1:u_round|x_out[25]~3_combout\);

-- Location: LCCOMB_X29_Y23_N2
\gen_4x:3:u_round|x_out[25]~83\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[25]~83_combout\ = \gen_4x:3:u_round|x_out[25]~82_combout\ $ (reg_x(21) $ (\gen_4x:2:u_round|x_out[23]~62_combout\ $ (\gen_4x:1:u_round|x_out[25]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[25]~82_combout\,
	datab => reg_x(21),
	datac => \gen_4x:2:u_round|x_out[23]~62_combout\,
	datad => \gen_4x:1:u_round|x_out[25]~3_combout\,
	combout => \gen_4x:3:u_round|x_out[25]~83_combout\);

-- Location: LCCOMB_X29_Y23_N16
\gen_4x:3:u_round|x_out[25]~84\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[25]~84_combout\ = \gen_4x:3:u_round|x_out[25]~83_combout\ $ (((\gen_4x:2:u_round|x_out[24]~64_combout\ & (\gen_4x:0:u_round|x_out[17]~9_combout\ $ (\gen_4x:2:u_round|x_out[17]~49_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111101100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[17]~9_combout\,
	datab => \gen_4x:2:u_round|x_out[17]~49_combout\,
	datac => \gen_4x:2:u_round|x_out[24]~64_combout\,
	datad => \gen_4x:3:u_round|x_out[25]~83_combout\,
	combout => \gen_4x:3:u_round|x_out[25]~84_combout\);

-- Location: LCCOMB_X29_Y23_N14
\reg_x[25]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[25]~feeder_combout\ = \gen_4x:3:u_round|x_out[25]~84_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[25]~84_combout\,
	combout => \reg_x[25]~feeder_combout\);

-- Location: IOIBUF_X53_Y9_N15
\plaintext[57]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(57),
	o => \plaintext[57]~input_o\);

-- Location: FF_X29_Y23_N15
\reg_x[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[25]~feeder_combout\,
	asdata => \plaintext[57]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(25));

-- Location: LCCOMB_X29_Y23_N0
\gen_4x:0:u_round|x_out[27]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[27]~22_combout\ = reg_x(25) $ (\gen_4x:2:u_round|x_out[27]~17_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_x(25),
	datad => \gen_4x:2:u_round|x_out[27]~17_combout\,
	combout => \gen_4x:0:u_round|x_out[27]~22_combout\);

-- Location: LCCOMB_X27_Y24_N28
\gen_4x:2:u_round|x_out[5]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[5]~20_combout\ = reg_k1(3) $ (reg_x(31) $ (\gen_4x:0:u_round|x_out[1]~12_combout\ $ (reg_k2(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(3),
	datab => reg_x(31),
	datac => \gen_4x:0:u_round|x_out[1]~12_combout\,
	datad => reg_k2(5),
	combout => \gen_4x:2:u_round|x_out[5]~20_combout\);

-- Location: LCCOMB_X27_Y24_N6
\gen_4x:2:u_round|x_out[5]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[5]~21_combout\ = \gen_4x:2:u_round|x_out[5]~20_combout\ $ (((\gen_4x:0:u_round|x_out[27]~22_combout\ & (\gen_4x:0:u_round|x_out[2]~16_combout\ $ (reg_x(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111101100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[2]~16_combout\,
	datab => reg_x(0),
	datac => \gen_4x:0:u_round|x_out[27]~22_combout\,
	datad => \gen_4x:2:u_round|x_out[5]~20_combout\,
	combout => \gen_4x:2:u_round|x_out[5]~21_combout\);

-- Location: LCCOMB_X30_Y25_N4
\gen_4x:3:u_round|x_out[7]~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[7]~37_combout\ = \gen_4x:3:u_round|x_out[7]~36_combout\ $ (\gen_4x:1:u_round|f_out~9_combout\ $ (((\gen_4x:1:u_round|x_out\(29) & \gen_4x:1:u_round|x_out\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[7]~36_combout\,
	datab => \gen_4x:1:u_round|x_out\(29),
	datac => \gen_4x:1:u_round|f_out~9_combout\,
	datad => \gen_4x:1:u_round|x_out\(4),
	combout => \gen_4x:3:u_round|x_out[7]~37_combout\);

-- Location: LCCOMB_X30_Y25_N18
\gen_4x:3:u_round|x_out[7]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[7]~38_combout\ = \gen_4x:2:u_round|x_out[5]~21_combout\ $ (\gen_4x:3:u_round|x_out[7]~37_combout\ $ (((\gen_4x:2:u_round|x_out[31]~78_combout\ & \gen_4x:2:u_round|x_out[6]~84_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[31]~78_combout\,
	datab => \gen_4x:2:u_round|x_out[5]~21_combout\,
	datac => \gen_4x:3:u_round|x_out[7]~37_combout\,
	datad => \gen_4x:2:u_round|x_out[6]~84_combout\,
	combout => \gen_4x:3:u_round|x_out[7]~38_combout\);

-- Location: LCCOMB_X30_Y25_N0
\reg_x[7]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[7]~feeder_combout\ = \gen_4x:3:u_round|x_out[7]~38_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[7]~38_combout\,
	combout => \reg_x[7]~feeder_combout\);

-- Location: IOIBUF_X53_Y9_N8
\plaintext[39]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(39),
	o => \plaintext[39]~input_o\);

-- Location: FF_X30_Y25_N1
\reg_x[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[7]~feeder_combout\,
	asdata => \plaintext[39]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(7));

-- Location: LCCOMB_X31_Y27_N4
\gen_4x:1:u_round|x_out[11]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(11) = reg_x(11) $ (reg_x(7) $ (\gen_4x:0:u_round|x_out[9]~32_combout\ $ (\gen_4x:3:u_round|x_out[11]~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(11),
	datab => reg_x(7),
	datac => \gen_4x:0:u_round|x_out[9]~32_combout\,
	datad => \gen_4x:3:u_round|x_out[11]~11_combout\,
	combout => \gen_4x:1:u_round|x_out\(11));

-- Location: LCCOMB_X31_Y27_N12
\gen_4x:2:u_round|x_out[19]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[19]~52_combout\ = reg_k1(17) $ (reg_k2(19) $ (\gen_4x:1:u_round|f_out~16_combout\ $ (\gen_4x:0:u_round|x_out[15]~42_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(17),
	datab => reg_k2(19),
	datac => \gen_4x:1:u_round|f_out~16_combout\,
	datad => \gen_4x:0:u_round|x_out[15]~42_combout\,
	combout => \gen_4x:2:u_round|x_out[19]~52_combout\);

-- Location: LCCOMB_X28_Y23_N4
\gen_4x:2:u_round|x_out[23]~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[23]~60_combout\ = reg_k1(21) $ (((\gen_4x:0:u_round|x_out[20]~46_combout\ & (\gen_4x:0:u_round|x_out[13]~37_combout\ $ (reg_x(11))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[13]~37_combout\,
	datab => reg_x(11),
	datac => reg_k1(21),
	datad => \gen_4x:0:u_round|x_out[20]~46_combout\,
	combout => \gen_4x:2:u_round|x_out[23]~60_combout\);

-- Location: LCCOMB_X28_Y23_N16
\gen_4x:3:u_round|x_out[21]~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[21]~71_combout\ = reg_x(21) $ (reg_k3(21) $ (\gen_4x:2:u_round|x_out[23]~60_combout\ $ (reg_x(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(21),
	datab => reg_k3(21),
	datac => \gen_4x:2:u_round|x_out[23]~60_combout\,
	datad => reg_x(17),
	combout => \gen_4x:3:u_round|x_out[21]~71_combout\);

-- Location: LCCOMB_X30_Y27_N24
\gen_4x:3:u_round|x_out[21]~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[21]~72_combout\ = \gen_4x:2:u_round|x_out[19]~52_combout\ $ (\gen_4x:3:u_round|x_out[21]~71_combout\ $ (((\gen_4x:1:u_round|x_out\(18) & \gen_4x:1:u_round|x_out\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(18),
	datab => \gen_4x:1:u_round|x_out\(11),
	datac => \gen_4x:2:u_round|x_out[19]~52_combout\,
	datad => \gen_4x:3:u_round|x_out[21]~71_combout\,
	combout => \gen_4x:3:u_round|x_out[21]~72_combout\);

-- Location: LCCOMB_X30_Y27_N0
\gen_4x:3:u_round|x_out[21]~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[21]~73_combout\ = \gen_4x:3:u_round|x_out[21]~72_combout\ $ (((\gen_4x:2:u_round|x_out[13]~40_combout\ & (\gen_4x:0:u_round|x_out[20]~23_combout\ $ (\gen_4x:2:u_round|x_out[20]~93_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[20]~23_combout\,
	datab => \gen_4x:3:u_round|x_out[21]~72_combout\,
	datac => \gen_4x:2:u_round|x_out[20]~93_combout\,
	datad => \gen_4x:2:u_round|x_out[13]~40_combout\,
	combout => \gen_4x:3:u_round|x_out[21]~73_combout\);

-- Location: LCCOMB_X29_Y28_N26
\reg_x[21]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[21]~feeder_combout\ = \gen_4x:3:u_round|x_out[21]~73_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[21]~73_combout\,
	combout => \reg_x[21]~feeder_combout\);

-- Location: IOIBUF_X1_Y34_N8
\plaintext[53]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(53),
	o => \plaintext[53]~input_o\);

-- Location: FF_X29_Y28_N27
\reg_x[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[21]~feeder_combout\,
	asdata => \plaintext[53]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(21));

-- Location: LCCOMB_X30_Y26_N16
\gen_4x:2:u_round|x_out[27]~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[27]~69_combout\ = reg_k2(27) $ (reg_x(21) $ (\gen_4x:1:u_round|x_out[25]~3_combout\ $ (\gen_4x:0:u_round|x_out[23]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(27),
	datab => reg_x(21),
	datac => \gen_4x:1:u_round|x_out[25]~3_combout\,
	datad => \gen_4x:0:u_round|x_out[23]~0_combout\,
	combout => \gen_4x:2:u_round|x_out[27]~69_combout\);

-- Location: LCCOMB_X29_Y26_N8
\gen_4x:2:u_round|x_out[21]~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[21]~57_combout\ = \gen_4x:0:u_round|x_out[21]~25_combout\ $ (\gen_4x:2:u_round|x_out[21]~56_combout\ $ (((\gen_4x:1:u_round|x_out\(13) & \gen_4x:1:u_round|x_out\(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(13),
	datab => \gen_4x:0:u_round|x_out[21]~25_combout\,
	datac => \gen_4x:2:u_round|x_out[21]~56_combout\,
	datad => \gen_4x:1:u_round|x_out\(20),
	combout => \gen_4x:2:u_round|x_out[21]~57_combout\);

-- Location: LCCOMB_X30_Y28_N18
\gen_4x:3:u_round|x_out[29]~95\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[29]~95_combout\ = \gen_4x:3:u_round|x_out[29]~94_combout\ $ (\gen_4x:1:u_round|f_out~7_combout\ $ (((\gen_4x:1:u_round|x_out\(26) & \gen_4x:1:u_round|x_out\(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[29]~94_combout\,
	datab => \gen_4x:1:u_round|f_out~7_combout\,
	datac => \gen_4x:1:u_round|x_out\(26),
	datad => \gen_4x:1:u_round|x_out\(19),
	combout => \gen_4x:3:u_round|x_out[29]~95_combout\);

-- Location: LCCOMB_X29_Y26_N28
\gen_4x:3:u_round|x_out[29]~96\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[29]~96_combout\ = \gen_4x:2:u_round|x_out[27]~69_combout\ $ (\gen_4x:3:u_round|x_out[29]~95_combout\ $ (((\gen_4x:2:u_round|x_out[28]~72_combout\ & \gen_4x:2:u_round|x_out[21]~57_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[28]~72_combout\,
	datab => \gen_4x:2:u_round|x_out[27]~69_combout\,
	datac => \gen_4x:2:u_round|x_out[21]~57_combout\,
	datad => \gen_4x:3:u_round|x_out[29]~95_combout\,
	combout => \gen_4x:3:u_round|x_out[29]~96_combout\);

-- Location: LCCOMB_X29_Y26_N20
\reg_x[29]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[29]~feeder_combout\ = \gen_4x:3:u_round|x_out[29]~96_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[29]~96_combout\,
	combout => \reg_x[29]~feeder_combout\);

-- Location: IOIBUF_X27_Y0_N15
\plaintext[61]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(61),
	o => \plaintext[61]~input_o\);

-- Location: FF_X29_Y26_N21
\reg_x[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[29]~feeder_combout\,
	asdata => \plaintext[61]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(29));

-- Location: LCCOMB_X30_Y28_N6
\gen_4x:2:u_round|x_out[31]~77\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[31]~77_combout\ = reg_k2(31) $ (reg_k1(29) $ (\gen_4x:0:u_round|x_out[27]~22_combout\ $ (\gen_4x:1:u_round|f_out~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(31),
	datab => reg_k1(29),
	datac => \gen_4x:0:u_round|x_out[27]~22_combout\,
	datad => \gen_4x:1:u_round|f_out~7_combout\,
	combout => \gen_4x:2:u_round|x_out[31]~77_combout\);

-- Location: LCCOMB_X29_Y26_N14
\gen_4x:2:u_round|x_out[31]~79\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[31]~79_combout\ = \gen_4x:2:u_round|x_out[31]~77_combout\ $ (((\gen_4x:1:u_round|x_out\(23) & \gen_4x:1:u_round|x_out\(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_4x:1:u_round|x_out\(23),
	datac => \gen_4x:2:u_round|x_out[31]~77_combout\,
	datad => \gen_4x:1:u_round|x_out\(30),
	combout => \gen_4x:2:u_round|x_out[31]~79_combout\);

-- Location: LCCOMB_X29_Y26_N4
\gen_4x:3:u_round|x_out[1]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[1]~20_combout\ = \gen_4x:1:u_round|x_out[1]~6_combout\ $ (reg_x(29) $ (\gen_4x:2:u_round|x_out[31]~79_combout\ $ (reg_k3(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out[1]~6_combout\,
	datab => reg_x(29),
	datac => \gen_4x:2:u_round|x_out[31]~79_combout\,
	datad => reg_k3(1),
	combout => \gen_4x:3:u_round|x_out[1]~20_combout\);

-- Location: LCCOMB_X29_Y26_N2
\gen_4x:3:u_round|x_out[1]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[1]~21_combout\ = \gen_4x:3:u_round|x_out[1]~20_combout\ $ (((\gen_4x:2:u_round|x_out[25]~66_combout\ & (\gen_4x:2:u_round|x_out[0]~8_combout\ $ (\gen_4x:2:u_round|x_out[0]~10_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[0]~8_combout\,
	datab => \gen_4x:2:u_round|x_out[0]~10_combout\,
	datac => \gen_4x:3:u_round|x_out[1]~20_combout\,
	datad => \gen_4x:2:u_round|x_out[25]~66_combout\,
	combout => \gen_4x:3:u_round|x_out[1]~21_combout\);

-- Location: LCCOMB_X29_Y26_N0
\reg_x[1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[1]~feeder_combout\ = \gen_4x:3:u_round|x_out[1]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[1]~21_combout\,
	combout => \reg_x[1]~feeder_combout\);

-- Location: IOIBUF_X29_Y0_N15
\plaintext[33]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(33),
	o => \plaintext[33]~input_o\);

-- Location: FF_X29_Y26_N1
\reg_x[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[1]~feeder_combout\,
	asdata => \plaintext[33]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(1));

-- Location: LCCOMB_X27_Y26_N18
\gen_4x:1:u_round|x_out[1]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(1) = reg_k1(1) $ (reg_x(1) $ (\gen_4x:0:u_round|x_out[31]~13_combout\ $ (\gen_4x:1:u_round|f_out~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(1),
	datab => reg_x(1),
	datac => \gen_4x:0:u_round|x_out[31]~13_combout\,
	datad => \gen_4x:1:u_round|f_out~3_combout\,
	combout => \gen_4x:1:u_round|x_out\(1));

-- Location: LCCOMB_X31_Y26_N26
\gen_4x:2:u_round|x_out[9]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[9]~31_combout\ = reg_k2(9) $ (reg_k1(7) $ (\gen_4x:0:u_round|x_out[5]~28_combout\ $ (\gen_4x:1:u_round|f_out~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(9),
	datab => reg_k1(7),
	datac => \gen_4x:0:u_round|x_out[5]~28_combout\,
	datad => \gen_4x:1:u_round|f_out~9_combout\,
	combout => \gen_4x:2:u_round|x_out[9]~31_combout\);

-- Location: LCCOMB_X28_Y27_N4
\gen_4x:2:u_round|x_out[9]~87\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[9]~87_combout\ = \gen_4x:2:u_round|x_out[9]~31_combout\ $ (((\gen_4x:1:u_round|x_out\(8) & \gen_4x:1:u_round|x_out\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:1:u_round|x_out\(8),
	datac => \gen_4x:1:u_round|x_out\(1),
	datad => \gen_4x:2:u_round|x_out[9]~31_combout\,
	combout => \gen_4x:2:u_round|x_out[9]~87_combout\);

-- Location: LCCOMB_X28_Y27_N2
\gen_4x:3:u_round|x_out[11]~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[11]~47_combout\ = \gen_4x:3:u_round|x_out[11]~46_combout\ $ (\gen_4x:2:u_round|x_out[9]~87_combout\ $ (((\gen_4x:2:u_round|x_out[3]~16_combout\ & \gen_4x:2:u_round|x_out[10]~34_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[11]~46_combout\,
	datab => \gen_4x:2:u_round|x_out[9]~87_combout\,
	datac => \gen_4x:2:u_round|x_out[3]~16_combout\,
	datad => \gen_4x:2:u_round|x_out[10]~34_combout\,
	combout => \gen_4x:3:u_round|x_out[11]~47_combout\);

-- Location: LCCOMB_X28_Y27_N16
\reg_x[11]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[11]~feeder_combout\ = \gen_4x:3:u_round|x_out[11]~47_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[11]~47_combout\,
	combout => \reg_x[11]~feeder_combout\);

-- Location: IOIBUF_X53_Y11_N8
\plaintext[43]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(43),
	o => \plaintext[43]~input_o\);

-- Location: FF_X28_Y27_N17
\reg_x[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[11]~feeder_combout\,
	asdata => \plaintext[43]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(11));

-- Location: LCCOMB_X28_Y27_N22
\gen_4x:0:u_round|x_out[12]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[12]~36_combout\ = reg_y(12) $ (reg_k0(12) $ (((reg_x(11) & reg_x(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_y(12),
	datab => reg_x(11),
	datac => reg_x(4),
	datad => reg_k0(12),
	combout => \gen_4x:0:u_round|x_out[12]~36_combout\);

-- Location: LCCOMB_X31_Y27_N26
\gen_4x:2:u_round|x_out[19]~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[19]~53_combout\ = \gen_4x:0:u_round|x_out[19]~20_combout\ $ (\gen_4x:2:u_round|x_out[19]~52_combout\ $ (((\gen_4x:1:u_round|x_out\(18) & \gen_4x:1:u_round|x_out\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[19]~20_combout\,
	datab => \gen_4x:1:u_round|x_out\(18),
	datac => \gen_4x:1:u_round|x_out\(11),
	datad => \gen_4x:2:u_round|x_out[19]~52_combout\,
	combout => \gen_4x:2:u_round|x_out[19]~53_combout\);

-- Location: LCCOMB_X31_Y24_N18
\gen_4x:3:u_round|x_out[20]~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[20]~70_combout\ = \gen_4x:3:u_round|x_out[20]~69_combout\ $ (((\gen_4x:2:u_round|x_out[19]~53_combout\ & (\gen_4x:0:u_round|x_out[12]~36_combout\ $ (\gen_4x:2:u_round|x_out[12]~89_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[20]~69_combout\,
	datab => \gen_4x:0:u_round|x_out[12]~36_combout\,
	datac => \gen_4x:2:u_round|x_out[12]~89_combout\,
	datad => \gen_4x:2:u_round|x_out[19]~53_combout\,
	combout => \gen_4x:3:u_round|x_out[20]~70_combout\);

-- Location: LCCOMB_X31_Y28_N2
\reg_x[20]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[20]~feeder_combout\ = \gen_4x:3:u_round|x_out[20]~70_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[20]~70_combout\,
	combout => \reg_x[20]~feeder_combout\);

-- Location: IOIBUF_X11_Y0_N1
\plaintext[52]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(52),
	o => \plaintext[52]~input_o\);

-- Location: FF_X31_Y28_N3
\reg_x[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[20]~feeder_combout\,
	asdata => \plaintext[52]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(20));

-- Location: LCCOMB_X31_Y28_N4
\gen_4x:2:u_round|x_out[28]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[28]~6_combout\ = reg_y(28) $ (reg_k0(28) $ (((reg_x(20) & reg_x(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_y(28),
	datab => reg_x(20),
	datac => reg_k0(28),
	datad => reg_x(27),
	combout => \gen_4x:2:u_round|x_out[28]~6_combout\);

-- Location: LCCOMB_X31_Y28_N8
\gen_4x:0:u_round|x_out[28]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[28]~27_combout\ = \gen_4x:2:u_round|x_out[28]~6_combout\ $ (reg_x(26))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \gen_4x:2:u_round|x_out[28]~6_combout\,
	datad => reg_x(26),
	combout => \gen_4x:0:u_round|x_out[28]~27_combout\);

-- Location: LCCOMB_X30_Y25_N8
\gen_4x:1:u_round|x_out[30]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(30) = reg_x(30) $ (reg_k1(30) $ (\gen_4x:0:u_round|x_out[28]~27_combout\ $ (\gen_4x:1:u_round|f_out~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(30),
	datab => reg_k1(30),
	datac => \gen_4x:0:u_round|x_out[28]~27_combout\,
	datad => \gen_4x:1:u_round|f_out~1_combout\,
	combout => \gen_4x:1:u_round|x_out\(30));

-- Location: LCCOMB_X30_Y25_N6
\gen_4x:2:u_round|x_out[31]~78\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[31]~78_combout\ = \gen_4x:0:u_round|x_out[31]~8_combout\ $ (\gen_4x:2:u_round|x_out[31]~77_combout\ $ (((\gen_4x:1:u_round|x_out\(30) & \gen_4x:1:u_round|x_out\(23)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[31]~8_combout\,
	datab => \gen_4x:1:u_round|x_out\(30),
	datac => \gen_4x:1:u_round|x_out\(23),
	datad => \gen_4x:2:u_round|x_out[31]~77_combout\,
	combout => \gen_4x:2:u_round|x_out[31]~78_combout\);

-- Location: LCCOMB_X29_Y23_N24
\gen_4x:3:u_round|x_out[0]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[0]~19_combout\ = \gen_4x:3:u_round|x_out[0]~18_combout\ $ (\gen_4x:2:u_round|x_out[30]~76_combout\ $ (((\gen_4x:2:u_round|x_out[31]~78_combout\ & \gen_4x:2:u_round|x_out[24]~64_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[0]~18_combout\,
	datab => \gen_4x:2:u_round|x_out[31]~78_combout\,
	datac => \gen_4x:2:u_round|x_out[24]~64_combout\,
	datad => \gen_4x:2:u_round|x_out[30]~76_combout\,
	combout => \gen_4x:3:u_round|x_out[0]~19_combout\);

-- Location: LCCOMB_X29_Y23_N12
\reg_x[0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[0]~feeder_combout\ = \gen_4x:3:u_round|x_out[0]~19_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[0]~19_combout\,
	combout => \reg_x[0]~feeder_combout\);

-- Location: IOIBUF_X36_Y0_N8
\plaintext[32]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(32),
	o => \plaintext[32]~input_o\);

-- Location: FF_X29_Y23_N13
\reg_x[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[0]~feeder_combout\,
	asdata => \plaintext[32]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(0));

-- Location: LCCOMB_X30_Y26_N22
\gen_4x:1:u_round|x_out[0]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(0) = reg_k1(0) $ (reg_x(0) $ (\gen_4x:1:u_round|f_out~2_combout\ $ (\gen_4x:0:u_round|x_out[30]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(0),
	datab => reg_x(0),
	datac => \gen_4x:1:u_round|f_out~2_combout\,
	datad => \gen_4x:0:u_round|x_out[30]~6_combout\,
	combout => \gen_4x:1:u_round|x_out\(0));

-- Location: LCCOMB_X31_Y26_N24
\gen_4x:2:u_round|x_out[8]~86\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[8]~86_combout\ = \gen_4x:2:u_round|x_out[8]~97_combout\ $ (\gen_4x:3:u_round|x_out[6]~9_combout\ $ (((\gen_4x:1:u_round|x_out\(0) & \gen_4x:1:u_round|x_out\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[8]~97_combout\,
	datab => \gen_4x:1:u_round|x_out\(0),
	datac => \gen_4x:1:u_round|x_out\(7),
	datad => \gen_4x:3:u_round|x_out[6]~9_combout\,
	combout => \gen_4x:2:u_round|x_out[8]~86_combout\);

-- Location: LCCOMB_X31_Y26_N2
\gen_4x:3:u_round|x_out[16]~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[16]~58_combout\ = \gen_4x:3:u_round|x_out[16]~57_combout\ $ (\gen_4x:1:u_round|f_out~15_combout\ $ (((\gen_4x:1:u_round|x_out\(13) & \gen_4x:1:u_round|x_out\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[16]~57_combout\,
	datab => \gen_4x:1:u_round|f_out~15_combout\,
	datac => \gen_4x:1:u_round|x_out\(13),
	datad => \gen_4x:1:u_round|x_out\(6),
	combout => \gen_4x:3:u_round|x_out[16]~58_combout\);

-- Location: LCCOMB_X31_Y26_N28
\gen_4x:3:u_round|x_out[16]~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[16]~59_combout\ = \gen_4x:2:u_round|x_out[14]~41_combout\ $ (\gen_4x:3:u_round|x_out[16]~58_combout\ $ (((\gen_4x:2:u_round|x_out[8]~86_combout\ & \gen_4x:2:u_round|x_out[15]~91_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[14]~41_combout\,
	datab => \gen_4x:2:u_round|x_out[8]~86_combout\,
	datac => \gen_4x:2:u_round|x_out[15]~91_combout\,
	datad => \gen_4x:3:u_round|x_out[16]~58_combout\,
	combout => \gen_4x:3:u_round|x_out[16]~59_combout\);

-- Location: LCCOMB_X31_Y26_N20
\reg_x[16]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[16]~feeder_combout\ = \gen_4x:3:u_round|x_out[16]~59_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[16]~59_combout\,
	combout => \reg_x[16]~feeder_combout\);

-- Location: IOIBUF_X36_Y0_N15
\plaintext[48]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(48),
	o => \plaintext[48]~input_o\);

-- Location: FF_X31_Y26_N21
\reg_x[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[16]~feeder_combout\,
	asdata => \plaintext[48]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(16));

-- Location: LCCOMB_X31_Y26_N0
\gen_4x:0:u_round|x_out[17]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[17]~9_combout\ = reg_y(17) $ (reg_k0(17) $ (((reg_x(16) & reg_x(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_y(17),
	datab => reg_x(16),
	datac => reg_k0(17),
	datad => reg_x(9),
	combout => \gen_4x:0:u_round|x_out[17]~9_combout\);

-- Location: LCCOMB_X30_Y27_N14
\gen_4x:1:u_round|x_out[18]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out[18]~9_combout\ = reg_k1(18) $ (reg_x(18) $ (\gen_4x:1:u_round|f_out~17_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(18),
	datac => reg_x(18),
	datad => \gen_4x:1:u_round|f_out~17_combout\,
	combout => \gen_4x:1:u_round|x_out[18]~9_combout\);

-- Location: LCCOMB_X29_Y27_N18
\gen_4x:3:u_round|x_out[18]~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[18]~63_combout\ = reg_x(14) $ (reg_k3(18) $ (\gen_4x:1:u_round|x_out[18]~9_combout\ $ (\gen_4x:2:u_round|x_out[16]~47_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(14),
	datab => reg_k3(18),
	datac => \gen_4x:1:u_round|x_out[18]~9_combout\,
	datad => \gen_4x:2:u_round|x_out[16]~47_combout\,
	combout => \gen_4x:3:u_round|x_out[18]~63_combout\);

-- Location: LCCOMB_X29_Y27_N24
\gen_4x:3:u_round|x_out[18]~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[18]~64_combout\ = \gen_4x:3:u_round|x_out[18]~63_combout\ $ (((\gen_4x:2:u_round|x_out[10]~34_combout\ & (\gen_4x:2:u_round|x_out[17]~49_combout\ $ (\gen_4x:0:u_round|x_out[17]~9_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111101100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[17]~49_combout\,
	datab => \gen_4x:0:u_round|x_out[17]~9_combout\,
	datac => \gen_4x:2:u_round|x_out[10]~34_combout\,
	datad => \gen_4x:3:u_round|x_out[18]~63_combout\,
	combout => \gen_4x:3:u_round|x_out[18]~64_combout\);

-- Location: LCCOMB_X29_Y27_N4
\reg_x[18]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[18]~feeder_combout\ = \gen_4x:3:u_round|x_out[18]~64_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[18]~64_combout\,
	combout => \reg_x[18]~feeder_combout\);

-- Location: IOIBUF_X53_Y19_N8
\plaintext[50]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(50),
	o => \plaintext[50]~input_o\);

-- Location: FF_X29_Y27_N5
\reg_x[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[18]~feeder_combout\,
	asdata => \plaintext[50]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(18));

-- Location: LCCOMB_X27_Y24_N24
\gen_4x:0:u_round|x_out[19]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:0:u_round|x_out[19]~20_combout\ = reg_y(19) $ (reg_k0(19) $ (((reg_x(18) & reg_x(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_y(19),
	datab => reg_k0(19),
	datac => reg_x(18),
	datad => reg_x(11),
	combout => \gen_4x:0:u_round|x_out[19]~20_combout\);

-- Location: LCCOMB_X27_Y24_N10
\gen_4x:1:u_round|f_out~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~6_combout\ = (reg_x(24) & (!\gen_4x:0:u_round|x_out[26]~18_combout\ & (\gen_4x:0:u_round|x_out[19]~20_combout\ $ (reg_x(17))))) # (!reg_x(24) & (\gen_4x:0:u_round|x_out[26]~18_combout\ & (\gen_4x:0:u_round|x_out[19]~20_combout\ $ 
-- (reg_x(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_x(24),
	datab => \gen_4x:0:u_round|x_out[19]~20_combout\,
	datac => reg_x(17),
	datad => \gen_4x:0:u_round|x_out[26]~18_combout\,
	combout => \gen_4x:1:u_round|f_out~6_combout\);

-- Location: LCCOMB_X31_Y24_N16
\gen_4x:3:u_round|x_out[27]~89\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[27]~89_combout\ = \gen_4x:3:u_round|x_out[27]~88_combout\ $ (\gen_4x:2:u_round|x_out[25]~65_combout\ $ (((\gen_4x:1:u_round|x_out\(17) & \gen_4x:1:u_round|x_out\(24)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:3:u_round|x_out[27]~88_combout\,
	datab => \gen_4x:1:u_round|x_out\(17),
	datac => \gen_4x:2:u_round|x_out[25]~65_combout\,
	datad => \gen_4x:1:u_round|x_out\(24),
	combout => \gen_4x:3:u_round|x_out[27]~89_combout\);

-- Location: LCCOMB_X31_Y28_N18
\gen_4x:3:u_round|x_out[27]~90\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:3:u_round|x_out[27]~90_combout\ = \gen_4x:1:u_round|f_out~6_combout\ $ (\gen_4x:3:u_round|x_out[27]~89_combout\ $ (((\gen_4x:2:u_round|x_out[26]~68_combout\ & \gen_4x:2:u_round|x_out[19]~53_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[26]~68_combout\,
	datab => \gen_4x:1:u_round|f_out~6_combout\,
	datac => \gen_4x:2:u_round|x_out[19]~53_combout\,
	datad => \gen_4x:3:u_round|x_out[27]~89_combout\,
	combout => \gen_4x:3:u_round|x_out[27]~90_combout\);

-- Location: LCCOMB_X31_Y28_N0
\reg_x[27]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_x[27]~feeder_combout\ = \gen_4x:3:u_round|x_out[27]~90_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \gen_4x:3:u_round|x_out[27]~90_combout\,
	combout => \reg_x[27]~feeder_combout\);

-- Location: IOIBUF_X53_Y10_N15
\plaintext[59]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(59),
	o => \plaintext[59]~input_o\);

-- Location: FF_X31_Y28_N1
\reg_x[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_x[27]~feeder_combout\,
	asdata => \plaintext[59]~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => \u_ctrl|ALT_INV_state.INICIO~q\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_x(27));

-- Location: LCCOMB_X30_Y25_N12
\gen_4x:1:u_round|f_out~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|f_out~1_combout\ = (\gen_4x:0:u_round|x_out[22]~3_combout\ & (!reg_x(20) & (reg_x(27) $ (\gen_4x:0:u_round|x_out[29]~5_combout\)))) # (!\gen_4x:0:u_round|x_out[22]~3_combout\ & (reg_x(20) & (reg_x(27) $ 
-- (\gen_4x:0:u_round|x_out[29]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[22]~3_combout\,
	datab => reg_x(27),
	datac => reg_x(20),
	datad => \gen_4x:0:u_round|x_out[29]~5_combout\,
	combout => \gen_4x:1:u_round|f_out~1_combout\);

-- Location: LCCOMB_X30_Y25_N2
\gen_4x:2:u_round|x_out[0]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[0]~10_combout\ = \gen_4x:2:u_round|x_out[0]~9_combout\ $ (reg_k1(30) $ (\gen_4x:1:u_round|f_out~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[0]~9_combout\,
	datac => reg_k1(30),
	datad => \gen_4x:1:u_round|f_out~1_combout\,
	combout => \gen_4x:2:u_round|x_out[0]~10_combout\);

-- Location: IOIBUF_X27_Y0_N8
\plaintext[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(0),
	o => \plaintext[0]~input_o\);

-- Location: LCCOMB_X28_Y27_N30
\reg_y~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~0_combout\ = (\u_ctrl|state.INICIO~q\ & (\gen_4x:2:u_round|x_out[0]~10_combout\ $ (((\gen_4x:2:u_round|x_out[0]~8_combout\))))) # (!\u_ctrl|state.INICIO~q\ & (((\plaintext[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datab => \gen_4x:2:u_round|x_out[0]~10_combout\,
	datac => \plaintext[0]~input_o\,
	datad => \gen_4x:2:u_round|x_out[0]~8_combout\,
	combout => \reg_y~0_combout\);

-- Location: FF_X28_Y27_N31
\reg_y[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~0_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(0));

-- Location: IOIBUF_X53_Y8_N22
\plaintext[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(4),
	o => \plaintext[4]~input_o\);

-- Location: LCCOMB_X30_Y24_N28
\reg_y~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~4_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[4]~19_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[4]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u_ctrl|state.INICIO~q\,
	datab => \plaintext[4]~input_o\,
	datad => \gen_4x:2:u_round|x_out[4]~19_combout\,
	combout => \reg_y~4_combout\);

-- Location: FF_X30_Y24_N29
\reg_y[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~4_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(4));

-- Location: LCCOMB_X31_Y27_N24
\gen_4x:2:u_round|x_out[12]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[12]~38_combout\ = \gen_4x:0:u_round|x_out[12]~36_combout\ $ (\gen_4x:2:u_round|x_out[12]~37_combout\ $ (((\gen_4x:1:u_round|x_out\(11) & \gen_4x:1:u_round|x_out\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[12]~36_combout\,
	datab => \gen_4x:1:u_round|x_out\(11),
	datac => \gen_4x:1:u_round|x_out\(4),
	datad => \gen_4x:2:u_round|x_out[12]~37_combout\,
	combout => \gen_4x:2:u_round|x_out[12]~38_combout\);

-- Location: IOIBUF_X0_Y24_N22
\plaintext[12]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(12),
	o => \plaintext[12]~input_o\);

-- Location: LCCOMB_X28_Y27_N12
\reg_y~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~12_combout\ = (\u_ctrl|state.INICIO~q\ & (\gen_4x:2:u_round|x_out[12]~38_combout\)) # (!\u_ctrl|state.INICIO~q\ & ((\plaintext[12]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ctrl|state.INICIO~q\,
	datac => \gen_4x:2:u_round|x_out[12]~38_combout\,
	datad => \plaintext[12]~input_o\,
	combout => \reg_y~12_combout\);

-- Location: FF_X28_Y27_N13
\reg_y[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~12_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(12));

-- Location: LCCOMB_X31_Y26_N18
\reg_y~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~17_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[17]~49_combout\ $ (\gen_4x:0:u_round|x_out[17]~9_combout\)))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[17]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[17]~input_o\,
	datab => \u_ctrl|state.INICIO~q\,
	datac => \gen_4x:2:u_round|x_out[17]~49_combout\,
	datad => \gen_4x:0:u_round|x_out[17]~9_combout\,
	combout => \reg_y~17_combout\);

-- Location: FF_X31_Y26_N19
\reg_y[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~17_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(17));

-- Location: IOIBUF_X14_Y0_N15
\plaintext[19]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(19),
	o => \plaintext[19]~input_o\);

-- Location: LCCOMB_X27_Y24_N18
\reg_y~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~19_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[19]~53_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[19]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u_ctrl|state.INICIO~q\,
	datac => \plaintext[19]~input_o\,
	datad => \gen_4x:2:u_round|x_out[19]~53_combout\,
	combout => \reg_y~19_combout\);

-- Location: FF_X27_Y24_N19
\reg_y[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~19_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(19));

-- Location: LCCOMB_X31_Y28_N22
\reg_y~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~21_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[21]~57_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[21]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \plaintext[21]~input_o\,
	datab => \u_ctrl|state.INICIO~q\,
	datac => \gen_4x:2:u_round|x_out[21]~57_combout\,
	combout => \reg_y~21_combout\);

-- Location: FF_X31_Y28_N23
\reg_y[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~21_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(21));

-- Location: IOIBUF_X53_Y28_N22
\plaintext[28]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(28),
	o => \plaintext[28]~input_o\);

-- Location: LCCOMB_X27_Y26_N8
\gen_4x:2:u_round|x_out[28]~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[28]~71_combout\ = reg_k2(28) $ (\gen_4x:0:u_round|x_out[24]~11_combout\ $ (reg_k1(26) $ (\gen_4x:1:u_round|f_out~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k2(28),
	datab => \gen_4x:0:u_round|x_out[24]~11_combout\,
	datac => reg_k1(26),
	datad => \gen_4x:1:u_round|f_out~4_combout\,
	combout => \gen_4x:2:u_round|x_out[28]~71_combout\);

-- Location: LCCOMB_X27_Y26_N22
\gen_4x:1:u_round|x_out[27]\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:1:u_round|x_out\(27) = reg_k1(27) $ (reg_x(27) $ (\gen_4x:1:u_round|f_out~6_combout\ $ (\gen_4x:0:u_round|x_out[25]~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_k1(27),
	datab => reg_x(27),
	datac => \gen_4x:1:u_round|f_out~6_combout\,
	datad => \gen_4x:0:u_round|x_out[25]~19_combout\,
	combout => \gen_4x:1:u_round|x_out\(27));

-- Location: LCCOMB_X27_Y26_N30
\gen_4x:2:u_round|x_out[28]~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_4x:2:u_round|x_out[28]~72_combout\ = \gen_4x:2:u_round|x_out[28]~6_combout\ $ (\gen_4x:2:u_round|x_out[28]~71_combout\ $ (((\gen_4x:1:u_round|x_out\(27) & \gen_4x:1:u_round|x_out\(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:2:u_round|x_out[28]~6_combout\,
	datab => \gen_4x:2:u_round|x_out[28]~71_combout\,
	datac => \gen_4x:1:u_round|x_out\(27),
	datad => \gen_4x:1:u_round|x_out\(20),
	combout => \gen_4x:2:u_round|x_out[28]~72_combout\);

-- Location: LCCOMB_X30_Y28_N12
\reg_y~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~28_combout\ = (\u_ctrl|state.INICIO~q\ & ((\gen_4x:2:u_round|x_out[28]~72_combout\))) # (!\u_ctrl|state.INICIO~q\ & (\plaintext[28]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \plaintext[28]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \gen_4x:2:u_round|x_out[28]~72_combout\,
	combout => \reg_y~28_combout\);

-- Location: FF_X30_Y28_N13
\reg_y[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~28_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(28));

-- Location: IOIBUF_X53_Y21_N22
\plaintext[30]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_plaintext(30),
	o => \plaintext[30]~input_o\);

-- Location: LCCOMB_X30_Y28_N30
\reg_y~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reg_y~30_combout\ = (\u_ctrl|state.INICIO~q\ & (\gen_4x:0:u_round|x_out[30]~4_combout\ $ (((\gen_4x:2:u_round|x_out[30]~76_combout\))))) # (!\u_ctrl|state.INICIO~q\ & (((\plaintext[30]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_4x:0:u_round|x_out[30]~4_combout\,
	datab => \plaintext[30]~input_o\,
	datac => \u_ctrl|state.INICIO~q\,
	datad => \gen_4x:2:u_round|x_out[30]~76_combout\,
	combout => \reg_y~30_combout\);

-- Location: FF_X30_Y28_N31
\reg_y[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reg_y~30_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	ena => \u_ctrl|ALT_INV_state.PRONTO~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_y(30));

ww_ciphertext(0) <= \ciphertext[0]~output_o\;

ww_ciphertext(1) <= \ciphertext[1]~output_o\;

ww_ciphertext(2) <= \ciphertext[2]~output_o\;

ww_ciphertext(3) <= \ciphertext[3]~output_o\;

ww_ciphertext(4) <= \ciphertext[4]~output_o\;

ww_ciphertext(5) <= \ciphertext[5]~output_o\;

ww_ciphertext(6) <= \ciphertext[6]~output_o\;

ww_ciphertext(7) <= \ciphertext[7]~output_o\;

ww_ciphertext(8) <= \ciphertext[8]~output_o\;

ww_ciphertext(9) <= \ciphertext[9]~output_o\;

ww_ciphertext(10) <= \ciphertext[10]~output_o\;

ww_ciphertext(11) <= \ciphertext[11]~output_o\;

ww_ciphertext(12) <= \ciphertext[12]~output_o\;

ww_ciphertext(13) <= \ciphertext[13]~output_o\;

ww_ciphertext(14) <= \ciphertext[14]~output_o\;

ww_ciphertext(15) <= \ciphertext[15]~output_o\;

ww_ciphertext(16) <= \ciphertext[16]~output_o\;

ww_ciphertext(17) <= \ciphertext[17]~output_o\;

ww_ciphertext(18) <= \ciphertext[18]~output_o\;

ww_ciphertext(19) <= \ciphertext[19]~output_o\;

ww_ciphertext(20) <= \ciphertext[20]~output_o\;

ww_ciphertext(21) <= \ciphertext[21]~output_o\;

ww_ciphertext(22) <= \ciphertext[22]~output_o\;

ww_ciphertext(23) <= \ciphertext[23]~output_o\;

ww_ciphertext(24) <= \ciphertext[24]~output_o\;

ww_ciphertext(25) <= \ciphertext[25]~output_o\;

ww_ciphertext(26) <= \ciphertext[26]~output_o\;

ww_ciphertext(27) <= \ciphertext[27]~output_o\;

ww_ciphertext(28) <= \ciphertext[28]~output_o\;

ww_ciphertext(29) <= \ciphertext[29]~output_o\;

ww_ciphertext(30) <= \ciphertext[30]~output_o\;

ww_ciphertext(31) <= \ciphertext[31]~output_o\;

ww_ciphertext(32) <= \ciphertext[32]~output_o\;

ww_ciphertext(33) <= \ciphertext[33]~output_o\;

ww_ciphertext(34) <= \ciphertext[34]~output_o\;

ww_ciphertext(35) <= \ciphertext[35]~output_o\;

ww_ciphertext(36) <= \ciphertext[36]~output_o\;

ww_ciphertext(37) <= \ciphertext[37]~output_o\;

ww_ciphertext(38) <= \ciphertext[38]~output_o\;

ww_ciphertext(39) <= \ciphertext[39]~output_o\;

ww_ciphertext(40) <= \ciphertext[40]~output_o\;

ww_ciphertext(41) <= \ciphertext[41]~output_o\;

ww_ciphertext(42) <= \ciphertext[42]~output_o\;

ww_ciphertext(43) <= \ciphertext[43]~output_o\;

ww_ciphertext(44) <= \ciphertext[44]~output_o\;

ww_ciphertext(45) <= \ciphertext[45]~output_o\;

ww_ciphertext(46) <= \ciphertext[46]~output_o\;

ww_ciphertext(47) <= \ciphertext[47]~output_o\;

ww_ciphertext(48) <= \ciphertext[48]~output_o\;

ww_ciphertext(49) <= \ciphertext[49]~output_o\;

ww_ciphertext(50) <= \ciphertext[50]~output_o\;

ww_ciphertext(51) <= \ciphertext[51]~output_o\;

ww_ciphertext(52) <= \ciphertext[52]~output_o\;

ww_ciphertext(53) <= \ciphertext[53]~output_o\;

ww_ciphertext(54) <= \ciphertext[54]~output_o\;

ww_ciphertext(55) <= \ciphertext[55]~output_o\;

ww_ciphertext(56) <= \ciphertext[56]~output_o\;

ww_ciphertext(57) <= \ciphertext[57]~output_o\;

ww_ciphertext(58) <= \ciphertext[58]~output_o\;

ww_ciphertext(59) <= \ciphertext[59]~output_o\;

ww_ciphertext(60) <= \ciphertext[60]~output_o\;

ww_ciphertext(61) <= \ciphertext[61]~output_o\;

ww_ciphertext(62) <= \ciphertext[62]~output_o\;

ww_ciphertext(63) <= \ciphertext[63]~output_o\;

ww_done <= \done~output_o\;
END structure;


