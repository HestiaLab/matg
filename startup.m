%STARTUP  工程启动脚本：由 MATLAB Project 在打开 matg.prj 时自动运行。
%
%   搜索路径由工程托管（src / tests / scripts / models），
%   这里只负责把 Simulink 模型运行所需的参数变量展开到 base workspace，
%   避免 GUI 里点"运行"时报"函数或变量 'Tend' 无法识别"。
%
%   非工程方式使用：在工程根目录运行 setup。

if exist('params', 'file') ~= 2
    % 工程路径尚未生效时的兜底（例如手动运行本脚本）
    addpath(fullfile(fileparts(mfilename('fullpath')), 'src'));
end

if ~exist('Tend', 'var')
    push_params(params());
    fprintf('[startup] 参数已展开到 base workspace，可打开并运行模型。\n');
end
