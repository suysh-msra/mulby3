`timescale 1ns/1ps

module mulby3_tb;

    // Parameter to match the DUT
    localparam SIZE = 4;

    // Testbench signals
    reg  [SIZE-1:0] in;
    wire [SIZE:0]   pro;

    // Device Under Test (DUT)
    mulby3 #(.SIZE(SIZE)) dut (
        .pro(pro),
        .in (in)
    );

    integer i;
    reg [SIZE:0] expected;

    initial begin
        $display("Starting mulby3 testbench");
        $display("TIME   in   pro  expected");

        // Sweep all possible input values
        for (i = 0; i < (1 << SIZE); i = i + 1) begin
            in = i[SIZE-1:0];
            expected = i*3; // + (i << 1);  // 3 * i
            #1; // wait for combinational logic to settle

            $display("%4t  %0d   %0d    %0d", $time, in, pro, expected);

            if (pro !== expected) begin
                $display("ERROR at time %0t: in=%0d, pro=%0d, expected=%0d",
                         $time, in, pro, expected);
                $finish;
            end
        end

        $display("All tests passed.");
        $finish;
    end

endmodule
