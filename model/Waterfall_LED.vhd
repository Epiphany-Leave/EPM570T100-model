library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Waterfall_LED is
    port (
        clk          : in  std_logic;                   -- 输入时钟信号
        enable       : in  std_logic;                   -- 控制信号，为1时流水灯工作
        leds         : out std_logic_vector(7 downto 0) -- 8个LED输出，低电平有效
    );
end Waterfall_LED;

architecture Behavioral of Waterfall_LED is
    signal shift_reg    : std_logic_vector(7 downto 0) := "10000000"; -- 初始状态为第一个LED亮
    signal pattern_state : integer range 0 to 23 := 0; -- 状态计数器，用于切换不同的流水模式
begin
    -- 时钟触发的流程，产生花样流水灯效果
    process(clk)
    begin
        if rising_edge(clk) then
            if enable = '1' then
                -- 根据 pattern_state 进行不同模式的赋值
                case pattern_state is
                    when 0  => shift_reg <= "10000000"; -- 从左向右
                    when 1  => shift_reg <= "01000000";
                    when 2  => shift_reg <= "00100000";
                    when 3  => shift_reg <= "00010000";
                    when 4  => shift_reg <= "00001000";
                    when 5  => shift_reg <= "00000100";
                    when 6  => shift_reg <= "00000010";
                    when 7  => shift_reg <= "00000001"; -- 到达最右端
                    when 8  => shift_reg <= "00000001"; -- 从右向左
                    when 9  => shift_reg <= "00000010";
                    when 10 => shift_reg <= "00000100";
                    when 11 => shift_reg <= "00001000";
                    when 12 => shift_reg <= "00010000";
                    when 13 => shift_reg <= "00100000";
                    when 14 => shift_reg <= "01000000";
                    when 15 => shift_reg <= "10000000"; -- 到达最左端
                    when 16 => shift_reg <= "00011000"; -- 对称扩展
                    when 17 => shift_reg <= "00100100";
                    when 18 => shift_reg <= "01000010";
                    when 19 => shift_reg <= "10000001";
                    when 20 => shift_reg <= "10000001"; -- 对称收缩
                    when 21 => shift_reg <= "01000010";
                    when 22 => shift_reg <= "00100100";
                    when 23 => shift_reg <= "00011000";
                    when others => shift_reg <= "00000000"; -- 保持熄灭
                end case;
                
                -- 切换到下一个状态
                if pattern_state = 23 then
                    pattern_state <= 0;
                else
                    pattern_state <= pattern_state + 1;
                end if;
            else
                -- 如果 enable 不为1，则关闭所有 LED
                shift_reg <= (others => '0');
                pattern_state <= 0;
            end if;
        end if;
    end process;

    -- 取反输出以适应低电平有效的LED，enable 为 0 时全部熄灭
    leds <= not shift_reg when enable = '1' else (others => '1');

end Behavioral;






