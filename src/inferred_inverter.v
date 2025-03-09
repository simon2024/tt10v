(* blackbox *)
module inv3 (
    input A,
    output Y
);
endmodule

(* blackbox *)
module sky130_inv (
    input A,
    output Y
);
endmodule


module inferred_inv(
    input               in,
    output              out
);

    sky130_fd_sc_hd__inv_1 inv(.A(in), .Y(out));

endmodule
