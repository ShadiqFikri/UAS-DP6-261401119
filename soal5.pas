program soal5;
uses crt;

type
  TLog = record
    Jenis: string[12];
    Nominal: longint;
  end;

var
  riwayat: array[1..50] of TLog;
  pin, coba, pilih, jmlLog, i: integer;
  saldo, tarikHarian, nom: longint;
  ok: boolean;

begin
  clrscr;
  coba := 0; ok := false;
  repeat
    coba := coba + 1;
    write('PIN ATM (', coba, '/3): '); readln(pin);
    if pin = 1234 then ok := true else writeln('PIN salah!');
  until ok or (coba = 3);

  if not ok then begin writeln('Kartu diblokir!'); readln; exit; end;

  saldo := 1000000;
  tarikHarian := 0;
  jmlLog := 0;

  repeat
    writeln;
    writeln('=== ATM DIGITAL ===');
    writeln('1. Cek Saldo & Limit Harian');
    writeln('2. Setor Tunai');
    writeln('3. Tarik Tunai');
    writeln('4. Transfer (+Admin Rp2.500)');
    writeln('5. Riwayat Transaksi');
    writeln('6. Keluar');
    write('Pilihan: '); readln(pilih);

    case pilih of
      1: begin
           writeln('Saldo Aktif       : Rp', saldo);
           writeln('Sisa Limit Tarik  : Rp', 2500000 - tarikHarian);
         end;
      2: begin
           write('Setor (kelipatan 50rb): Rp'); readln(nom);
           if (nom > 0) and (nom mod 50000 = 0) then
           begin
             saldo := saldo + nom;
             jmlLog := jmlLog + 1;
             riwayat[jmlLog].Jenis := 'Setor'; riwayat[jmlLog].Nominal := nom;
             writeln('Setor berhasil.');
           end else writeln('Nominal tidak valid!');
         end;
      3: begin
           write('Tarik (kelipatan 50rb): Rp'); readln(nom);
           if (nom <= 0) or (nom mod 50000 <> 0) then writeln('Wajib kelipatan Rp50.000!')
           else if (tarikHarian + nom) > 2500000 then writeln('Melebihi batas tarik harian Rp2.500.000!')
           else if (saldo - nom) < 50000 then writeln('Saldo tidak cukup (sisa min Rp50.000)!')
           else begin
             saldo := saldo - nom;
             tarikHarian := tarikHarian + nom;
             jmlLog := jmlLog + 1;
             riwayat[jmlLog].Jenis := 'Tarik'; riwayat[jmlLog].Nominal := nom;
             writeln('Tarik tunai berhasil.');
           end;
         end;
      4: begin
           write('Nominal Transfer: Rp'); readln(nom);
           if (nom > 0) and (saldo - (nom + 2500) >= 50000) then
           begin
             saldo := saldo - (nom + 2500);
             jmlLog := jmlLog + 1;
             riwayat[jmlLog].Jenis := 'Transfer'; riwayat[jmlLog].Nominal := nom;
             writeln('Transfer berhasil (Admin Rp2.500 dipotong).');
           end else writeln('Saldo tidak mencukupi!');
         end;
      5: begin
           writeln('--- RIWAYAT TRANSAKSI ---');
           if jmlLog = 0 then writeln('Belum ada transaksi.')
           else for i := 1 to jmlLog do writeln(i, '. ', riwayat[i].Jenis:10, ' : Rp', riwayat[i].Nominal);
         end;
      6: writeln('Selesai. Saldo Akhir: Rp', saldo);
    else writeln('Menu salah!');
    end;
  until pilih = 6;
  readln;
end.