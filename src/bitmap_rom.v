`default_nettype none
// Area-reduced 32x32 bitmap, enlarged 4x in each dimension.
// Pixel coordinates and module interface remain 128x128 compatible.
// Bit 0 is the leftmost pixel, matching the original ROM indexing.
module bitmap_rom (
    input wire [6:0] x,
    input wire [6:0] y,
    output wire pixel
);
    reg [31:0] row_bits;
    always @* begin
        case (y[6:2])
            5'd0: row_bits = 32'hffffffff;
            5'd1: row_bits = 32'hffffffff;
            5'd2: row_bits = 32'hffffffff;
            5'd3: row_bits = 32'hffffffff;
            5'd4: row_bits = 32'hffffffff;
            5'd5: row_bits = 32'hffffffff;
            5'd6: row_bits = 32'hffffffff;
            5'd7: row_bits = 32'hffffffff;
            5'd8: row_bits = 32'hfffff7ff;
            5'd9: row_bits = 32'hffffffff;
            5'd10: row_bits = 32'hfeffffff;
            5'd11: row_bits = 32'hffff7fff;
            5'd12: row_bits = 32'hffbd7fff;
            5'd13: row_bits = 32'hffda9bff;
            5'd14: row_bits = 32'hfff3cfff;
            5'd15: row_bits = 32'hfff67fbf;
            5'd16: row_bits = 32'hfff667ff;
            5'd17: row_bits = 32'hfff7ddff;
            5'd18: row_bits = 32'hfff18fff;
            5'd19: row_bits = 32'hffec5fff;
            5'd20: row_bits = 32'hffffffff;
            5'd21: row_bits = 32'hffffffff;
            5'd22: row_bits = 32'hffffffff;
            5'd23: row_bits = 32'hfffbffff;
            5'd24: row_bits = 32'hffffffff;
            5'd25: row_bits = 32'hffffffff;
            5'd26: row_bits = 32'hffffffff;
            5'd27: row_bits = 32'hffffffff;
            5'd28: row_bits = 32'hffffffff;
            5'd29: row_bits = 32'hffffffff;
            5'd30: row_bits = 32'hffffffff;
            5'd31: row_bits = 32'hffffffff;
            default: row_bits = 32'hffffffff;
        endcase
    end
    assign pixel = row_bits[x[6:2]];
endmodule
