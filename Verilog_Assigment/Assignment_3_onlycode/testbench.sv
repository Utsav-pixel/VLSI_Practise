
module testbench;

    reg clk;
    reg reset;
    reg in;

    wire out;

    // Instantiate DUT
    top_module dut (
        .clk(clk),
        .reset(reset),
        .in(in),
        .out(out)
    );

    // Clock generation: 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Input stimulus
    initial begin

        // Initial conditions
        reset = 1;
        in = 0;

        #10;
        reset = 0;

        // Apply different input combinations
        #10 in = 1;
        #10 in = 1;
        #10 in = 0;
        #10 in = 0;
        #10 in = 1;
        #10 in = 0;
        #10 in = 1;
        #10 in = 0;
        #10 in = 0;
        #10 in = 1;

        #30;
        $finish;

    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t | reset=%b | in=%b | state=%d | next_state=%d | out=%b",
                  $time, reset, in, dut.state, dut.next_state, out);
    end

    // Generate waveform
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, testbench);
    end

endmodule
