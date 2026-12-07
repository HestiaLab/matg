function plan = buildfile
%BUILDFILE  工程自动化入口（MATLAB buildtool）。
%
%   在工程根目录执行：
%     buildtool          % 默认任务：check + test
%     buildtool build    % 用代码生成 models/evtol_hover.slx
%     buildtool test     % 需求验证（tests/ 下的单元测试）
%     buildtool coverage % 覆盖率测量 + HTML 报告
%     buildtool codegen  % 对 Controller 子系统生成嵌入式 C
%     buildtool figures  % 仿真结果出图到 results/figures
%     buildtool clean    % 删除生成的模型与 results/
%
%   各任务在需要时会自动重建模型（run_sim 等已内置），无显式依赖。

import matlab.buildtool.tasks.CodeIssuesTask
import matlab.buildtool.tasks.TestTask

plan = buildplan(localfunctions);

plan("check") = CodeIssuesTask;
plan("test")  = TestTask("tests");

plan.DefaultTasks = ["check" "test"];
end

% =======================================================================
function buildTask(~)
% 用 src/build_model.m 重建 Simulink 模型
build_model(params());
end

function coverageTask(~)
% 覆盖率测量（Simulink Coverage）
run_coverage(params());
end

function codegenTask(~)
% 控制器子系统代码生成（Embedded Coder）
run_codegen(params());
end

function figuresTask(~)
% 仿真并输出图片到 results/figures
plot_results(params());
end

function cleanTask(~)
% 删除生成物：models/*.slx 与 results/
P = params();
if bdIsLoaded(P.mdlName), close_system(P.mdlName, 0); end
mdlFile = fullfile(P.modelDir, [P.mdlName '.slx']);
if isfile(mdlFile), delete(mdlFile); end
if isfolder(P.outDir), rmdir(P.outDir, 's'); end
fprintf('[clean] 已删除 %s 与 %s\n', mdlFile, P.outDir);
end
