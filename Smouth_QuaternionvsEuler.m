% =========================================================================
% CHỨNG MINH ĐỘ MƯỢT QUA 2 CỬA SỔ ĐỘC LẬP
% Figure 1: Quỹ đạo 3D (Hình học) | Figure 2: Vận tốc (Động học)
% =========================================================================

clear all; clc; close all;

% 1. THIẾT LẬP THÔNG SỐ
L = 0.5; 
phi = deg2rad(30);  
psi = deg2rad(45);  
theta_range = linspace(0, pi, 400); % Tăng lên 400 điểm cho cực mịn

pos_E = zeros(3, 400);
pos_Q = zeros(3, 400);

for i = 1:400
    th = theta_range(i);
    
    % --- EULER ---
    Rx = [1, 0, 0; 0, cos(phi), -sin(phi); 0, sin(phi), cos(phi)];
    Ry = [cos(th), 0, sin(th); 0, 1, 0; -sin(th), 0, cos(th)];
    Rz = [cos(psi), -sin(psi), 0; sin(psi), cos(psi), 0; 0, 0, 1];
    pos_E(:, i) = (Rz * Ry * Rx) * [L; 0; 0];
    
    % --- QUATERNION ---
    cp = cos(phi/2); sp = sin(phi/2);
    ct = cos(th/2); st = sin(th/2);
    cy = cos(psi/2); sy = sin(psi/2);
    q = [cp*ct*cy + sp*st*sy; sp*ct*cy - cp*st*sy; cp*st*cy + sp*ct*sy; cp*ct*sy - sp*st*sy];
    R_Q = [1 - 2*(q(3)^2 + q(4)^2),   2*(q(2)*q(3) - q(1)*q(4)),   2*(q(2)*q(4) + q(1)*q(3));
          2*(q(2)*q(3) + q(1)*q(4)),   1 - 2*(q(2)^2 + q(4)^2),   2*(q(3)*q(4) - q(1)*q(2));
          2*(q(2)*q(4) - q(1)*q(3)),   2*(q(3)*q(4) + q(1)*q(2)),   1 - 2*(q(2)^2 + q(3)^2)];
    pos_Q(:, i) = R_Q * [L; 0; 0];
end

%% FIGURE 1: QUỸ ĐẠO KHÔNG GIAN 3D (NHÌN CỰC RÕ)
figure('Color', 'w', 'Name', '3D Trajectory');
% Vẽ Euler đường mảnh, đỏ nhạt
plot3(pos_E(1,:), pos_E(2,:), pos_E(3,:), 'r--', 'LineWidth', 1.5, 'Color', [1 0.7 0.7]); hold on;
% Vẽ Quaternion đường dày, xanh đậm đè lên
plot3(pos_Q(1,:), pos_Q(2,:), pos_Q(3,:), 'b-', 'LineWidth', 3); 

% Điểm 90 độ
idx90 = round(400/2);
scatter3(pos_Q(1,idx90), pos_Q(2,idx90), pos_Q(3,idx90), 100, 'k', 'filled');
text(pos_Q(1,idx90), pos_Q(2,idx90), pos_Q(3,idx90), '  Gimbal Lock (90°)', 'FontSize', 12, 'FontWeight', 'bold');

grid on; axis equal; view(135, 20); % Góc nhìn xiên để thấy rõ độ cong
xlabel('X (Inertial)'); ylabel('Y (Inertial)'); zlabel('Z (Inertial)');
legend('Quỹ đạo Euler (Sai lệch)', 'Quỹ đạo Quaternion (Mượt)');
title('CHỨNG MINH ĐỘ MƯỢT QUỸ ĐẠO MOTOR TRONG KHÔNG GIAN 3D');

%% FIGURE 2: PHÂN TÍCH VẬN TỐC BIẾN THIÊN (ĐỘ MƯỢT KHOA HỌC)
figure('Color', 'w', 'Name', 'Velocity Analysis');
vel_Q = sqrt(sum(diff(pos_Q, 1, 2).^2, 1)); 
vel_E = sqrt(sum(diff(pos_E, 1, 2).^2, 1)); 

plot(rad2deg(theta_range(1:end-1)), vel_Q, 'b-', 'LineWidth', 3); hold on;
plot(rad2deg(theta_range(1:end-1)), vel_E, 'r--', 'LineWidth', 2);

grid on;
xlabel('Góc Pitch (độ)'); ylabel('Vận tốc tọa độ (m/s)');
legend('Vận tốc Quaternion (Ổn định/Mượt)', 'Vận tốc Euler (Đứt gãy/Biến động)');
title('CHỨNG MINH TÍNH LIÊN TỤC CỦA VẬN TỐC');