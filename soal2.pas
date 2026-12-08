program soal2;
var
  a: array[1..30] of integer;
  i, n, iMax, iMin: integer;
begin
  repeat
    write('N (1-30): '); readln(n);
  until (n >= 1) and (n <= 30);
  for i := 1 to n do
  begin
    write('Penumpang Bus-', i, ': '); readln(a[i]);
  end;

  iMax := 1; iMin := 1;
  for i := 2 to n do
  begin
    if a[i] > a[iMax] then iMax := i;
    if a[i] < a[iMin] then iMin := i;
  end;
  writeln('Maks: ', a[iMax], ' di indeks ', iMax);
  writeln('Min : ', a[iMin], ' di indeks ', iMin);
end.
