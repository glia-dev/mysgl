-module(mysgl_ffi).

-export([open/1, query/3]).

open(Opts) ->
  mysql:start_link(Opts).

query(Query, Params, Conn) ->
  mysql:query(Conn, Query, Params).
