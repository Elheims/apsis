module seven_seg (
    input  wire [3:0] binary_in,
    output reg  [6:0] seg_out
);

parameter [3:0]
    ZERO  = 4'b0000,
    ONE   = 4'b0001,
    TWO   = 4'b0010,
    THREE = 4'b0011,
    FOUR  = 4'b0100,
    FIVE  = 4'b0101,
    SIX   = 4'b0110,
    SEVEN = 4'b0111,
    EIGHT = 4'b1000,
    NINE  = 4'b1001;

always @(binary_in)
begin
    case (binary_in)
        ZERO:  seg_out = 7'b1111110;
        ONE:   seg_out = 7'b0110000;
        TWO:   seg_out = 7'b1101101;
        THREE: seg_out = 7'b1111001;
        FOUR:  seg_out = 7'b0110011;
        FIVE:  seg_out = 7'b1011011;
        SIX:   seg_out = 7'b1011111;
        SEVEN: seg_out = 7'b1110000;
        EIGHT: seg_out = 7'b1111111;
        NINE:  seg_out = 7'b1111011;
        default: seg_out = 7'b0000000;
    endcase
end

endmodule