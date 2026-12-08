program L3c;
type
  TArr = array[1..100] of real;
var
  data: TArr;
  i, n: integer;
  total, rata, maks: real;

procedure HitungStatistik(const a: TArr; n: integer;
                          var total, rata, maks: real);
var i: integer;
begin
  total := 0;
  maks := a[1];
  for i := 1 to n do
  begin
    total := total + a[i];
    if a[i] > maks then maks := a[i];
  end;
  rata := total / n;
end;

begin
  write('N: '); readln(n);
  for i := 1 to n do
  begin
    write('Data ke-', i, ': '); readln(data[i]);
  end;
  HitungStatistik(data, n, total, rata, maks);
  writeln('Total : ', total:0:2);
  writeln('Rata2 : ', rata:0:2);
  writeln('Maks  : ', maks:0:2);
end.
