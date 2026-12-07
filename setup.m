function setup()
%SETUP  非工程方式使用时的引导脚本：加路径并准备好 GUI 运行所需的参数变量。
%
%  标准的工程化用法是直接打开 matg.prj——工程托管搜索路径并自动运行
%  startup.m。只有不加载工程时才需要手动执行：
%     >> setup
%     >> open_model()             % 展开参数并打开模型，之后可直接点"运行"

root = fileparts(mfilename('fullpath'));
dirs = {'src', 'tests', 'scripts', 'models'};
for k = 1:numel(dirs)
    addpath(fullfile(root, dirs{k}));
end

% GUI 里点"运行"之前，参数变量必须已存在于 base workspace；
% 没有的话直接帮你展开一次，省掉一个常见错误。
P = params();
if ~evalin('base', 'exist(''Tend'',''var'') == 1')
    push_params(P);
    fprintf('已把 params 展开到 base workspace（GUI 可直接运行）。\n');
end

fprintf('Paths added:\n');
for k = 1:numel(dirs)
    fprintf('  %s\n', fullfile(root, dirs{k}));
end
end
