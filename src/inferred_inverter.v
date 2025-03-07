module inferred_inv(
    input               in,
    output              out
);

    sky130_fd_sc_hd__inv_1 inv(.A(in), .Y(out));

endmodule
