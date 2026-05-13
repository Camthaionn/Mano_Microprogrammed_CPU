module register16(
    input wire clk,
    input wire load,            // ROM'dan gelecek "Yaz" emri
    input wire clear,           // ROM'dan gelecek "Temizle" emri
    input wire increment,       // ROM'dan gelecek "1 Artır" emri
    input wire [15:0] data_in,  // İçeri girecek veri
    output reg [15:0] data_out  // Dışarı çıkacak veri
);

    always @(posedge clk) begin
        if (clear)
            data_out <= 16'b0;
        else if (load)
            data_out <= data_in;
        else if (increment)
            data_out <= data_out + 1;
    end
endmodule