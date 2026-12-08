 program soal1;
 uses crt;

 var 
     N : integer;
     t : integer;
     i : integer;

 begin 
     clrscr;
     repeat 
         write ('Masukkan tinggi segitiga: ');
         readln (t);
     until (N >= 1) and (N <= 20);

     for i := 20 downto 1 do 
     begin 
         writeln (i);

         hasil := N - i + 1;
     end;
end.



//  program soal1;
// uses crt;

// var
//   N, kiri, i, sp, j, lebarAngka: integer;
//   total, asli : longint;

// begin
//   clrscr;
//   // Baris 14-19: Validasi N harus ganjil antara 3..9
//   repeat
//     write('Masukkan N: ');
//     readln(N);
//   until (N>= 1) and (N <= 20);

//   // Baris 25-44: Loop mencetak bagian atas hingga tengah berlian, lalu bagian bawah
//   for i := 20 downto 1 do
//   begin
//     if i <= kiri then
//     begin
//       for sp := 1 to (kiri - i) do write('  ');
//       lebarAngka := (2 * i) - 1;
//     end
//     else
//     begin
//       for sp := 1 to (i - kiri) do
//        write('  ');
    
//     end;

//     for j := 20 downto 1  do
//     begin
//       write(j, ' ');
//       total := N - i + 1;
//     end;
//     writeln;
//   end;

//   // Baris 47-58: Cek apakah 'total' adalah bilangan palindrom dengan loop while
 
// end. 