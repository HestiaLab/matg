function open_model(P)
%OPEN_MODEL  展开参数并打开 Simulink 模型（GUI 观察/调参入口）。
%
%   工程快捷方式 "Open Model" 指向本函数。
%   先 push_params 再 open_system：参数不在 base workspace 时模型无法运行。

if nargin < 1, P = params(); end

ensure_dirs(P);
mdlFile = fullfile(P.modelDir, [P.mdlName '.slx']);
if ~isfile(mdlFile), build_model(P); end

push_params(P);
open_system(P.mdlName);
end
