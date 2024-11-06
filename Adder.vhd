-- 引入IEEE标准库，用于逻辑操作和数据类型定义
Library IEEE;
Use IEEE.std_logic_1164.ALL;      -- 引入标准逻辑1164库，定义逻辑数据类型std_logic
Use IEEE.std_logic_unsigned.ALL;  -- 引入标准逻辑库，提供无符号运算功能

-- 实体定义部分，描述加法器的接口和参数
ENTITY Adder IS
    -- 定义一个通用参数myWidth，指定数据宽度，默认为8位
    Generic(myWidth: Integer := 8);

    -- 定义输入和输出端口
    Port(
        a, b : IN  Std_logic_vector(myWidth-1 Downto 0); -- 输入信号a和b，均为myWidth位的标准逻辑向量
        ci   : IN  Std_logic;                            -- 进位输入信号
        cc   : OUT Std_logic;                            -- 进位输出信号
        s    : OUT Std_logic_vector(myWidth-1 Downto 0)  -- 输出和信号s，为myWidth位的标准逻辑向量
    );
END Adder;

-- 定义加法器的体系结构，实现具体的加法运算逻辑
ARCHITECTURE A OF Adder IS
    -- 定义内部信号用于存储计算过程中的值
    Signal aa, bb: Std_logic_vector(myWidth Downto 0);  -- 中间变量aa和bb，用于存放a和b加上进位后的结果
    Signal ss    : Std_logic_vector(myWidth Downto 0);  -- 中间变量ss，用于存放运算结果

BEGIN
    -- 给中间变量aa和bb赋值，将输入信号a、b与进位信号扩展为myWidth+1位
    aa <= '0' & a;  -- 在a的高位添加0，扩展为myWidth+1位，用于处理进位
    bb <= '0' & b;  -- 在b的高位添加0，扩展为myWidth+1位，用于处理进位

    -- 实现加法运算，将输入a、b和进位ci进行相加，存储在ss中
    ss <= aa + bb + ci;  -- 执行加法运算，包含进位输入ci

    -- 将加法结果的高位作为进位输出cc，低位作为加法结果输出s
    cc <= ss(myWidth);                 -- 将加法结果的最高位赋给进位输出cc
    s  <= ss(myWidth-1 Downto 0);      -- 将加法结果的低myWidth位赋给输出s

END A;
