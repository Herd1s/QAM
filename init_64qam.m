% 64-QAM 纯手工查表数据生成
M = 64; 

% 64-QAM的I路和Q路分别对应 8-PAM (8个电平)
pam_levels = [-7, -5, -3, -1, 1, 3, 5, 7];
% 对应的 3-bit 格雷码十进制值 (这里补齐了数字！)
gray_vals = [0,1,3,2,6,7,5,4]; 

LUT_I = zeros(1, 64);
LUT_Q = zeros(1, 64);

for i = 0:63
    % 将 0~63 转为 6位二进制，前3位给I，后3位给Q
    bin_val = dec2bin(i, 6);
    val_I = bin2dec(bin_val(1:3));
    val_Q = bin2dec(bin_val(4:6));
    
    % 在格雷码数组中寻找对应的索引
    idx_I = find(gray_vals == val_I);
    idx_Q = find(gray_vals == val_Q);
    
    % 存入查表数组
    LUT_I(i+1) = pam_levels(idx_I);
    LUT_Q(i+1) = pam_levels(idx_Q);
end

% 64-QAM的平均功率归一化系数 (平均总功率为 42)
norm_factor = 1 / sqrt(42);