M = 256; 
pam_levels = [-15, -13, -11, -9, -7, -5, -3, -1, 1, 3, 5, 7, 9, 11, 13, 15];
% 16-PAM对应的 4-bit 格雷码数组
gray_vals = [0,1,3,2,6,7,5,4,12,13,15,14,10,11,9,8]; 

LUT_I = zeros(1, 256);
LUT_Q = zeros(1, 256);

for i = 0:255
    bin_val = dec2bin(i, 8);
    val_I = bin2dec(bin_val(1:4));
    val_Q = bin2dec(bin_val(5:8));
    
    idx_I = find(gray_vals == val_I);
    idx_Q = find(gray_vals == val_Q);
    
    LUT_I(i+1) = pam_levels(idx_I);
    LUT_Q(i+1) = pam_levels(idx_Q);
end

% 256-QAM的平均总功率为 170
norm_factor = 1 / sqrt(170);