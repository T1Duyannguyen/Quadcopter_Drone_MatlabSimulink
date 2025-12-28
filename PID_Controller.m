% ==========================================================
% BẢN FULL THAM SỐ CẤU HÌNH QUADCOPTER (TỐI ƯU ĐỘ ỔN ĐỊNH)
% ==========================================================

% === 1. THAM SỐ VẬT LÝ ===
g = 9.81;               % Gia tốc trọng trường (m/s^2)
m = 1.2;                % Khối lượng drone (kg)
L = 0.225;              % Khoảng cách từ tâm đến động cơ (m)
Ix = 0.0123;            % Moment quán tính trục x (kg.m^2)
Iy = 0.0123;            % Moment quán tính trục y (kg.m^2)
Iz = 0.0224;            % Moment quán tính trục z (kg.m^2)

% === 2. THAM SỐ ĐỘNG CƠ VÀ CÁNH QUẠT ===
kf = 3.13E-5;           % Hệ số lực đẩy (N/(rad/s)^2)
km = 7.5E-7;            % Hệ số mô-men cản (N*m/(rad/s)^2)
tau_m = 0.02;           % Hằng số thời gian động cơ (s)
w_max = 900;            % Giới hạn tốc độ góc động cơ (rad/s) để tránh lỗi số học

% === 3. THAM SỐ ĐIỀU KHIỂN PID (Đã hiệu chỉnh Band 9 ổn định) ===
% PID cho Roll và Pitch (Cần dập tắt dao động nhanh)
Kp_rp = 1.8;            % Giảm mạnh để không bị "gắt" gây lật drone
Ki_rp = 0.01;           % Rất nhỏ để triệt tiêu sai số xác lập chậm
Kd_rp = 0.5;            % Tăng cao để tạo hiệu ứng "giảm chấn", giúp drone mượt

% PID cho Yaw (Cần sự êm ái hơn)
Kp_y = 2.5;             
Ki_y = 0.05;     
Kd_y = 0.15;     

% === 4. THAM SỐ CẢM BIẾN (IMU) & BỘ LỌC ===
dt = 0.001;             % Thời gian lấy mẫu (Khuyên dùng 1ms cho ổn định)
gyro_bias = [0.01; 0.01; 0.01]; 
gyro_noise_std = 0.002; % Giảm nhiễu để bộ PID không bị nhạy quá mức
accel_noise_std = 0.005; 
tau_filter = 0.05;      % Bộ lọc nhanh hơn để giảm trễ pha trong điều khiển

