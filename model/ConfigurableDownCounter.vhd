-- 使用IEEE库
Library IEEE;
Use IEEE.std_logic_1164.ALL;

-- 实体定义部分
ENTITY ConfigurableDownCounter IS
    Generic(
        CounterMax : Integer := 40     -- 计数器初始值
    );
    Port(
        clk       : IN  Std_logic;              -- 时钟输入信号
        enable    : IN  Std_logic;              -- 启动递减信号，'1'时开始递减
        q_units   : OUT Integer Range 0 to 9;   -- 个位数输出，范围 0-9
        q_tens    : OUT Integer Range 0 to 9;   -- 十位数输出，范围 0-9
        zero_flag : OUT Std_logic               -- 当计数到0时，输出高电平
    );
END ConfigurableDownCounter;

-- 体系结构定义
ARCHITECTURE Behavior OF ConfigurableDownCounter IS
    -- 内部变量，保存个位和十位
    Signal unit_digit : Integer Range 0 to 9 := CounterMax mod 10;  -- 个位数
    Signal ten_digit  : Integer Range 0 to 9 := CounterMax / 10;    -- 十位数
BEGIN
    -- 计数器过程块，每个时钟周期检测 enable 信号
    Process(clk)
    Begin
        -- 仅在 enable 为高电平时递减
        If (clk'Event And clk = '1') Then
            If enable = '1' Then
                -- 如果个位数大于0，递减个位
                If unit_digit > 0 Then
                    unit_digit <= unit_digit - 1;
                Else
                    -- 个位数为0，检查十位数
                    If ten_digit > 0 Then
                        unit_digit <= 9;      -- 重置个位数为9
                        ten_digit <= ten_digit - 1;  -- 递减十位
                    Else
                        -- 如果十位和个位都为0，则保持为0
                        unit_digit <= 0;
                        ten_digit <= 0;
                    End If;
                End If;
            End If;
        End If;
    End Process;

    -- 将个位和十位数输出到端口
    q_units <= unit_digit;
    q_tens <= ten_digit;

    -- 当计数值为0时，zero_flag 输出高电平，否则输出低电平
    zero_flag <= '1' when (unit_digit = 0 and ten_digit = 0) else '0';
END Behavior;



