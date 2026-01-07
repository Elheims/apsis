module counter (
    reset,
    clock,
    enable,
    direction,
    count_val,
    is_full,
    is_empty
);

input reset;
input clock;
input enable;
input direction;


output reg [3:0] count_val;
output reg is_full;
output reg is_empty;

parameter [3:0] MAX_COUNT = 4'b1111; // 15

/* ===============================
   SEQUENTIAL LOGIC (COUNTER)
   =============================== */
always @(posedge clock or posedge reset)
begin
    if (reset) begin
        count_val <= 4'b0000;
    end
    else if (enable) begin
        if (direction == 1'b1) begin
            // COUNT UP (OPEN_IN)
            if (count_val < MAX_COUNT)
                count_val <= count_val + 1'b1;
        end
        else begin
            // COUNT DOWN (OPEN_OUT)
            if (count_val > 4'b0000)
                count_val <= count_val - 1'b1;
        end
    end
end

/* ===============================
   OUTPUT FLAG LOGIC
   =============================== */
always @(count_val)
begin
    if (count_val == 4'b0000)
        is_empty = 1'b1;
    else
        is_empty = 1'b0;

    if (count_val == MAX_COUNT)
        is_full = 1'b1;
    else
        is_full = 1'b0;
end

endmodule
