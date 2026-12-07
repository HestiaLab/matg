%SHUTDOWN  工程关闭脚本：由 MATLAB Project 在关闭 matg.prj 时自动运行。
%
%   关闭所有 Simulink 模型、复位文件生成目录、清理本工程展开到
%   base workspace 的参数变量，让下一次打开工程从干净状态开始。

bdclose('all');

try
    Simulink.fileGenControl('reset');
catch
end

try
    f = fieldnames(params());
    evalin('base', ['clear ' strjoin(f', ' ')]);
catch
end
