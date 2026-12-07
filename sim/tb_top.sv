

// `timescale 1ns/1ps

// module tb_top;
//     // TODO: declare CLK100MHZ, sw, btn (drive them), led and the 12 RGB outputs (observe)
//     localparam int clk_speed = 10; // 10Hz for faster testing

//     // dut
//     logic        CLK100MHZ = 0;
//     logic [3:0]  sw  = '0;
//     logic [3:0]  btn = '0;
//     logic [3:0]  led;
//     logic        led0_r, led0_g, led0_b, led1_r, led1_g, led1_b;
//     logic        led2_r, led2_g, led2_b, led3_r, led3_g, led3_b;

//     // TODO: instantiate top, with parameter overrides if you add them (short blink, 1 ms debounce)
//     top #(.CLOCK_CYCLE_PER_SEC(clk_speed), .DEBOUNCE_MS(1)) dut (.*);

//     // TODO: reuse the clock, watchdog, expect_eq, errors and PASS/FAIL pattern from the other testbenches
//     // clock 10 ns
//     always #5 CLK100MHZ = ~CLK100MHZ;

//     // waveform dump
//     initial begin
//         $dumpfile("sim/tb_top.vcd");
//         $dumpvars(0, tb_top);
//     end

//     // watchdog
//     initial begin
//         #(50ms);
//         $display("FAIL: Timeout");
//         $finish;
//     end

//     // testing helpers
//     int errors = 0;

//     task automatic expect_eq(input string err_msg, input logic[31:0] actual, input logic[31:0] expected);
//         if (expected !== actual) begin
//             errors++;
//             $display("FAIL: %0t %s -- expected %0d, actual %0d", $time, err_msg, expected, actual);
//         end
//     endtask

//     task automatic cycles(input int n);
//         repeat (n) @(negedge CLK100MHZ);
//     endtask

//     task automatic verify_real_press_for_btn(
//         input logic [3:0] btn_mask,
//         input logic [3:0] sw_mask,
//         input logic override_all_to_zero
//     );
//         btn = btn_mask;
//         sw  = sw_mask;
//         expect_eq("Debounced off", led[1], 0 * !override_all_to_zero);
//         expect_eq("Synced off", led[2], 0 * !override_all_to_zero);
//         cycles(2);
//         expect_eq("Debounced off", led[1], 0 * !override_all_to_zero);
//         expect_eq("Synced on", led[2], 1 * !override_all_to_zero);
//         cycles(99_998);
//         expect_eq("Debounced off", led[1], 0 * !override_all_to_zero);
//         expect_eq("Synced on", led[2], 1 * !override_all_to_zero);
//         cycles(2);
//         expect_eq("Debounced on", led[1], 1 * !override_all_to_zero);
//         expect_eq("Synced on", led[2], 1 * !override_all_to_zero);
        
//         btn = '0;
//         sw  = '0;
//         cycles(2);
//         expect_eq("Debounced on", led[1], 1 * !override_all_to_zero);
//         expect_eq("Synced off", led[2], 0 * !override_all_to_zero);
//         cycles(100_000);
//         expect_eq("Debounced off", led[1], 0 * !override_all_to_zero);
//         expect_eq("Synced off", led[2], 0 * !override_all_to_zero);
//     endtask

//     // TESTS
//     initial begin
//         @(negedge CLK100MHZ);
//         // T1 reset state: before any input, led[1] and led[2] are 0, and the RGB outputs and led[3]
//         //    are exactly 0 (not x or z).
//         $display("T1: Verify initial state");
//         expect_eq("Blinky off", led[0], 0);
//         expect_eq("Debounced off", led[1], 0);
//         expect_eq("Synced off", led[2], 0);
        
//         // T2 short pulse: press btn[0] for much less than the debounce time (no bounce), then release.
//         //    Expect led[2] to have gone high (the sync path works, 2 cycles late)
//         //    and led[1] to have stayed low (the debouncer is in the path).
//         //    Hint: how do you know led[2] ever went high after it fell again? Think flag or edge counter.
//         $display("T2: Verify for sub-bounce pulse: debounced off but synced on.");
//         btn[0] = 1;
//         cycles(5);
//         btn[0] = 0;
//         expect_eq("Debounced off", led[1], 0);
//         expect_eq("Synced on", led[2], 1);
//         cycles(2);
//         expect_eq("Debounced off", led[1], 0);
//         expect_eq("Synced back off", led[2], 0);

//         // T3 clean press: hold btn[0] past the debounce time.
//         //    Expect led[2] high within a few cycles, led[1] high after about N cycles.
//         //    Release and check both fall in the same order.
//         $display("T3: Verify for real press: debounced on, synced on.");
//         verify_real_press_for_btn(4'b0001, 4'b0000, 0);

//         // T4 independence: pressing the other buttons or switches does not disturb led[1] and led[2].
//         $display("T4: Irrelevant triggers have no effect.");
//         verify_real_press_for_btn(4'b0010, 4'b0000, 1);
//         verify_real_press_for_btn(4'b0100, 4'b0000, 1);
//         verify_real_press_for_btn(4'b1000, 4'b0000, 1);
//         verify_real_press_for_btn(4'b0000, 4'b0001, 1); // also covers sw[0]
//         verify_real_press_for_btn(4'b0000, 4'b0010, 1);
//         verify_real_press_for_btn(4'b0000, 4'b0100, 1);
//         verify_real_press_for_btn(4'b0000, 4'b1000, 1);

//         if (errors == 0) $display("All tests pass");
//         else $display("%0d checks failed", errors);
//         $finish;
//     end

// endmodule

`timescale 1ns/1ps
module tb_seq_detector;
    logic clk = 0, rst, en, din;
    logic detected;
    logic [3:0] state_dbg;

    seq_detector dut (.*);

    always #5 clk = ~clk;   // 100 MHz

    // TODO: task to send one bit (set din, pulse en for one clk)
    // TODO: reset sequence
    // TODO: stimulus: a clean match, a near-miss, an overlapping match, back-to-back matches
    // TODO: self-checking: compare `detected` against a simple reference model or expected-vector list
    // TODO: $display PASS/FAIL, then $finish
endmodule