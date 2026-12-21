`timescale 1ns / 1ps

module tb_digital_controller;

    // Inputs
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    // Output
    wire out;

    // Instantiate the Unit Under Test (UUT)
    digital_controller uut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out(out)
    );

    initial begin
        // Create waveform dump file for GTKWave
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_digital_controller);

        // Initialize Inputs
        reset = 1; enable = 0; input_a = 0; input_b = 0;
        #10;

        // Release reset, enable = 0 (out should remain 0)
        reset = 0; enable = 0; input_a = 1; input_b = 1;
        #10;

        // Enable = 1, test different input combinations
        enable = 1; input_a = 0; input_b = 0; #10;
        enable = 1; input_a = 0; input_b = 1; #10;
        enable = 1; input_a = 1; input_b = 0; #10;
        enable = 1; input_a = 1; input_b = 1; #10; // out should become 1 here

        // Assert active-high reset (out should drop back to 0)
        reset = 1;
        #10;

        $finish;
    end

endmodule