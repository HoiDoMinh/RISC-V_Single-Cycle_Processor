`timescale 1ns/1ps

module top_tb;

    reg clk, reset;

    // Instantiate top module (DUT)
    module_top uut (
        .clk(clk),
        .reset(reset)
    );

    // Clock generation: 10ns period
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        reset = 1;

        // Reset for a few cycles
        #20;
        reset = 0;

        // Run CPU for some cycles
        #200;

        $stop;  // stop simulation
    end

    // Optionally, monitor internal signals
    initial begin
        $monitor("Time=%0t | PC=%h | Instr=%h | Imm=%h | ALURes=%h | WriteBack=%h",
                 $time,
                 uut.PC_top,
                 uut.instruction_top,
                 uut.ImmExt_top,
                 uut.address_top,
                 uut.WriteBack_top);
    end

endmodule

