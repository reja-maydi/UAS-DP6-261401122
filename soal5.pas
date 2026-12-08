program L5c;
type
  Siswa = record
    nama: string[30];
    nilai: real;
  end;
  TData = array[1..100] of Siswa;
var
  data: TData;
  n, pilih, idx: integer;

procedure TambahData(var d: TData; var n: integer);
begin
  if n >= 100 then
    writeln('Data penuh!')
  else
  begin
    n := n + 1;
    write('Nama  : '); readln(d[n].nama);
    write('Nilai : '); readln(d[n].nilai);
  end;
end;

procedure Tampilkan(const d: TData; n: integer);
var i: integer;
begin
  if n = 0 then
    writeln('Belum ada data.')
  else
    for i := 1 to n do
      writeln(i, '. ', d[i].nama, ' - ', d[i].nilai:0:1);
end;

function IndeksTertinggi(const d: TData; n: integer): integer;
var i, idx: integer;
begin
  idx := 1;
  for i := 2 to n do
    if d[i].nilai > d[idx].nilai then idx := i;
  IndeksTertinggi := idx;
end;

begin
  n := 0;
  repeat
    writeln;
    writeln('=== MENU ===');
    writeln('1. Cek Saldo');
    writeln('2. Top Up Saldo');
    writeln('3. Beli tiket');
    writeln('4. Keluar');
    write('Pilih: '); readln(pilih);
    case pilih of
      1: CekSaldo(data, n);
      2: TopUpSaldo(data, n);
      3: if n = 0 then
           writeln('Belum ada data.')
         else
         begin
           idx := IndeksTertinggi(data, n);
           writeln('Tertinggi: ', data[idx].nama,
                   ' (', data[idx].nilai:0:1, ')');
         end;
      4: writeln('Terima kasih!');
    else
      writeln('Pilihan tidak valid!');
    end;
  until pilih = 4;
end.
