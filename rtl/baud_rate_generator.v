module baud_rate_generator #(
    parameter CLK_FREQ = 50000000, 
    parameter BAUD_RATE = 115200
)(
    input clk, rstn,
    output reg baud_tick
);

localparam  CLKS_PER_BIT = CLK_FREQ/BAUD_RATE,
            COUNTER_WIDTH = $clog2(CLKS_PER_BIT);
        
reg [COUNTER_WIDTH-1:0] clk_count;

always @(posedge clk or negedge rstn) begin
    if(!rstn) begin
        clk_count <= 0;
        baud_tick <= 0;
    end
    else begin
        clk_count <= clk_count + 1;

        if(clk_count == CLKS_PER_BIT - 1) begin
            baud_tick <= 1'b1;
            clk_count <= 0;
        end
        else
            baud_tick <= 0;

    end
end

endmodule