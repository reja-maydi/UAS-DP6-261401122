program L1c;
var N, i, j: integer;
begin
  repeat
    write('Segitiga: '); readln(N);
  until (N >= 1) and (N <= 5);
  for i := 1 to N-i+1 do
  begin
    for j := 1 to i do write(j);
    writeln;
  end;
end.
