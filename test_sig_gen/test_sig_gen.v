module test_sig_gen (
    input  wire       clk_50m,   // Noi voi clk_out2 (50 MHz) tu clk_wiz_1
    input  wire [1:0] sw,        // Noi voi sw_0[1:0] (SW0 = A8, SW1 = C11)
    output reg        sig_out    // Noi voi sig_out_0 (Pmod JB1 pin 1 = E15)
);
    reg        clk_25m = 1'b0;
    reg        clk_1m  = 1'b0;
    reg        clk_10k = 1'b0;
    reg [5:0]  cnt_1m  = 6'd0;
    reg [12:0] cnt_10k = 13'd0;
    reg [1:0]  sw_s1   = 2'b00;
    reg [1:0]  sw_s2   = 2'b00;

    // 1. Dong bo sw qua 2 flip-flop
    always @(posedge clk_50m) begin
        sw_s1 <= sw;
        sw_s2 <= sw_s1;
    end

    // 2. Chia tan so tu clk_50m
    always @(posedge clk_50m) begin
        clk_25m <= ~clk_25m;

        if (cnt_1m >= 6'd24) begin
            cnt_1m <= 6'd0;
            clk_1m <= ~clk_1m;
        end else begin
            cnt_1m <= cnt_1m + 6'd1;
        end

        if (cnt_10k >= 13'd2499) begin
            cnt_10k <= 13'd0;
            clk_10k <= ~clk_10k;
        end else begin
            cnt_10k <= cnt_10k + 13'd1;
        end
    end

    // 3. Chon ngo ra theo sw da dong bo
    always @(*) begin
        case (sw_s2)
            2'b00:   sig_out = clk_10k; // 10 kHz
            2'b01:   sig_out = clk_1m;  // 1 MHz
            2'b10:   sig_out = clk_25m; // 25 MHz
            2'b11:   sig_out = clk_50m; // 50 MHz
            default: sig_out = 1'b0;
        endcase
    end
endmodule