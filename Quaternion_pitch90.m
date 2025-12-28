% =========================================================================
% CHƯƠNG 4: SO SÁNH CHI TIẾT CẤU TRÚC MA TRẬN EULER VÀ QUATERNION
% Kịch bản: Pitch (theta) = 90 độ - Trạng thái Gimbal Lock
% =========================================================================

%% 1. KHAI BÁO THÔNG SỐ VÀ GÓC XOAY
L = 0.5;                     % Chiều dài cánh tay đòn (m)
M1_body = [L; 0; 0];         % Tọa độ Motor 1 trong hệ trục thân (Body Frame)

phi   = deg2rad(20);         % Roll (Xoay quanh trục X)
theta = deg2rad(90);         % Pitch (Xoay quanh trục Y - Điểm suy biến)
psi   = deg2rad(45);         % Yaw (Xoay quanh trục Z)

%% 2. PHƯƠNG PHÁP MA TRẬN XOAY EULER (EULER ROTATION MATRIX)
% Khai báo đầy đủ các ma trận xoay theo từng trục
Rx = [1, 0, 0; 
      0, cos(phi), -sin(phi); 
      0, sin(phi), cos(phi)];

Ry = [cos(theta), 0, sin(theta); 
      0, 1, 0; 
     -sin(theta), 0, cos(theta)];

Rz = [cos(psi), -sin(psi), 0; 
      sin(psi), cos(psi), 0; 
      0, 0, 1];

% Ma trận xoay tổng hợp (Thứ tự Z-Y-X: R = Rz * Ry * Rx)
% Tại theta = 90 deg, ma trận này sẽ bị suy biến toán học
R_Euler = Rz * Ry * Rx;

% Tính toán tọa độ đầu ra
M1_Inertial_Euler = R_Euler * M1_body;

%% 3. PHƯƠNG PHÁP QUATERNION (QUATERNION MATRIX)
% Bước 3.1: Tính toán các thành phần Quaternion từ góc Euler
cp = cos(phi/2); sp = sin(phi/2);
ct = cos(theta/2); st = sin(theta/2);
cy = cos(psi/2); sy = sin(psi/2);

q0 = cp*ct*cy + sp*st*sy; % Phần thực
q1 = sp*ct*cy - cp*st*sy; % Phần ảo i
q2 = cp*st*cy + sp*ct*sy; % Phần ảo j
q3 = cp*ct*sy - sp*st*sy; % Phần ảo k

% Bước 3.2: Thiết lập ma trận xoay từ Quaternion (R_Quat)
% Ma trận này không sử dụng các hàm lượng giác trực tiếp
R_Quat = [1 - 2*(q2^2 + q3^2),   2*(q1*q2 - q0*q3),   2*(q1*q3 + q0*q2);
          2*(q1*q2 + q0*q3),   1 - 2*(q1^2 + q3^2),   2*(q2*q3 - q0*q1);
          2*(q1*q3 - q0*q2),   2*(q2*q3 + q0*q1),   1 - 2*(q1^2 + q2^2)];

% Tính toán tọa độ đầu ra
M1_Inertial_Quat = R_Quat * M1_body;

%% 4. XUẤT KẾT QUẢ ĐỐI CHỨNG RA COMMAND WINDOW
fprintf('--------------------------------------------------\n');
fprintf('SO SÁNH KẾT QUẢ TẠI GÓC CHẾT (PITCH = 90 DEG)\n');
fprintf('--------------------------------------------------\n');
fprintf('Ma trận xoay Euler (R_Euler):\n'); disp(R_Euler);
fprintf('Ma trận xoay Quaternion (R_Quat):\n'); disp(R_Quat);
fprintf('--------------------------------------------------\n');
fprintf('Tọa độ Motor 1 (Euler):      x = %8.4f, y = %8.4f, z = %8.4f\n', M1_Inertial_Euler);
fprintf('Tọa độ Motor 1 (Quaternion): x = %8.4f, y = %8.4f, z = %8.4f\n', M1_Inertial_Quat);
fprintf('--------------------------------------------------\n');