classdef RequirementsVerificationTest < matlab.unittest.TestCase
    %REQUIREMENTSVERIFICATIONTEST  需求验证脚本的 unittest 包装。
    %
    %   使 buildtool / runtests / CI 能直接运行需求验证。
    %   每条需求的判据与实测证据由 tests/run_requirements_tests.m 给出，
    %   本类只把整体结果映射为标准测试断言。

    methods (Test)
        function testAllRequirements(testCase)
            R = run_requirements_tests(params());
            testCase.verifyNotEmpty(R, '需求验证没有返回任何结果');
            for k = 1:numel(R)
                testCase.verifyTrue(R(k).pass, sprintf( ...
                    '%s: %s | 证据: %s', R(k).id, R(k).desc, R(k).evidence));
            end
        end
    end
end
