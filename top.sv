module top #(
    parameter int CLOCK_CYCLE_PER_SEC = 100_000_000 // 100 MHz
) (
    input  logic       CLK100MHZ,
    input  logic [3:0] sw,
    input  logic [3:0] btn,
    output logic [3:0] led,
    output logic       led0_r, led0_g, led0_b,
    output logic       led1_r, led1_g, led1_b,
    output logic       led2_r, led2_g, led2_b,
    output logic       led3_r, led3_g, led3_b
);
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

    // TODO: tie off unused leds so they aren't left undriven
    assign {led0_r, led0_g, led0_b, led1_r, led1_g, led1_b, led2_r, led2_g, led2_b, led3_r, led3_g, led3_b, led[1], led[2], led[3]} = '0;

endmodule