module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire out
);

    // Active-high reset overrides enable; output is active only when enabled and both inputs are 1
    assign out = (~reset) & enable & input_a & input_b;

endmodule