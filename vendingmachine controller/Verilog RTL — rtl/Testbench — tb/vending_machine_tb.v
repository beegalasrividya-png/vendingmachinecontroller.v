`timescale 1ns/1ps

module vending_machine_tb;

    reg        clk;
    reg        reset;
    reg [1:0]  coin;
    reg        select;

    wire       dispense;
    wire       change;
    wire [4:0] balance;

    // Instantiate DUT
    vending_machine uut (
        .clk(clk),
        .reset(reset),
        .coin(coin),
        .select(select),
        .dispense(dispense),
        .change(change),
        .balance(balance)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | Coin=%b | Select=%b | Balance=%d | Dispense=%b | Change=%b",
                 $time, coin, select, balance, dispense, change);

        // Initialize
        clk    = 0;
        reset  = 1;
        coin   = 2'b00;
        select = 0;

        #10;
        reset = 0;

        // ------------------------------------------------
        // Test 1: Insert Rs.5
        // ------------------------------------------------
        #10;
        coin = 2'b01;

        #10;
        coin = 2'b00;

        // ------------------------------------------------
        // Test 2: Insert Rs.10
        // Total = Rs.15
        // Select product
        // ------------------------------------------------
        #10;
        coin = 2'b10;

        #10;
        coin = 2'b00;
        select = 1;

        #10;
        select = 0;

        // ------------------------------------------------
        // Test 3: Insert Rs.10 + Rs.10
        // Total = Rs.20
        // Product = Rs.15
        // Change expected
        // ------------------------------------------------
        #10;
        coin = 2'b10;

        #10;
        coin = 2'b00;

        #10;
        coin = 2'b10;

        #10;
        coin = 2'b00;
        select = 1;

        #10;
        select = 0;

        #20;

        $finish;
    end

endmodule