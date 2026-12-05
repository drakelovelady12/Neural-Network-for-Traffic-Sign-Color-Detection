// Sigmoid ROM for the 4-bit network: 16 entries, output = round(sigmoid(z) * 4)
// address a -> z = (a - 8) * 1
module sigmoid_rom_4bit (input wire [3:0] addr, output reg [3:0] sigmoid_out);
    always @(*) begin
        case (addr)
            4'd0: sigmoid_out = 4'd0;
            4'd1: sigmoid_out = 4'd0;
            4'd2: sigmoid_out = 4'd0;
            4'd3: sigmoid_out = 4'd0;
            4'd4: sigmoid_out = 4'd0;
            4'd5: sigmoid_out = 4'd0;
            4'd6: sigmoid_out = 4'd0;
            4'd7: sigmoid_out = 4'd1;
            4'd8: sigmoid_out = 4'd2;
            4'd9: sigmoid_out = 4'd3;
            4'd10: sigmoid_out = 4'd4;
            4'd11: sigmoid_out = 4'd4;
            4'd12: sigmoid_out = 4'd4;
            4'd13: sigmoid_out = 4'd4;
            4'd14: sigmoid_out = 4'd4;
            4'd15: sigmoid_out = 4'd4;
            default: sigmoid_out = 4'd0;
        endcase
    end
endmodule
