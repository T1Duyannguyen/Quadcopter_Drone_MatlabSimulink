% --- THIẾT LẬP BAN ĐẦU ---
L = 0.25; % Chiều dài cánh tay drone

% Tọa độ 4 motor (Hệ Body)
M1 = [ L;  L; 0]; 
M2 = [ L; -L; 0]; 
M3 = [-L; -L; 0]; 
M4 = [-L;  L; 0]; 
Motors_Body = [M1, M2, M3, M4];

% --- CẤU HÌNH HÌNH ẢNH (Dành cho bầy đàn sau này) ---
fig = figure(1); 
clf(fig);        % Xóa hình cũ để vẽ lại
hold on;         % Giữ lại các nét vẽ đè lên nhau

% --- VẼ 4 MOTOR (Sử dụng đầy đủ thuộc tính) ---
plot3(Motors_Body(1,:), Motors_Body(2,:), Motors_Body(3,:), ...
    'Color', [1 0 0], ...            % Màu đỏ (Hệ RGB: R=1, G=0, B=0)
    'Marker', 'o', ...               % Hình tròn (o), Hình vuông (s), Ngôi sao (*)
    'MarkerSize', 15, ...            % Độ lớn của điểm motor
    'MarkerEdgeColor', [0 0 0], ...  % Màu viền của motor (Đen)
    'MarkerFaceColor', [1 1 0], ...  % Màu ruột của motor (Vàng)
    'LineStyle', 'none', ...         % Không nối dây bằng lệnh plot này
    'LineWidth', 2, ...              % Độ dày nét vẽ viền
    'DisplayName', 'Cảm biến Motor'); % Tên hiển thị trong chú thích

% --- VẼ KHUNG CHỮ X (Sử dụng lệnh LINE đầy đủ) ---
% Nối Motor 1 với 3
line([M1(1) M3(1)], [M1(2) M3(2)], [M1(3) M3(3)], ...
    'Color', [0 0 1], ...            % Màu xanh dương
    'LineStyle', '-', ...            % Nét liền (dùng '--' cho nét đứt)
    'LineWidth', 3, ...              % Độ dày cánh tay drone
    'DisplayName', 'Cánh tay chính');

% Nối Motor 2 with 4
line([M2(1) M4(1)], [M2(2) M4(2)], [M2(3) M4(3)], ...
    'Color', [0 0 1], ...
    'LineStyle', '-', ...
    'LineWidth', 3);

% --- THIẾT LẬP KHÔNG GIAN 3D ---
grid on;            % Hiện lưới để dễ nhìn tọa độ
axis equal;         % Giữ tỉ lệ 1:1 (Không làm méo drone)
view(3);            % Góc nhìn 3D mặc định
xlabel('Trục X (Bắc)'); 
ylabel('Trục Y (Đông)'); 
zlabel('Trục Z (Xuống)');
title('Visualizer Drone Master - Full Parameters');