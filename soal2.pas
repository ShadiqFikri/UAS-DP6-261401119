program soal2;
uses crt;

var 
    nilai : array [1..30] of integer;
    rata : real;
    i, N, total : integer;
begin 
    clrscr;
    write ('Jumlah penumpang: ');
    readln (N);

    for i := 1 to n do 
    begin 
        write ('Masukkan penumpang ke-', i, ' :');
        readln (nilai[i]);
    end;

    for i := 1 to N do 
    begin 
        total := total + nilai[i];
    end;

    rata := total / N;
    writeln ('Total penumpang adalah: ', total);
    writeln ('Rata rata penumpang adalah: ', rata:0:1);
end.
