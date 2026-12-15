-module(hello).
-export([greet/0, greet/1]).

greet() ->
    greet("Erlang").

greet("admin") ->
    {ok, "Hello, admin!"};
greet(admin) ->
    greet("admin");
greet([]) ->
    {error, empty_name};
greet(Name) when is_list(Name) ->
    {ok, "Hello, " ++ Name ++ "!"};
greet(_) ->
    {error, invalid_name}.
