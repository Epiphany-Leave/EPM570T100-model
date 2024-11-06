library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- 实体定义：LED 控制模块
entity LED_Con is
    Port (
        clk       : in  STD_LOGIC;  -- 时钟信号
        reset     : in  STD_LOGIC;  -- 重置信号，高电平复位
        leds      : out STD_LOGIC_VECTOR(7 downto 0)  -- LED 输出控制信号
    );
end LED_Con;

-- 体系结构定义
architecture Behavioral of LED_Con is
    signal counter     : INTEGER := 0;              -- 计数器信号，用于控制间隔时间
    signal led_pattern : STD_LOGIC_VECTOR(7 downto 0) := "11111111"; -- LED 默认关闭（全高电平）
    constant DELAY     : INTEGER := 50;       -- 延迟时间常量，用于控制LED亮灭间隔（这里假设时钟为50MHz，约1u秒间隔）

begin
    -- 时钟驱动进程：用于产生延迟并控制 LED 模式
    process(clk, reset)
    begin
        if reset = '1' then
            counter <= 0;
            led_pattern <= "11111111";  -- 重置时关闭所有 LED
        elsif rising_edge(clk) then
            if counter < DELAY then
                counter <= counter + 1;  -- 增加计数器
            else
                counter <= 0;  -- 重置计数器
                -- 切换 LED 模式：这里实现简单的顺序点亮和关闭
                case led_pattern is
                    when "11111110" => led_pattern <= "11111101"; -- 依次点亮 LED 1 到 7
                    when "11111101" => led_pattern <= "11111011";
                    when "11111011" => led_pattern <= "11110111";
                    when "11110111" => led_pattern <= "11101111";
                    when "11101111" => led_pattern <= "11011111";
                    when "11011111" => led_pattern <= "10111111";
                    when "10111111" => led_pattern <= "01111111";
                    when others      => led_pattern <= "11111110"; -- 重置到第一个 LED 亮
                end case;
            end if;
        end if;
    end process;

    -- 输出 LED 控制信号
    leds <= led_pattern;

end Behavioral;
