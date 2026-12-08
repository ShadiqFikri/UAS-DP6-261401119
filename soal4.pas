program soal4;
uses crt;

var
  jns, mem: char;
  durasi: integer;

procedure InputParkir(var jenis, member: char; var jam: integer);
begin
  repeat
    write('Kendaraan (M=Motor, B=Mobil): '); readln(jenis); jenis := upcase(jenis);
  until (jenis = 'M') or (jenis = 'B');

  repeat write('Durasi parkir (jam >= 1): '); readln(jam); until jam >= 1;

  repeat
    write('Kartu Member? (Y/N): '); readln(member); member := upcase(member);
  until (member = 'Y') or (member = 'N');
end;

function HitungTarifDasar(jenis: char; jam: integer): real;
begin
  if jenis = 'M' then
    HitungTarifDasar := 2000 + ((jam - 1) * 1500)
  else
    HitungTarifDasar := 5000 + ((jam - 1) * 3000);
end;

function HitungDendaInap(jam: integer): real;
begin
  if jam > 24 then
    HitungDendaInap := (jam div 24) * 50000
  else
    HitungDendaInap := 0;
end;

// Baris 43-51: Function total bayar memanggil HitungTarifDasar & HitungDendaInap
function HitungTotalAkhir(jenis, member: char; jam: integer): real;
var
  kotor: real;
begin
  kotor := HitungTarifDasar(jenis, jam) + HitungDendaInap(jam);
  if member = 'Y' then HitungTotalAkhir := kotor * 0.85
  else HitungTotalAkhir := kotor;
end;

procedure CetakStruk(jenis, member: char; jam: integer);
begin
  writeln;
  writeln('=== STRUK PARKIR ===');
  writeln('Tarif Dasar : Rp', HitungTarifDasar(jenis, jam):0:0);
  writeln('Denda Inap  : Rp', HitungDendaInap(jam):0:0);
  writeln('Total Bayar : Rp', HitungTotalAkhir(jenis, member, jam):0:0);
end;

begin
  clrscr;
  InputParkir(jns, mem, durasi);
  CetakStruk(jns, mem, durasi);
  readln;
end.