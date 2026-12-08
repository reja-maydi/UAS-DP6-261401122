program L4a;
type
TTiket = record
    NamaPenumpang: string[30];
    JumlahTiket: string[30];
    harga: real;
  end;
var b: TTiket;
begin
  write('NamaPenumpang     : '); readln(b.NamaPenumpang);
  write('JumlahTiket : '); readln(b.JumlahTiket);
  write('Harga     : '); readln(b.harga);
  writeln;
  writeln('NamaPenumpang     : ', b.NamaPenumpang);
  writeln('JumlahTiket : ', b.JumlahTiket);
  writeln('Harga     : ', b.harga:0:0);
end.

