% === THÔNG SỐ VẬT LÝ ===
g = 9.81; m = 1.2; L = 0.225;
Ix = 0.0123; Iy = 0.0123; Iz = 0.0224;

% === HỆ SỐ LỰC NÂNG & MOMEN ===
kf = 3.13E-5;   
km = 7.5E-7;    

% === BỘ PID "SIÊU ỔN ĐỊNH" (Dùng cái này đồ thị sẽ nằm ngang) ===
Kp_rp = 0.8; Ki_rp = 0.0; Kd_rp = 0.4; % Roll/Pitch
Kp_y = 1.0; Ki_y = 0.0; Kd_y = 0.1;   % Yaw
Kp_z = 20.0; Ki_z = 2.0; Kd_z = 10.0; % Altitude (Độ cao)

% === HỆ SỐ CẢN KHÍ ĐỘNG HỌC (Góc tấn Alpha/Trượt Beta) ===
Cd = 0.15; 
Cq = 0.1;  

disp('--- Đã nạp thông số thành công! Quay lại Simulink để bấm Run ---');