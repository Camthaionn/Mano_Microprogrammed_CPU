module control_memory(
    input wire [6:0] address_in,    // Kaan'ın Sequencer'ından gelecek olan anlık adres
    output reg [19:0] control_word  // Tüm sisteme yayılacak 20 bitlik mikrokomut
);

    // 128 satırlık, her biri 20 bit olan ROM belleği
    reg [19:0] rom [0:127];

    initial begin
        // Bütün ROM'u sıfırla
        integer i;
        for(i=0; i<128; i=i+1) rom[i] = 20'b0;

        // --- FETCH RUTİNİ (Komut Getirme) ---
        // Format: {F1(3), F2(3), F3(3), CD(2), BR(2), AD(7)}
        
        // Adres 0: AR <- PC
        rom[0] = 20'b110_000_000_00_00_0000001; 

        // Adres 1: IR <- M[AR], PC <- PC + 1
        rom[1] = 20'b000_100_101_00_00_0000010;

        // Adres 2: Mapping (İşlem kodunu çöz ve ilgili adrese zıpla)
        rom[2] = 20'b000_000_000_00_11_0000000;
        
        // --- EXECUTE RUTİNLERİ (ÇALIŞTIRMA FAZI) ---
        
        // 1. ADD (TOPLAMA) KOMUTU RUTİNİ (Başlangıç Adresi: 4)
        // Adres 4: DR <- M[AR] (Bellekteki veriyi Data Register'a oku)
        // F2=100 (READ emri), Sonraki Adres=5
        rom[4] = 20'b000_100_000_00_00_0000101; 

        // Adres 5: AC <- AC + DR (ALU'ya Topla emri ver ve Fetch'e geri dön)
        // F1=001 (Daha önce ALU'da yazdığımız ADD kodu), Sonraki Adres=0 (Başa dön)
        rom[5] = 20'b001_000_000_00_00_0000000;


        // 2. AND (MANTIKSAL VE) KOMUTU RUTİNİ (Başlangıç Adresi: 8)
        // Adres 8: DR <- M[AR] (Bellekteki veriyi Data Register'a oku)
        rom[8] = 20'b000_100_000_00_00_0000101; // Sonraki Adres=9

        // Adres 9: AC <- AC & DR (ALU'ya AND emri ver ve Fetch'e geri dön)
        // F1=010 (Daha önce ALU'da yazdığımız AND kodu), Sonraki Adres=0
        rom[9] = 20'b010_000_000_00_00_0000000;
    end

    // Gelen adrese göre komutu dışarı bas
    always @(*) begin
        control_word = rom[address_in];
    end
endmodule