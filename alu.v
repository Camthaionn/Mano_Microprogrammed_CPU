module alu(
    input wire [15:0] a,        // Akümülatörden (AC) gelen veri
    input wire [15:0] b,        // Data Register'dan (DR) gelen veri
    input wire [2:0] alu_sel,   // ROM'dan (F bitlerinden) gelecek 3 bitlik işlem kodu
    output reg [15:0] result,   // Çıkan sonuç
    output reg z_flag           // Sonuç sıfırsa 1 olan bayrak (Kaan'ın Sequencer'ı bunu kullanacak)
);

    always @(*) begin
        case(alu_sel)
            3'b000: result = a;          // NOP: İşlem yok, A'yı geçir
            3'b001: result = a + b;      // ADD: Toplama
            3'b010: result = a & b;      // AND: Mantıksal VE
            3'b011: result = a ^ b;      // XOR: Mantıksal Özel VEYA
            3'b100: result = ~a;         // COM: A'nın tümleyeni (Tersini al)
            3'b101: result = a << 1;     // SHL: Sola kaydır
            3'b110: result = a >> 1;     // SHR: Sağa kaydır
            default: result = 16'b0;
        endcase
        
        // Sonuç 0 ise Z bayrağını 1 yap (Dallanma koşulu için)
        if (result == 16'b0) z_flag = 1'b1;
        else z_flag = 1'b0;
    end
endmodule