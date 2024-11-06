library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Buzzer is
    port (
        clk     : in std_logic;        -- 时钟信号
        enable   : in std_logic;        -- 复位信号（低电平有效）
        beep    : out std_logic        -- 蜂鸣器输出
    );
end Buzzer;

architecture Behavioral of Buzzer is
    constant CLK_FRE : integer := 50; -- 时钟频率 (MHz)

    -- 定义音符频率周期常量（单位：时钟周期数）
    constant C_CYCLE : integer := 23889;  -- 音符 1 (Do)
    constant D_CYCLE : integer := 21282;  -- 音符 2 (Re)
    constant E_CYCLE : integer := 18961;  -- 音符 3 (Mi)
    constant F_CYCLE : integer := 17944;  -- 音符 4 (Fa)
    constant G_CYCLE : integer := 15943;  -- 音符 5 (Sol)
    constant A_CYCLE : integer := 14204;  -- 音符 6 (La)
    constant REST_CYCLE : integer := 0;   -- 休止符

    -- 旋律和节奏定义
    type melody_array is array (0 to 31) of integer;
    constant melody : melody_array := (
        C_CYCLE, C_CYCLE, G_CYCLE, G_CYCLE, A_CYCLE, A_CYCLE, G_CYCLE, REST_CYCLE, -- 1 1 5 5 6 6 5 -
        F_CYCLE, F_CYCLE, E_CYCLE, E_CYCLE, D_CYCLE, D_CYCLE, C_CYCLE, REST_CYCLE, -- 4 4 3 3 2 2 1 -
        G_CYCLE, G_CYCLE, F_CYCLE, F_CYCLE, E_CYCLE, E_CYCLE, D_CYCLE, REST_CYCLE, -- 5 5 4 4 3 3 2 -
        G_CYCLE, G_CYCLE, F_CYCLE, F_CYCLE, E_CYCLE, E_CYCLE, D_CYCLE, REST_CYCLE  -- 5 5 4 4 3 3 2 -
    );

    signal cnt         : integer := 0;           -- 音符时间计数器
    signal cnt_cycle   : integer := 0;           -- 音符频率的分频计数器
    signal time_cycle  : integer := 0;           -- 单个音符的时间周期
    signal duty_data   : integer := 0;           -- 占空比数据
    signal address     : integer range 0 to 31 := 0; -- 音符地址
    signal cycle       : integer := 0;           -- 当前音符的分频周期

begin

    -- 设置当前音符的分频周期
    process(clk, enable)
    begin
        if enable = '0' then
            cycle <= 0;
        elsif rising_edge(clk) then
            cycle <= melody(address);
        end if;
    end process;

    -- 计算单个音符的时间周期
    process(clk, enable)
    begin
        if enable = '0' then
            time_cycle <= 0;
        elsif rising_edge(clk) then
            time_cycle <= 25000000; -- 每个音符播放时间
        end if;
    end process;

    -- 音符时间计数器
    process(clk, enable)
    begin
        if enable = '0' then
            cnt <= 0;
        elsif rising_edge(clk) then
            if cnt = time_cycle then
                cnt <= 0;
            else
                cnt <= cnt + 1;
            end if;
        end if;
    end process;

    -- 地址计数器
    process(clk, enable)
    begin
        if enable = '0' then
            address <= 0;
        elsif rising_edge(clk) then
            if address = 31 and cnt = time_cycle then
                address <= 0; -- 播放完旋律后回到开头
            elsif cnt = time_cycle then
                address <= address + 1;
            end if;
        end if;
    end process;

    -- 频率计数器
    process(clk, enable)
    begin
        if enable = '0' then
            cnt_cycle <= 0;
        elsif rising_edge(clk) then
            if cnt_cycle = cycle or cnt = time_cycle then
                cnt_cycle <= 0;
            else
                cnt_cycle <= cnt_cycle + 1;
            end if;
        end if;
    end process;

    -- 计算占空比
    process(cycle)
    begin
        duty_data <= cycle / 4;
    end process;

    -- PWM 输出控制
    process(clk, enable)
    begin
        if enable = '0' then
            beep <= '0';
        elsif rising_edge(clk) then
            if cnt_cycle >= duty_data then
                beep <= '1';
            else
                beep <= '0';
            end if;
        end if;
    end process;

end Behavioral;


