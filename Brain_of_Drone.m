%% CHƯƠNG 4: MÔ HÌNH TOÁN HỌC VÀ BỘ ĐIỀU KHIỂN DRONE
clc;

% ==========================================
% 1. KHAI BÁO HẰNG SỐ VẬT LÝ (System Parameters)
% ==========================================
m  = 1.4;            % Khối lượng tổng (kg)
g  = 9.81;           % Gia tốc trọng trường (m/s^2)
L  = 0.225;          % Chiều dài cánh tay đòn (m)
kt = 2.984e-06;      % Hệ số lực đẩy (Thrust coefficient)
kd = 1.140e-07;      % Hệ số lực cản (Drag coefficient)

% ==========================================
% 2. KHAI BÁO HỆ SỐ PID (Tuning Gains)
% ==========================================
% Trục Z (Độ cao)
Kp_z = 25; Ki_z = 0.1; Kd_z = 10;
% Trục Phi (Roll)
Kp_phi = 1.5; Ki_phi = 0.01; Kd_phi = 0.5;
% Trục Theta (Pitch)
Kp_theta = 1.5; Ki_theta = 0.01; Kd_theta = 0.5;
% Trục Psi (Yaw)
Kp_psi = 1.0; Ki_psi = 0.01; Kd_psi = 0.3;

% ==========================================
% 3. ĐẦU VÀO GIẢ LẬP (Giả sử drone đang bị lệch)
% ==========================================
% Sai số = (Mục tiêu - Thực tế)
Error_z     = 0.5;   % Lệch độ cao 0.5m
Error_phi   = 0.1;   % Lệch góc Roll 0.1 rad
Error_theta = 0.05;  % Lệch góc Pitch 0.05 rad
Error_psi   = 0.1;   % Lệch góc Yaw 0.1 rad

% Các biến tích phân (Integral) và đạo hàm (Derivative) 
% (Trong vòng lặp thực tế cái này sẽ cập nhật liên tục)
Int_z = 0.1; Der_z = 0;
Int_phi = 0; Der_phi = 0;
Int_theta = 0; Der_theta = 0;
Int_psi = 0; Der_psi = 0;

% ==========================================
% 4. BỘ ĐIỀU KHIỂN PID (Tính toán tín hiệu U)
% ==========================================
U1 = Kp_z*Error_z + Ki_z*Int_z + Kd_z*Der_z + m*g; % Thêm m*g để thắng trọng lực
U2 = Kp_phi*Error_phi + Ki_phi*Int_phi + Kd_phi*Der_phi;
U3 = Kp_theta*Error_theta + Ki_theta*Int_theta + Kd_theta*Der_theta;
U4 = Kp_psi*Error_psi + Ki_psi*Int_psi + Kd_psi*Der_psi;

% ==========================================
% 5. MA TRẬN MIXER (Đổi từ U sang bình phương tốc độ quay w^2)
% ==========================================
% Công thức đảo ngược dựa trên quy ước X-frame
w2_1 = U1/(4*kt) - U2/(4*L*kt) + U3/(4*L*kt) - U4/(4*kd); % Sau-Phải
w2_2 = U1/(4*kt) + U2/(4*L*kt) + U3/(4*L*kt) + U4/(4*kd); % Sau-Trái
w2_3 = U1/(4*kt) + U2/(4*L*kt) - U3/(4*L*kt) - U4/(4*kd); % Trước-Trái
w2_4 = U1/(4*kt) - U2/(4*L*kt) - U3/(4*L*kt) + U4/(4*kd); % Trước-Phải

% ==========================================
% 6. KẾT QUẢ ĐẦU RA (Tốc độ quay của 4 motor - rad/s)
% ==========================================
% Dùng max(0,...) để tránh khai căn số âm nếu PID tính sai
omega = sqrt(max(0, [w2_1; w2_2; w2_3; w2_4]));

fprintf('Tốc độ quay 4 motor (rad/s):\n');
disp(omega);