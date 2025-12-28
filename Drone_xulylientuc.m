%(Drone xử lý liên tục nha , nãy là đứng yên mà tính )
%% CHƯƠNG 4: MÔ PHỎNG VÒNG LẶP ĐIỀU KHIỂN (CONTROL LOOP)
 clc; close all;

% --- 1. THÔNG SỐ VẬT LÝ ---
m = 1.4; g = 9.81; L = 0.225;
kt = 2.984e-06; kd = 1.140e-07;

% --- 2. HỆ SỐ PID (Đã tinh chỉnh nhẹ để bay mượt) ---
Kp_z = 20; Ki_z = 0.5; Kd_z = 10;

% --- 3. KHỞI TẠO MÔ PHỎNG ---
z_target = 10;      % Mục tiêu bay lên 10 mét
z_current = 0;       % Vị trí ban đầu là mặt đất (0m)
v_current = 0;       % Vận tốc ban đầu bằng 0
dt = 0.01;           % Bước thời gian (10ms)
time = 0:dt:5;       % Chạy mô phỏng trong 5 giây

% Biến để lưu dữ liệu vẽ đồ thị
z_history = zeros(size(time));
Int_z = 0; Error_z_old = 0;

% --- 4. VÒNG LẶP THỜI GIAN (THE LOOP) ---
for i = 1:length(time)
    % A. Tính toán Sai số (Nhóm 1)
    Error_z = z_target - z_current;
    
    % B. Tính Tích phân và Đạo hàm (Nhóm 3)
    Int_z = Int_z + Error_z * dt;
    Der_z = (Error_z - Error_z_old) / dt;
    
    % C. Bộ điều khiển PID (Tính Lực nâng U1)
    U1 = Kp_z*Error_z + Ki_z*Int_z + Kd_z*Der_z + m*g;
    
    % D. Giả lập Vật lý (Nhóm 4 - Đơn giản hóa)
    % Gia tốc = (Lực nâng - Trọng lực) / Khối lượng
    accel_z = (U1 - m*g) / m;
    v_current = v_current + accel_z * dt; % Vận tốc = Vận tốc + Gia tốc * dt
    z_current = z_current + v_current * dt; % Vị trí = Vị trí + Vận tốc * dt
    
    % Lưu lại để vẽ
    z_history(i) = z_current;
    Error_z_old = Error_z;
end

% --- 5. VẼ ĐỒ THỊ KẾT QUẢ ---
plot(time, z_history, 'LineWidth', 2);
grid on; hold on;
yline(z_target, 'r--', 'Mục tiêu (10m)');
xlabel('Thời gian (s)'); ylabel('Độ cao (m)');
title('Mô phỏng Drone bay lên độ cao 10m');