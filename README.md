# FPGA--EPM570T100C5板子各模块的VHDL驱动

#### 介绍
ALTERA----EPM570T100的外设驱动与一些其他功能的驱动，VHDL构建
更适用于燕山大学宝宝EDA课设体质的FPGA例程



### 各模块代码说明

- ##### 输入：input

  - 特别说明：所有模块内部计数的部分都依赖于CLK，建议CLK输入为50MHz（即20ns）

- ##### 输出：output

- ##### 可修改值：在VHDL代码中修改，一般为全局变量



#### ConfigurableCounter（可编程计数器）

##### 输入：

- **CLK**：时钟信号
- **reset**：重置信号，'1'时重置计数

##### 输出：

- **q_units**：个位计数值输出（可直接接数码管输入端）
- **q_tens**：十位计数值输出
- **q_hundreds**：百位计数值输出
- **zero_flag**：当计数到最大值时，输出高电平

##### 可修改值：

- **CounterMax**：进制数，设置此值以修改为多少进制计数器
- **EdgeType**：进位标志类型，‘1' 表示上升沿，'0' 表示下降沿



#### ConfigurableDownCounter（可编程减数器）

##### 输入：

- **CLK**：时钟信号
- **enable**：使能引脚，启动递减信号，'1'时开始递减。
- **reset**：复位信号，高电平触发，使计数值恢复到初始值

##### 输出：

- **q_units**：个位计数值输出（可直接接数码管输入端）
- **q_tens**：十位计数值输出
- **zero_flag**：当减数致0时，输出高电平

##### 可修改值：

- **CounterMax**：进制数，设置此值以修改从何值开始递减。



#### Button_Con（按键控制）

##### 输入：

- **CLK**：时钟信号
- **button**：按钮输入信号（低电平按下，高电平抬起）

##### 输出：

- **enable**：即按下按键输出1，抬起按键输出0。用来控制需要按下抬起两种状态的使能信号。
- **fall_edge_detect**：检测按键下降沿的输出脉冲，按键按下一次反转一次电平（检测下降沿，即按下的那一刻）。



#### LED_Con（LED控制）

##### 输入：

- **CLK**：时钟信号
- **reset**：重置信号，高电平复位

##### 输出：

- **leds**：控制LED执行到那一步（0~7），搭配led_pattern使用

##### 可修改值：

- **led_pattern**：起始时LED状态，case led_pattern is中修改1，0以改变LED亮灭顺序。

- **DELAY**：控制LED亮灭顺序的间隔时间（50MHz约1s），值越小时间越短

  - $$
    DELAY_c = CLK * CLK_t
    $$

    

#### Buzzer_Con（蜂鸣器控制）

##### 输入：

- **CLK**：时钟信号
- **reset**：重置信号（高电平复位）

##### 输出：

- **buzzer**：蜂鸣器控制信号，直接接到蜂鸣器引脚上（P73）

##### 可修改值：

- **beat_duration**：音符持续时间（单位为时钟周期）

  - $$
    BPM(节拍时钟周期数) = 0.5 * CLK_f(频率)
    $$

- **note_duration：**节拍持续时间（单位为时钟周期），四分音符即BPM

  - 全音符：4个四分音符的时长
  - 二分音符：2个四分音符的时长
  - 四分音符：1个四分音符的时长
  - 八分音符：1/2个四分音符的时长
  - 十六分音符：1/4个四分音符的时长
  - 三十二分音符：1/8个四分音符的时长



#### Buzzer（音乐）

##### 输入：

- **CLK**：时钟信号（规定为50MHz）
- **enable**：使能信号，高电平工作

##### 输出：

- **buzzer**：直接接到蜂鸣器

##### 可修改值：

- **melody**：此处储存歌曲的乐谱



#### Adder（加法器）

##### 输入：

- **a，b**：两个数值
- **ci**：进位输入信号

**输出：**

- **co**：进位输出信号
- **s**：加后的输出数值



### 参与贡献

1.  Fork 本仓库
2.  新建 Feat_xxx 分支
3.  提交代码
4.  新建 Pull Request


### 特技

1.  使用 Readme\_XXX.md 来支持不同的语言，例如 Readme\_en.md, Readme\_zh.md
2.  Gitee 官方博客 [blog.gitee.com](https://blog.gitee.com)
3.  你可以 [https://gitee.com/explore](https://gitee.com/explore) 这个地址来了解 Gitee 上的优秀开源项目
4.  [GVP](https://gitee.com/gvp) 全称是 Gitee 最有价值开源项目，是综合评定出的优秀开源项目
5.  Gitee 官方提供的使用手册 [https://gitee.com/help](https://gitee.com/help)
6.  Gitee 封面人物是一档用来展示 Gitee 会员风采的栏目 [https://gitee.com/gitee-stars/](https://gitee.com/gitee-stars/)

