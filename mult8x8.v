`default_nettype none

module mult8x8 (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        start,      // pulse to start multiplication
    input  wire [7:0]  a,
    input  wire [7:0]  b,
    output reg  [15:0] y,
    output reg         done
);

    reg [7:0] a_r, b_r;
    reg [15:0] product;
    reg [3:0] count;  // 0 to 7

    always @(posedge clk) begin
        if(!rst_n) begin
            a_r       <= 8'd0;
            b_r       <= 8'd0;
            product   <= 16'd0;
            y         <= 16'd0;
            count     <= 4'd0;
            done      <= 1'b0;
        end else begin
            if(start) begin
                // start multiplication
                a_r     <= a;
                b_r     <= b;
                product <= 16'd0;
                count   <= 4'd0;
                done    <= 1'b0;
            end else if(count < 8) begin
                // shift-add multiply: process one bit per cycle
                if(a_r[0])
                    product <= product + {8'd0, b_r};
                a_r <= a_r >> 1;
                product <= product << 1; // shift left for next bit
                count <= count + 1;
            end else if(count == 8) begin
                y <= product;
                done <= 1'b1;
            end
        end
    end

endmodule

`default_nettype wire
          
