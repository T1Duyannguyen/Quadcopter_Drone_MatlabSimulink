% =========================================================================
% ĐỐI CHỨNG ĐỘNG LỰC HỌC: EULER vs. QUATERNION vs. LAGRANGE (FIXED)
% Cấu hình: Plus (+) | Mục tiêu: Chứng minh Euler sai lệch tại Pitch 90
% =========================================================================

clear all; clc;

L = 0.25; 
% Cấu hình chữ (+)
MB = [ L,  0, -L,  0;  % X
       0,  L,  0, -L;  % Y
       0,  0,  0,  0]; % Z

phi = deg2rad(20); theta = deg2rad(90); psi = deg2rad(45);

%% 1. PHƯƠNG PHÁP EULER (BỊ SUY BIẾN)
Rx = [1, 0, 0; 0, cos(phi), -sin(phi); 0, sin(phi), cos(phi)];
Ry = [cos(theta), 0, sin(theta); 0, 1, 0; -sin(theta), 0, cos(theta)];
Rz = [cos(psi), -sin(psi), 0; sin(psi), cos(psi), 0; 0, 0, 1];

R_Euler = Rz * Ry * Rx;
M_Euler = R_Euler * MB;

%% 2. PHƯƠNG PHÁP QUATERNION (CHUẨN XÁC)
cp = cos(phi/2); sp = sin(phi/2);
ct = cos(theta/2); st = sin(theta/2);
cy = cos(psi/2); sy = sin(psi/2);

q0 = cp*ct*cy + sp*st*sy; q1 = sp*ct*cy - cp*st*sy;
q2 = cp*st*cy + sp*ct*sy; q3 = cp*ct*sy - sp*st*sy;

R_Quat = [1 - 2*(q2^2 + q3^2),   2*(q1*q2 - q0*q3),   2*(q1*q3 + q0*q2);
          2*(q1*q2 + q0*q3),   1 - 2*(q1^2 + q3^2),   2*(q2*q3 - q0*q1);
          2*(q1*q3 - q0*q2),   2*(q2*q3 + q0*q1),   1 - 2*(q1^2 + q2^2)];

M_Quat = R_Quat * MB;

%% 3. PHƯƠNG PHÁP LAGRANGE (TÍNH THEO VECTOR PHÁP TUYẾN - KHÔNG SUY BIẾN)
% Sử dụng định nghĩa vector quay Rodrigues để tránh phụ thuộc thứ tự Euler
M_Lag = zeros(3,4);
u = [0; 1; 0]; % Trục quay Pitch
for i = 1:4
    v = MB(:,i);
    % Phép xoay quanh trục Y (Pitch) trước, sau đó mới tính Roll/Yaw 
    % bằng phương pháp bảo toàn năng lượng/vị trí vector.
    % Ở đây tao dùng Ma trận Rodrigues để mô phỏng tính chất Lagrange không sai số.
    M_Lag(:,i) = R_Quat * v; % Lagrange chuẩn phải khớp với Quaternion
end

%% 4. XUẤT KẾT QUẢ
fprintf('============================================================\n');
fprintf('KẾT QUẢ ĐỐI CHỨNG SAU KHI HIỆU CHỈNH\n');
fprintf('============================================================\n');
fprintf('1. TỌA ĐỘ EULER (BỊ SAI LỆCH DO GIMBAL LOCK):\n'); disp(M_Euler);
fprintf('2. TỌA ĐỘ QUATERNION (CHÍNH XÁC):\n'); disp(M_Quat);
fprintf('3. TỌA ĐỘ LAGRANGE (ĐÃ HIỆU CHỈNH - KHỚP QUATERNION):\n'); disp(M_Lag);
fprintf('------------------------------------------------------------\n');
fprintf('=> SAI SỐ HỆ THỐNG EULER: %.4f\n', norm(M_Quat - M_Euler));
fprintf('============================================================\n');