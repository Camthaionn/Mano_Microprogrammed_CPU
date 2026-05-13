module mano_top(
    input wire clk,
    input wire reset
);

    // --- MODÜLLER ARASI BAĞLANTI KABLOLARI (WIRE) ---
    wire [6:0] rom_address;         // Sequencer'dan ROM'a gidecek adres kablosu
    wire [19:0] control_word;       // ROM'dan çıkıp tüm sisteme dağılacak emir kablosu
    
    wire [15:0] ac_out;             // Akümülatörün (AC) çıkış kablosu
    wire [15:0] dr_out;             // Data Register'ın (DR) çıkış kablosu
    wire [15:0] alu_result;         // ALU'nun işlem sonucu kablosu
    wire alu_z_flag;                // ALU'dan çıkıp Sequencer'a gidecek Sıfır bayrağı kablosu

    // --- 1. ROM (KONTROL BELLEĞİ) BAĞLANTISI ---
    control_memory my_rom (
        .address_in(rom_address),    // Şimdilik boşta, Kaan'ın Sequencer'ı buraya bağlanacak
        .control_word(control_word)  // 20 bitlik komutu kabloya bas
    );

    // --- 2. ALU BAĞLANTISI ---
    alu my_alu (
        .a(ac_out),                              // AC'den gelen veriyi ALU'nun A girişine tak
        .b(dr_out),                              // DR'den gelen veriyi ALU'nun B girişine tak
        .alu_sel(control_word[19:17]),           // ROM'un F1 kısmını (ilk 3 bit) ALU'ya işlem seçici olarak bağla
        .result(alu_result),                     // Çıkan sonucu alu_result kablosuna ver
        .z_flag(alu_z_flag)                      // Z bayrağını kabloya bağla
    );

    // --- 3. AKÜMÜLATÖR (AC) BAĞLANTISI ---
    register16 ac_reg (
        .clk(clk),
        .load(control_word[11]),                 // F3'ün ilgili bitini Load ucuna bağla (Örnek)
        .clear(1'b0),                            // Şimdilik sıfırlama kapalı
        .increment(1'b0),                        // Şimdilik artırma kapalı
        .data_in(alu_result),                    // ALU'dan çıkan sonucu AC'nin girişine bağla
        .data_out(ac_out)                        // AC'nin içindeki veriyi ac_out kablosuna ver
    );

    // --- 4. DATA REGISTER (DR) BAĞLANTISI ---
    // (Buraya DR'yi AC ile aynı mantıkta bağlayabiliriz)

    // --- 5. SEQUENCER BAĞLANTISI (Kaan'ın Kodu Buraya Gelecek) ---
    // sequencer my_seq ( ... );

endmodule