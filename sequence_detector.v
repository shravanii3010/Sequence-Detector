
module seq_detector (
    input  clk,
    input  rst,
    input  din,
    output dout
);

    parameter S0 = 3'd0,
              S1 = 3'd1,
              S2 = 3'd2,
              S3 = 3'd3,
              S4 = 3'd4,
              S5 = 3'd5;

    reg [2:0] state;

    always @(posedge clk) begin
        if (rst)
            state <= S0;
        else begin
            case (state)

                S0: state <= din ? S1 : S0;

                S1: state <= din ? S1 : S2;

                S2: state <= din ? S3 : S0;

                S3: state <= din ? S4 : S2;

                S4: state <= din ? S1 : S5;

                S5: state <= din ? S1 : S0;

                default: state <= S0;

            endcase
        end
    end

    assign dout = (state == S5) && din;

endmodule
