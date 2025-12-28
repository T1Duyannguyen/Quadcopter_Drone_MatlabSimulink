% ==========================================
% CHƯƠNG 3: MA TRẬN XOAY VÀ BIẾN ĐỔI TỌA ĐỘ
% ==========================================

% 1. Thông số thiết kế Drone
L = 0.25; 
M1 = [ L;  L; 0]; M2 = [ L; -L; 0]; 
M3 = [-L; -L; 0]; M4 = [-L;  L; 0]; 
Motors_Body = [M1, M2, M3, M4];

% 2. Khai báo các góc xoay (Euler Angles) - Mày chỉnh ở đây
roll  = deg2rad(20);  % Nghiêng cánh (phi)
pitch = deg2rad(10);  % Gục đầu (theta)
yaw   = deg2rad(45);  % Quay mũi (psi)

% 3. Thiết lập Ma trận xoay tổng quát (Chương 3 - Quay từ Body sang Inertial)
% R = Rz(yaw) * Ry(pitch) * Rx(roll)
R_x = [1, 0, 0; 0, cos(roll), -sin(roll); 0, sin(roll), cos(roll)];
R_y = [cos(pitch), 0, sin(pitch); 0, 1, 0; -sin(pitch), 0, cos(pitch)];
R_z = [cos(yaw), -sin(yaw), 0; sin(yaw), cos(yaw), 0; 0, 0, 1];

R = R_z * R_y * R_x; % Đây là "thanh gươm" Ma trận xoay tổng hợp

% 4. PHÉP BIẾN ĐỔI THẦN THÁNH
% Nhân ma trận R với tất cả motor cùng lúc
Motors_Inertial = R * Motors_Body;

% 5. VẼ LÊN MÀN HÌNH (Sử dụng Full Parameters để quản lý)
fig = figure(1); clf; hold on; grid on; axis equal; view(3);

% --- Vẽ Drone cũ (Màu xám, nét đứt để làm mờ) ---
plot3(Motors_Body(1,:), Motors_Body(2,:), Motors_Body(3,:), 'Color', [0.7 0.7 0.7], 'Marker', 'x', 'LineStyle', 'none');
line([M1(1) M3(1)], [M1(2) M3(2)], [M1(3) M3(3)], 'Color', [0.7 0.7 0.7], 'LineStyle', '--');
line([M2(1) M4(1)], [M2(2) M4(2)], [M2(3) M4(3)], 'Color', [0.7 0.7 0.7], 'LineStyle', '--');

% --- Vẽ Drone mới sau khi xoay (Full Option) ---
% Tách tọa độ mới cho dễ nhìn
MI = Motors_Inertial; 

% Vẽ 4 motor mới
plot3(MI(1,:), MI(2,:), MI(3,:), ...
    'Color', [1 0 0], 'Marker', 'o', 'MarkerSize', 15, ...
    'MarkerFaceColor', [0 1 0], 'LineWidth', 2); 

% Nối cánh tay mới
line([MI(1,1) MI(1,3)], [MI(2,1) MI(2,3)], [MI(3,1) MI(3,3)], 'Color', [0 0 1], 'LineWidth', 3);
line([MI(1,2) MI(1,4)], [MI(2,2) MI(2,4)], [MI(3,2) MI(3,4)], 'Color', [0 0 1], 'LineWidth', 3);

% Decor không gian
xlabel('Trục X (North)'); ylabel('Trục Y (East)'); zlabel('Trục Z (Down)');
title(['Drone xoay: Roll=', num2str(rad2deg(roll)), ' Pitch=', num2str(rad2deg(pitch)), ' Yaw=', num2str(rad2deg(yaw))]);