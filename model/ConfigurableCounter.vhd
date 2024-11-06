-- 使用IEEE库
Library IEEE;
Use IEEE.std_logic_1164.ALL;

-- 实体定义部分
ENTITY ConfigurableCounter IS
    Generic(
        CounterMax : Integer := 999;     -- 计数器最大值（默认为999）
        EdgeType   : Std_logic := '1'    -- 边沿类型：'1' 表示上升沿，'0' 表示下降沿
    );
    Port(
        clk         : IN  Std_logic;               -- 时钟输入信号
        reset       : IN  Std_logic;               -- 重置信号，'1'时重置计数
        q_units     : OUT Integer Range 0 to 9;    -- 个位数输出，范围 0-9
        q_tens      : OUT Integer Range 0 to 9;    -- 十位数输出，范围 0-9
        q_hundreds  : OUT Integer Range 0 to 9;    -- 百位数输出，范围 0-9
        zero_flag   : OUT Std_logic                -- 当计数到最大值时，输出高电平
    );
END ConfigurableCounter;

-- 体系结构定义
ARCHITECTURE Behavior OF ConfigurableCounter IS
    -- 内部变量，用于保存个位、十位和百位的值
    Signal unit_digit  : Integer Range 0 to 9 := 0;
    Signal ten_digit   : Integer Range 0 to 9 := 0;
    Signal hundred_digit : Integer Range 0 to 9 := 0;
BEGIN
    -- 计数器过程块，检测时钟信号的上升沿或下降沿
    Process(clk)
    Begin
        If (reset = '1') Then
            -- 重置计数器各位数值为0
            unit_digit <= 0;
            ten_digit <= 0;
            hundred_digit <= 0;
        Elsif (clk'Event And clk = EdgeType) Then
            -- 个位数递增
            If unit_digit = 9 Then
                unit_digit <= 0;

                -- 十位数进位
                If ten_digit = 9 Then
                    ten_digit <= 0;

                    -- 百位数进位
                    If hundred_digit = 9 Then
                        hundred_digit <= 0;   -- 达到最大计数值，归零
                    Else
                        hundred_digit <= hundred_digit + 1;
                    End If;

                Else
                    ten_digit <= ten_digit + 1;
                End If;

            Else
                unit_digit <= unit_digit + 1;
            End If;
        End If;
    End Process;

    -- 将个位、十位、百位输出
    q_units <= unit_digit;
    q_tens <= ten_digit;
    q_hundreds <= hundred_digit;

    -- 当计数达到最大值时，zero_flag 输出高电平，否则输出低电平
    zero_flag <= '1' when (unit_digit = 0 and ten_digit = 0 and hundred_digit = 0) else '0';
END Behavior;


