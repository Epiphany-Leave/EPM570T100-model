library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- 实体定义：按键控制模块
entity Button_Con is
    Port (
        clk              : in  STD_LOGIC;  -- 时钟信号
        button           : in  STD_LOGIC;  -- 按钮输入信号（低电平按下，高电平抬起）
        enable           : out STD_LOGIC;  -- 控制显示的使能信号（按钮按下时为1）
        fall_edge_detect : out STD_LOGIC   -- 检测按键下降沿的输出脉冲
    );
end Button_Con;

-- 体系结构定义
architecture Behavioral of Button_Con is
    signal button_last : STD_LOGIC := '1';  -- 存储上一次按钮的状态，初始化为高电平（未按下）
    signal pulse       : STD_LOGIC := '0';  -- 用于生成脉冲的信号
begin
    -- 按键按下使能控制和下降沿检测
    process(clk)
    begin
        if rising_edge(clk) then
            -- 按键状态判断：按下按钮时为低电平
            if button = '0' then
                enable <= '1';  -- 按钮按下时，enable 输出高电平，开启显示
            else
                enable <= '0';  -- 按钮抬起时，enable 输出低电平，停止显示
            end if;

            -- 检测按键下降沿（高到低的变化）
            if (button = '0') and (button_last = '1') then
                pulse <= '1';  -- 检测到下降沿时，将脉冲信号设置为高电平
            else
                pulse <= '0';  -- 否则保持低电平
            end if;

            -- 更新上一次按钮状态
            button_last <= button;
        end if;
    end process;

    -- 输出脉冲信号
    fall_edge_detect <= pulse;

end Behavioral;
