% --- 数据处理部分 ---
clear; clc; close all;

% 1. 读取数据
%总场
load('a_A_tol_10.mat'); 
load('a_Ryu_A_tol_10.mat'); 
load('a_A_tol_ref.mat');


%总场
y1 = a_A_tol_10; 
y2 = a_Ryu_A_tol_10;
y3 = a_A_tol_ref; 
% %散射场
% y4 = a_A_sca_10; 
% y5 = a_Ryu_A_sca_10;
% y6 = a_A_sca_ref; 

% 方案 A：独立归一化 (适合对比波形形状、相位差异，忽略绝对幅值差异)
y1_norm = y1 / max(abs(y1));
y2_norm = y2 / max(abs(y2));
y3_norm = y3 / max(abs(y3));
% y4_norm = y4 / max(abs(y4));
% y5_norm = y5 / max(abs(y5));
% y6_norm = y6 / max(abs(y6));


% 2. 生成时间轴 (改为皮秒 ps)
dt_raw = 1.5407e-12; % 原始时间步长 (s)
dt = dt_raw * 1e12;  % 转换为 ps (1s = 10^12 ps)
nstep = 500;
t = (0:nstep-1) * dt; 
t = 0:nstep-1;         %改用时间步
% --- 绘图部分 ---

% 设置图片尺寸 (保持 IEEE 单栏宽度，但为了容纳大字体，高度稍作调整)
width = 7;  
height = 5; 
figure(1);
set(gcf, 'Units', 'inches', 'Position', [5, 5, width, height], 'PaperPositionMode', 'auto');

%% 绘制曲线
p3 = plot(t, y3_norm, 'Color', [1 0.6 0], 'LineWidth', 2, 'LineStyle', '-.', 'DisplayName',  'Reference');   
hold on;
p1 = plot(t, y1_norm, 'b', 'LineWidth', 2, 'DisplayName', 'CFS-PML'); 
hold on;
p2 = plot(t, y2_norm, 'r', 'LineWidth', 2,'LineStyle', '--', 'DisplayName', 'PML');

%%
% 1. 坐标轴全局设置
set(gca, 'FontName', 'Times New Roman', ...
         'FontSize', 13, ... 
         'FontWeight', 'normal', ... 
         'LineWidth', 1.5, ...   
         'TickDir', 'in', ...    
         'Box', 'on', ...        
         'XMinorTick', 'off', ... % %%% <--- [修改] 关闭小刻度
         'YMinorTick', 'off', ... % %%% <--- [修改] 关闭小刻度
         'XColor', [0 0 0], ...   % %%% <--- [修改] 强制 X轴线和刻度为纯黑
         'YColor', [0 0 0] );   % %%% <--- [修改] 强制 Y轴线和刻度为纯黑...

% 2. 坐标轴标签 (字号更大)
xlabel('Time Step', 'FontName', 'Times New Roman', 'FontSize', 15, 'FontWeight', 'normal','Color', [0 0 0]);
ylabel('{\it A_z}', 'FontName', 'Times New Roman', 'FontSize', 15, 'FontWeight', 'normal', 'Color', [0 0 0]);


% 3. 设置显示范围
axis tight; 
xlim([0,500]);
% xticks(unique([399:1:401, 401]));
ylim([-1.2,1.0]);
yticks(unique([-1.2:0.2:1.0, 1.0]));

% --- 图例设置 ---
hLegend = legend([p2, p1, p3]);
set(hLegend, 'FontName', 'Times New Roman', ...
             'FontSize', 14, ...      % 图例字号也相应调大
             'FontWeight', 'normal', ...
             'Location', 'northeast', ...
             'Box', 'on',...
             'LineWidth', 1.5, ...     
             'EdgeColor', [0 0 0], ... % %%% <--- [修改] 图例边框纯黑
             'TextColor', [0 0 0]); % %%% <--- [修改] 图例文字纯黑

