`timescale 1ns/1ps

module vending_machine (
    input  wire       clk,
    input  wire       reset,
    input  wire [1:0] coin,       // 01 = Rs.5, 10 = Rs.10
    input  wire       select,     // Product selection
    output reg        dispense,   // Product dispensed
    output reg        change,     // Change returned
    output reg [4:0]  balance     // Current balance
);

    // Coin values
    localparam COIN_5  = 2'b01;
    localparam COIN_10 = 2'b10;

    // Product price = Rs.15

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            balance  <= 5'd0;
            dispense <= 1'b0;
            change   <= 1'b0;
        end
        else begin
            // Default outputs
            dispense <= 1'b0;
            change   <= 1'b0;

            // Accept coins
            case (coin)
                COIN_5:  balance <= balance + 5'd5;
                COIN_10: balance <= balance + 5'd10;
                default: balance <= balance;
            endcase

            // Product selection
            if (select) begin
                if ((balance >= 5'd15) ||
                    ((coin == COIN_5)  && (balance + 5'd5  >= 5'd15)) ||
                    ((coin == COIN_10) && (balance + 5'd10 >= 5'd15))) begin

                    dispense <= 1'b1;

                    // Return change if necessary
                    if ((balance + 5'd5 >= 5'd15) && coin == COIN_5) begin
                        if (balance + 5'd5 > 5'd15)
                            change <= 1'b1;
                    end
                    else if ((balance + 5'd10 >= 5'd15) && coin == COIN_10) begin
                        if (balance + 5'd10 > 5'd15)
                            change <= 1'b1;
                    end
                    else if (balance > 5'd15) begin
                        change <= 1'b1;
                    end

                    balance <= 5'd0;
                end
            end
        end
    end

endmodule