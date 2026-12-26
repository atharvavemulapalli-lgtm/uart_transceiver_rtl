`timescale 1ns/1ns

module baud_rate_generator_tb;

    logic clk;
    logic rstn;
    logic baud_tick;

    baud_rate_generator #(
        .CLK_FREQ(10000000),
        .BAUD_RATE(1000000)
    ) dut (
        .clk(clk),
        .rstn(rstn),
        .baud_tick(baud_tick)
    );

    initial begin
        $dumpfile("simulation/baud_rate_generator.vcd");
        $dumpvars(0, baud_rate_generator_tb);
    end
    
    initial begin
        clk = 0;
        forever begin
            #50;
            clk = ~clk;
        end
    end

    initial begin
        rstn = 0; #200;
        rstn = 1; #1700;
        rstn = 0; #200;
        rstn = 1;
    end

    integer tick_count = 0;

    time prev_tick_time = 0,
         current_tick_time = 0,
         tick_interval = 0;

    always @(posedge baud_tick) begin
        tick_count = tick_count + 1;
        current_tick_time = $time;
        
        if(tick_count > 1) begin
            tick_interval = current_tick_time - prev_tick_time;

            if(tick_interval != 1000)
                $error("FAIL: Incorrect baud tick interval");
            else
                $display("PASS: Baud tick interval verified");
        end

        prev_tick_time = current_tick_time;
        $display("BAUD TICK DETECTED at %0t", current_tick_time);
    end

    time pulse_start = 0,
         pulse_width = 0;

    always @(posedge baud_tick) begin

        pulse_start = $time;
        @(negedge baud_tick);
        pulse_width = $time - pulse_start;

        if(pulse_width != 100)
            $error("FAIL: Incorrect pulse width");
        else
            $display("PASS: Pulse width verified");

    end

    initial begin
        wait (tick_count == 5);
        @(negedge baud_tick);
        #1;
        $finish;
    end

endmodule