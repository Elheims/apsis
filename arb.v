module arbiter (
    input req_enter,
    input req_exit,
    output valid_enter,
    output valid_exit
);
    // Exit valid HANYA jika Enter tidak ditekan.
    assign valid_enter = req_enter;
    assign valid_exit  = req_exit & (~req_enter);

endmodule

