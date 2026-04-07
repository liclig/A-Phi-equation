clc;
clear all;
close all;

% --- 1. 数据加载与计算 ---
load("a_Ryu_A_sca_10.mat")
load("a_Ryu_A_sca_ref.mat")

load("a_A_sca_10.mat")
load("a_A_sca_ref.mat")

% 计算相对误差 (dB)

RE_Ryu_10 = 20*log10( abs( a_Ryu_A_sca_10 - a_Ryu_A_sca_ref )/max(abs( a_Ryu_A_sca_ref )) );
RE_10 = 20*log10( abs( a_A_sca_10 - a_A_sca_ref )/max(abs( a_A_sca_ref)) );


% 时间轴
dt_raw = 1.5407e-12; 
dt = dt_raw * 1e12;  
nstep = 500;
t = (0:nstep-1) * dt; 
t = 0:nstep-1;         %改用时间步

% --- 绘图部分 ---
% 设置图片尺寸 (标准 IEEE 单栏加宽)
width = 7;  
height = 5; 
figure(1);
set(gcf, 'Units', 'inches', 'Position', [5, 5, width, height], 'PaperPositionMode', 'auto');


% % --- 标记参数 ---
% mk_idx = 1:15:nstep; % %%% <--- [修改] 步长设为 20，让标记数量变多、变密集
% mk_size = 5;         % 标记大小保持适中


% === 第一组：Ryu 方法 (点划线，无标记) ===

p1 = plot(t, RE_Ryu_10, 'Color', 'r',   'LineStyle', '-.', 'LineWidth', 1.5, ...
    'DisplayName', '10 layers PML');
hold on;
% === 第二组：Std 方法 (实线 + 密集标记) ===
% 
p2 = plot(t, RE_10, 'Color', 'b',   'LineStyle', '-', 'LineWidth', 1.5, ...
    'DisplayName', '10 layers CFS-PML');

% --- 格式美化 (模板化设置) ---
% 1. 坐标轴全局设置
set(gca, 'FontName', 'Times New Roman', ...
         'FontSize', 13, ... 
         'FontWeight', 'normal', ... 
         'LineWidth', 1.5, ...   
         'TickDir', 'in', ...    
         'Box', 'on', ...        
         'XMinorTick', 'off', ... 
         'YMinorTick', 'off', ... 
         'XColor', [0 0 0], ...   % 强制纯黑
         'YColor', [0 0 0] );     % 强制纯黑
            
% 2. 坐标轴标签 (字号更大)
xlabel('Time Step', 'FontName', 'Times New Roman', 'FontSize', 15, 'FontWeight', 'normal','Color', [0 0 0]);
ylabel('Relative Reflection Error (dB)', 'FontName', 'Times New Roman', 'FontSize', 15, 'FontWeight', 'normal', 'Color', [0 0 0]);

% 3. 设置显示范围
axis tight; 
xlim([50,500]);
ylim([-220, -80]); 

% --- 图例设置 ---
hLegend = legend('show');
set(hLegend, 'FontName', 'Times New Roman', ...
             'FontSize', 14, ...      % 图例字号也相应调大
             'FontWeight', 'normal', ...
             'Location', 'southeast', ...
             'Box', 'on',...
             'LineWidth', 1.5, ...     
             'EdgeColor', [0 0 0], ... % %%% <--- [修改] 图例边框纯黑
             'TextColor', [0 0 0]); % %%% <--- [修改] 图例文字纯黑
            




