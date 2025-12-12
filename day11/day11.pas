program day11;
uses SysUtils, Classes;

var
  names: TStringList;
  adj: array of array of LongInt;

function getId(const s: string): LongInt;
var i: LongInt;
begin
  i := names.IndexOf(s);
  if i < 0 then
  begin
    i := names.Count;
    names.Add(s);
    SetLength(adj, i+1);
  end;
  getId := i;
end;

var
  dp: array of Int64;
  seen: array of Boolean;
  outId: LongInt;

function dfs(v: LongInt): Int64;
var
  i: LongInt;
  toId: LongInt;
  res: Int64;
begin
  if v = outId then begin dfs := 1; exit; end;
  if seen[v] then begin dfs := dp[v]; exit; end;
  seen[v] := True;
  res := 0;
  for i := 0 to High(adj[v]) do
  begin
    toId := adj[v][i];
    res += dfs(toId);
  end;
  dp[v] := res;
  dfs := res;
end;

var
  line, lhs, rhs, tok: string;
  p, i, j, len, u, v: LongInt;
begin
  Assign(Input, 'input.txt'); Reset(Input);
  names := TStringList.Create;
  names.Sorted := False;

  while not EOF(Input) do
  begin
    ReadLn(line);
    line := Trim(line);
    if line = '' then Continue;
    p := Pos(':', line);
    if p = 0 then Continue;
    lhs := Trim(Copy(line, 1, p-1));
    rhs := Trim(Copy(line, p+1, Length(line)-p));
    if lhs = '' then Continue;
    u := getId(lhs);
    len := Length(rhs);
    i := 1;
    while i <= len do
    begin
      while (i <= len) and (rhs[i] in [' ', #9]) do Inc(i);
      if i > len then Break;
      j := i;
      while (j <= len) and not (rhs[j] in [' ', #9]) do Inc(j);
      tok := Copy(rhs, i, j-i);
      if tok <> '' then
      begin
        v := getId(tok);
        SetLength(adj[u], Length(adj[u])+1);
        adj[u][High(adj[u])] := v;
      end;
      i := j;
    end;
  end;
  Close(Input);

  u := getId('you');
  outId := getId('out');

  SetLength(dp, names.Count);
  SetLength(seen, names.Count);

  WriteLn(dfs(u));

  names.Free;
end.