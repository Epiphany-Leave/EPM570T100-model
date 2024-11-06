-- 实体定义，用于描述计数器的接口和端口
ENTITY Counter IS
    Port(
        clk : IN Bit;          -- 时钟输入信号，用于驱动计数器的上升沿触发
        c   : OUT Bit;         -- 进位输出信号，当计数达到9时变为1
        q   : OUT Integer Range 0 To 9  -- 当前计数状态，输出0到9之间的整数
    );
END Counter;

-- 定义计数器的体系结构，使用变量来实现计数状态
ARCHITECTURE A OF Counter IS
    Signal qq : Integer Range 0 To 9; -- 信号qq用于存储计数状态，范围是0到9
BEGIN
    -- 进程定义，用于在时钟上升沿时执行计数逻辑
    Process (clk)
    Begin
        -- 检查时钟上升沿，并且确认clk信号为高电平
        If (clk'EVENT AND clk = '1') Then
            -- 如果计数值小于9，则计数加1；否则重置为0
            If qq < 9 Then
                qq <= qq + 1;      -- 当计数器小于9时，加1
            Else
                qq <= 0;           -- 当计数器等于9时，重置为0
            End If;
        End If;

        -- 将当前计数值赋给输出端口q
        q <= qq;
    End Process;

    -- 进位输出逻辑，当计数器达到9时，进位信号c为1，否则为0
    c <= '1' When qq = 9 Else '0';
END A;
