%% 练习：用模式匹配和守卫判断玩家能否进入副本。
%% 输入为 {player, Id, Level, Vip}，等级和 VIP 都必须是非负整数。
%% 数据合法时，等级达到 50 或 VIP 达到 3 即可进入。
%%
%% 在 01-basics 目录启动 erl，先编译，再逐条调用。
%% c(dungeon).
%% dungeon:can_enter({player, 1001, 50, 0}).    % {ok,1001}
%% dungeon:can_enter({player, 1002, 20, 3}).    % {ok,1002}
%% dungeon:can_enter({player, 1003, 20, 1}).    % {error,not_allowed}
%% dungeon:can_enter({player, 1004, -1, 5}).    % {error,invalid_player}
%% dungeon:can_enter({player, 1005, "60", 0}).  % {error,invalid_player}
%% dungeon:can_enter(abc).                      % {error,invalid_player}

-module(dungeon).
-export([can_enter/1]).

%% 先验证两个数值，避免其中一个达标时跳过另一个的检查。
can_enter({player, Id, Level, Vip})
        when is_integer(Level), Level >= 0, is_integer(Vip), Vip >= 0 ->
    check_access(Id, Level, Vip);
can_enter(_) ->
    {error, invalid_player}.

check_access(Id, Level, Vip) when Level >= 50 orelse Vip >= 3 ->
    {ok, Id};
check_access(_, _, _) ->
    {error, not_allowed}.
