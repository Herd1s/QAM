% 16-QAM 基础参数初始化
M = 16;
k = log2(M); % 每符号4比特

% 定义4-PAM的格雷码映射逻辑（二进制 00, 01, 11, 10 分别对应 -3, -1, 1, 3）
pam_mapping = [-3, -1, 3, 1]; 

% 为0到15的整数生成对应的 I 和 Q 幅度数组
LUT_I = zeros(1, 16);
LUT_Q = zeros(1, 16);

for i = 0:15
    % 将0-15转换为4位二进制字符，前2位给I路，后2位给Q路
    bin_val = dec2bin(i, 4);
    
    % 计算I路和Q路在pam_mapping中的索引 (加1是因为MATLAB索引从1开始)
    idx_I = bin2dec(bin_val(1:2)) + 1;
    idx_Q = bin2dec(bin_val(3:4)) + 1;
    
    % 填充查找表
    LUT_I(i+1) = pam_mapping(idx_I);
    LUT_Q(i+1) = pam_mapping(idx_Q);
end

% 16-QAM功率归一化因子 (理想16-QAM星座点平均功率为10)
norm_factor = 1 / sqrt(10);