library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- 实体定义：Buzzer 控制模块
entity Buzzer_Con is
    Port (
        clk     : in  STD_LOGIC;          -- 时钟信号
        reset   : in  STD_LOGIC;          -- 重置信号（高电平复位）
        buzzer  : out STD_LOGIC            -- 蜂鸣器控制信号
    );
end Buzzer_Con;

architecture Behavioral of Buzzer_Con is
    signal count         : INTEGER := 0;                     -- 计数器
    signal note_duration : INTEGER := 500000;                 -- 音符持续时间（单位为时钟周期）
    signal beat_duration  : INTEGER := 1000000;               -- 节拍持续时间（单位为时钟周期）
    signal buzzer_state  : STD_LOGIC := '0';                  -- 蜂鸣器状态信号（高电平发声，低电平静音）

begin
    -- 蜂鸣器控制进程：根据计时器控制蜂鸣器发声
    process(clk, reset)
    begin
        if reset = '1' then
            count <= 0;                   -- 重置计数器
            buzzer <= '0';                -- 重置蜂鸣器为静音
        elsif rising_edge(clk) then
            count <= count + 1;           -- 计数器递增
            
            -- 控制音符持续时间
            if count < note_duration then
                buzzer <= '1';            -- 蜂鸣器发声
            elsif count < (note_duration + beat_duration) then
                buzzer <= '0';            -- 蜂鸣器静音
            else
                count <= 0;               -- 计数器重置
            end if;
        end if;
    end process;

end Behavioral;
