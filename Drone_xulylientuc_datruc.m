%% CHƯƠNG 4: MÔ PHỎNG ĐIỀU KHIỂN ĐA TRỤC (POSITION CONTROL)
clc; close all;

% ==========================================
% 1. THÔNG SỐ VẬT LÝ (NHÓM 4)
% ==========================================
m = 1.4; g = 9.81; L = 0.225;
kt = 2.984e-06; kd = 1.140e-07;
dt = 0.01;              % Bước thời gian
time = 0:dt:10;         % Mô phỏng trong 10 giây

% ==========================================
% 2. THIẾT LẬP MỤC TIÊU (TARGET TỌA ĐỘ)
% ==========================================
x_tar = 5; y_tar = 5; z_tar = 10;

% ==========================================
% 3. KHỞI TẠO HỆ SỐ PID
% ==========================================
% PID Vị trí (Tầng ngoài - Tính góc nghiêng)
Kp_pos = 0.4; Ki_pos = 0.01; Kd_pos = 0.15;

% PID Độ cao (Trục Z)
Kp_z = 25; Ki_z = 0.5; Kd_z = 10;

% ==========================================
% 4. KHỞI TẠO TRẠNG THÁI BAN ĐẦU
% ==========================================
x=0; y=0; z=0; vx=0; vy=0; vz=0;
int_x=0; int_y=0; int_z=0;
ex_old=0; ey_old=0; ez_old=0;

history = zeros(length(time), 3); % Lưu quỹ đạo

% ==========================================
% 5. VÒNG LẶP MÔ PHỎNG (MAIN LOOP)
% ==========================================
for i = 1:length(time)
    % --- Bước A: Tính sai số hiện tại ---
    ex = x_tar - x; 
    ey = y_tar - y; 
    ez = z_tar - z;
    
    % --- Bước B: PID Tầng ngoài (X, Y -> Góc nghiêng Theta, Phi) ---
    % Trục X điều khiển qua góc Pitch (theta)
    theta_cmd = Kp_pos*ex + Ki_pos*int_x + Kd_pos*((ex-ex_old)/dt);
    % Trục Y điều khiển qua góc Roll (phi)
    phi_cmd   = -(Kp_pos*ey + Ki_pos*int_y + Kd_pos*((ey-ey_old)/dt));

    % --- Bước C: PID Độ cao (Tính U1) ---
    U1 = Kp_z*ez + Ki_z*int_z + Kd_z*((ez-ez_old)/dt) + m*g;

    % --- Bước D: Giả lập Vật lý (Nhóm 4) ---
    % Gia tốc dựa trên góc nghiêng và lực nâng
    ax = g * theta_cmd; 
    ay = -g * phi_cmd; 
    az = (U1 - m*g)/m;

    % Cập nhật vận tốc và vị trí (Tích phân Euler)
    vx = vx + ax*dt; x = x + vx*dt;
    vy = vy + ay*dt; y = y + vy*dt;
    vz = vz + az*dt; z = z + vz*dt;

    % --- Bước E: Lưu dữ liệu và cập nhật sai số cũ ---
    history(i,:) = [x, y, z];
    int_x = int_x + ex*dt; int_y = int_y + ey*dt; int_z = int_z + ez*dt;
    ex_old = ex; ey_old = ey; ez_old = ez;
end

% ==========================================
% 6. VẼ KẾT QUẢ (PLOTTING)
% ==========================================
figure('Name', 'Mo phong Drone Da Truc');
plot3(history(:,1), history(:,2), history(:,3), 'b', 'LineWidth', 2);
grid on; hold on;
plot3(x_tar, y_tar, z_tar, 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
xlabel('Trục X (m)'); ylabel('Trục Y (m)'); zlabel('Độ cao Z (m)');
title('Quỹ đạo bay 3D của Drone tới điểm (5, 5, 10)');
legend('Quỹ đạo bay', 'Điểm đích');
view(3); % Góc nhìn 3D mặc định