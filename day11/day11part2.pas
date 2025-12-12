program day11part2;
uses SysUtils, Classes;

var
  names: TStringList;
  adj, radj: array of array of LongInt;

function getId(const s: string): LongInt;
var i: LongInt;
begin
  i := names.IndexOf(s);
  if i < 0 then
  begin
    i := names.Count;
    names.Add(s);
    SetLength(adj, i+1);
    SetLength(radj, i+1);
  end;
  getId := i;
end;

var
  dpS, dpT, dpTmp: array of Int64;
  seenS, seenT, seenTmp: array of Boolean;
  sId, tId, dId, fId: LongInt;

function dfsToT(v: LongInt): Int64;
var i, u: LongInt; res: Int64;
begin
  if v = tId then begin dfsToT := 1; exit; end;
  if seenT[v] then begin dfsToT := dpT[v]; exit; end;
  seenT[v] := True;
  res := 0;
  for i := 0 to High(adj[v]) do
  begin
    u := adj[v][i];
    res := res + dfsToT(u);
  end;
  dpT[v] := res;
  dfsToT := res;
end;

function dfsFromS(v: LongInt): Int64;
var i, u: LongInt; res: Int64;
begin
  if v = sId then begin dfsFromS := 1; exit; end;
  if seenS[v] then begin dfsFromS := dpS[v]; exit; end;
  seenS[v] := True;
  res := 0;
  for i := 0 to High(radj[v]) do
  begin
    u := radj[v][i];
    res := res + dfsFromS(u);
  end;
  dpS[v] := res;
  dfsFromS := res;
end;

function dfsBetween(v, target: LongInt): Int64;
var i, u: LongInt; res: Int64;
begin
  if v = target then begin dfsBetween := 1; exit; end;
  if seenTmp[v] then begin dfsBetween := dpTmp[v]; exit; end;
  seenTmp[v] := True;
  res := 0;
  for i := 0 to High(adj[v]) do
  begin
    u := adj[v][i];
    res := res + dfsBetween(u, target);
  end;
  dpTmp[v] := res;
  dfsBetween := res;
end;

var
  line, lhs, rhs, tok: string;
  p, i, j, len, u, v: LongInt;
  pSD, pSF, pDT, pFT, pDF, pFD: Int64;
begin
  Assign(Input,'input.txt'); Reset(Input);
  names := TStringList.Create;
  names.Sorted := False;

  while not EOF(Input) do
  begin
    ReadLn(line);
    line := Trim(line);
    if line = '' then Continue;
    p := Pos(':', line);
    if p = 0 then Continue;
    lhs := Trim(Copy(line,1,p-1));
    rhs := Trim(Copy(line,p+1,Length(line)-p));
    if lhs = '' then Continue;
    u := getId(lhs);
    len := Length(rhs);
    i := 1;
    while i <= len do
    begin
      while (i <= len) and (rhs[i] in [' ',#9]) do Inc(i);
      if i > len then Break;
      j := i;
      while (j <= len) and not (rhs[j] in [' ',#9]) do Inc(j);
      tok := Copy(rhs,i,j-i);
      if tok <> '' then
      begin
        v := getId(tok);
        SetLength(adj[u], Length(adj[u])+1);
        adj[u][High(adj[u])] := v;
        SetLength(radj[v], Length(radj[v])+1);
        radj[v][High(radj[v])] := u;
      end;
      i := j;
    end;
  end;
  Close(Input);

  sId := getId('svr');
  tId := getId('out');
  dId := getId('dac');
  fId := getId('fft');

  SetLength(dpS, names.Count);
  SetLength(dpT, names.Count);
  SetLength(seenS, names.Count);
  SetLength(seenT, names.Count);

  pSD := dfsFromS(dId);
  pSF := dfsFromS(fId);
  pDT := dfsToT(dId);
  pFT := dfsToT(fId);

  // D -> F
  SetLength(dpTmp, names.Count);
  SetLength(seenTmp, names.Count);
  FillChar(dpTmp[0], Length(dpTmp)*SizeOf(Int64), 0);
  FillChar(seenTmp[0], Length(seenTmp)*SizeOf(Boolean), 0);
  pDF := dfsBetween(dId, fId);

  // F -> D
  FillChar(dpTmp[0], Length(dpTmp)*SizeOf(Int64), 0);
  FillChar(seenTmp[0], Length(seenTmp)*SizeOf(Boolean), 0);
  pFD := dfsBetween(fId, dId);

  WriteLn(pSD * pDF * pFT + pSF * pFD * pDT);

  names.Free;
end.