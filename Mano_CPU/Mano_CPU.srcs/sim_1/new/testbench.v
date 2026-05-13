`timescale 1ns / 1ps

module testbench();
    // Giriþler (reg olarak tanýmlanýr)
    reg clk;
    reg reset;
    reg [1:0] br;
    reg [1:0] cd;
    reg [6:0] ad;
    reg [6:0] mapping;
    reg s, z;

    // Çýkýþ (wire olarak tanýmlanýr)
    wire [6:0] car;

    // Sequencer modülünü çaðýrýyoruz (Instantation)
    sequencer uut (
        .clk(clk), .reset(reset), .br(br), .cd(cd), 
        .ad(ad), .mapping(mapping), .s(s), .z(z), .car(car)
    );

    // Saat (Clock) Sinyali Üretimi: Her 5ns'de bir sinyal deðiþir (100MHz)
    always #5 clk = ~clk;

    initial begin
        // Baþlangýç deðerleri
        clk = 0; reset = 1; br = 0; cd = 0; ad = 0; mapping = 0; s = 0; z = 0;

        // 20ns sonra reset'i kaldýr
        #20 reset = 0;

        // TEST 1: Koþulsuz Dallanma (JUMP to Address 10)
        #10 br = 2'b00; cd = 2'b00; ad = 7'd10;
        
        // TEST 2: Alt Program Çaðýrma (CALL to Address 50)
        #10 br = 2'b01; cd = 2'b00; ad = 7'd50;
        
        // TEST 3: Alt Programdan Dönüþ (RETURN)
        #10 br = 2'b10; cd = 2'b00;
        
        // TEST 4: Þartlý Dallanma (S=1 ise 20'ye git, S=0 ise devam et)
        #10 s = 1; br = 2'b00; cd = 2'b01; ad = 7'd20;

        #50 $finish; // Simülasyonu bitir
    end
endmodule