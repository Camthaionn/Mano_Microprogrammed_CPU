module sequencer(
    input clk,
    input reset,
    input [1:0] br,      // Branch (Dallanma) kontrol bitleri
    input [1:0] cd,      // Condition (Koþul) kontrol bitleri
    input [6:0] ad,      // ROM'dan gelen adres alaný (7 bit)
    input [6:0] mapping, // Komut kodundan (opcode) gelen eþleme adresi
    input s, z,          // Durum bayraklarý (Sign, Zero)
    output reg [6:0] car // Control Address Register (ROM adresi)
);

    reg [6:0] sbr; // Subroutine Register (Alt program dönüþ adresi)
    reg condition_met;

    // Koþul Seçici (MUX) Mantýðý: Hangi duruma göre dallanacaðýmýzý seçiyoruz
    always @(*) begin
        case(cd)
            2'b00: condition_met = 1'b1; // Koþulsuz (JMP)
            2'b01: condition_met = s;    // Negatifse (S=1)
            2'b10: condition_met = z;    // Sýfýrsa (Z=1)
            default: condition_met = 1'b0;
        endcase
    end

    // CAR ve SBR Güncelleme Mantýðý (Sýralayýcý Beyni)
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            car <= 7'b0000000;
            sbr <= 7'b0000000;
        end else begin
            case(br)
                2'b00: begin // JUMP
                    if (condition_met) car <= ad;
                    else car <= car + 1;
                end
                2'b01: begin // CALL
                    if (condition_met) begin
                        sbr <= car + 1;
                        car <= ad;
                    end else car <= car + 1;
                end
                2'b10: begin // RETURN
                    if (condition_met) car <= sbr;
                    else car <= car + 1;
                end
                2'b11: begin // MAP
                    if (condition_met) car <= mapping;
                    else car <= car + 1;
                end
            endcase
        end
    end
endmodule