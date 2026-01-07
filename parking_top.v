
module parking_top (
    input clk,
    input rst,
    input btn_enter,      // Tombol Request Masuk
    input btn_exit,       // Tombol Request Keluar

    output servo_pin_in,  // Pin Signal ke Servo Masuk
    output servo_pin_out, // Pin Signal ke Servo Keluar
    output [6:0] seg_out, // Pin ke 7-Segment Display
    output led_full       // Pin ke LED Indikator Penuh
);

    // --- Kabel Interkoneksi Internal ---
    wire w_valid_in, w_valid_out;
    wire w_gate_in, w_gate_out;
    wire w_cnt_en, w_cnt_dir;
    wire w_is_full, w_is_empty;
    wire [3:0] w_count_val;

    // Indikator LED merah menyala jika penuh
    assign led_full = w_is_full;

    // --- 1. Instansiasi Arbiter (Priority Logic) ---
    arbiter u_arbiter (
        .req_enter(btn_enter), 
        .req_exit(btn_exit),
        .valid_enter(w_valid_in), 
        .valid_exit(w_valid_out)
    );

    // --- 2. Instansiasi FSM Controller (Main Logic) ---
    fsm_ctrl u_fsm (
        .clk(clk), .rst(rst),
        .valid_enter(w_valid_in), 
        .valid_exit(w_valid_out),
        .is_full(w_is_full), 
        .is_empty(w_is_empty),
        .gate_in(w_gate_in), 
        .gate_out(w_gate_out),
        .cnt_en(w_cnt_en), 
        .cnt_dir(w_cnt_dir)
    );

    // --- 3. Instansiasi Counter (Data Storage) ---
    counter_parking u_counter (
        .clk(clk), .rst(rst),
        .enable(w_cnt_en), 
        .direction(w_cnt_dir),
        .count_val(w_count_val),
        .is_full(w_is_full), 
        .is_empty(w_is_empty)
    );

    // --- 4. Instansiasi Servo Driver (PWM) ---
    // Servo Gerbang Masuk
    servo_gate u_servo_in (
        .clk(clk), .rst(rst), 
        .open_cmd(w_gate_in), 
        .servo_pin(servo_pin_in)
    );
    // Servo Gerbang Keluar
    servo_gate u_servo_out (
        .clk(clk), .rst(rst), 
        .open_cmd(w_gate_out), 
        .servo_pin(servo_pin_out)
    );

    // --- 5. Instansiasi Decoder (Display Interface) ---
    seven_seg_decoder u_decoder (
        .bin_in(w_count_val),
        .seg_out(seg_out)
    );

endmodule