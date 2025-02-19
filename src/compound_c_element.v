module compound_c_element(
    input       a,
    input       b,
    output      out
);

    assign out = (a & b) | (a & out) | (b & out);
    // always @(*) begin
    //     out = (a & b) | (a & out) | (b & out);
    // end
endmodule
