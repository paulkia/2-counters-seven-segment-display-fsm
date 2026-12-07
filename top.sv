// ---------- Seven-segment decoder (combinational) ----------
module seg7_decoder (
    input  logic [3:0] value,
    output logic [6:0] seg      // {g,f,e,d,c,b,a}; check active-high vs active-low in the Pmod SSD manual
);
    always_comb begin
        // TODO: case statement mapping 0-F to segment patterns
        // TODO: don't leave a latch -- what's the default?
    end
endmodule

// ---------- Refresh timer / digit select ----------
module display_mux #(
    parameter int REFRESH_BITS = 17   // TODO: work out the digit refresh rate from this and 100 MHz
) (
    input  logic       clk,
    input  logic [3:0] digit0,
    input  logic [3:0] digit1,
    output logic [3:0] active_digit,  // value sent to the decoder
    output logic       digit_sel      // drives the Pmod SSD "C" select pin
);
    logic [REFRESH_BITS-1:0] refresh_cnt;

    // TODO: free-running counter
    // TODO: digit_sel = a chosen bit of refresh_cnt (which bit? why that one?)
    // TODO: active_digit = digit0 or digit1 depending on digit_sel
endmodule

// ---------- Button conditioning (reuse ideas from project 1) ----------
module button_pulse (
    input  logic clk,
    input  logic btn_raw,
    output logic pulse             // one clk-wide pulse per press
);
    // TODO: 2-FF synchronizer
    // TODO: debounce (counter-based)
    // TODO: rising-edge detect
endmodule

// ---------- Sequence detector FSM: three-block style ----------
module seq_detector (
    input  logic       clk,
    input  logic       rst,
    input  logic       en,         // advance only when a button pulse arrives
    input  logic       din,
    output logic       detected,
    output logic [3:0] state_dbg   // shown on the display
);
    typedef enum logic [2:0] {
        // TODO: define your states (S0, S1, ...)
        S_IDLE
    } state_t;

    state_t state, next_state;

    // Block 1: state register
    always_ff @(posedge clk) begin
        // TODO: reset and update, gated by en
    end

    // Block 2: next-state logic
    always_comb begin
        next_state = state;        // default assignment: why?
        // TODO: case (state) ... transitions based on din
    end

    // Block 3: output logic
    always_comb begin
        detected = 1'b0;
        // TODO: Moore version: depends on state only
        // TODO: (stretch) Mealy version: depends on state AND din. Compare the timing.
    end

    // TODO: state_dbg: how will you map the enum to 4 bits?
endmodule

// ---------- Top ----------
module top #(
    parameter int CLOCK_CYCLE_PER_SEC = 100_000_000 // 100 MHz
) (
    input  logic       CLK100MHZ,
    input  logic [3:0] sw,
    input  logic [3:0] btn,
    output logic [3:0] led,
    output logic [6:0] ssd_seg,    // Pmod SSD segment pins
    output logic       ssd_sel     // Pmod SSD digit-select pin
    output logic       led0_r, led0_g, led0_b,
    output logic       led1_r, led1_g, led1_b,
    output logic       led2_r, led2_g, led2_b,
    output logic       led3_r, led3_g, led3_b
);
    // TODO: btn[3] as reset (synchronized), btn[0] -> button_pulse -> en
    // TODO: instantiate seq_detector (din = sw[0])
    // TODO: instantiate display_mux (digit0 = state_dbg, digit1 = ? your choice)
    // TODO: instantiate seg7_decoder
    // TODO: led[0] = detected; use other LEDs for whatever helps you debug


    // Template: Set up a logic that can save at least CLOCK_CYCLE_PER_SEC data
    logic [$clog2(CLOCK_CYCLE_PER_SEC)-1:0] clock_cycle = '0;
    // Template: set some 
    logic led_on = '1;

    // Template: always_ff @(posedge CLK100MHZ) block that increments the counter every clock
    always_ff @(posedge CLK100MHZ) begin
        // Do something here.
    end

    // Template: instantiate some module
    // modulename #(.SOME_OVERRIDE(OVERRIDE_VALUE)) u_modulename (
    //     .clk    (CLK100MHZ),
    //     .in     (btn_synced),
    //     .out    (btn_debounced)
    // );

    // Template: drive some output to some value
    assign led[0] = led_on;

    assign {led0_r, led0_g, led0_b, led1_r, led1_g, led1_b, led2_r, led2_g, led2_b, led3_r, led3_g, led3_b, led[1], led[2], led[3]} = '0;

endmodule