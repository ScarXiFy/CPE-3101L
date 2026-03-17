/***********************************************************************
* File:					tb_DLC.v
* Author:				John Enrico D. Lauron & Cedric Vince M. Tan
* Class:					CPE 3101L
* Group/Schedule:		Group 1 Fri 7:30 - 10:30 AM
* Description:			Testbench for Digital Lock Controller
************************************************************************/

`timescale 1ns/1ns

module tb_DLC();

    // Signals
    reg  CLK_50MHz;
    reg  nRESET;
    reg  X_raw;
    reg  Y_raw;
    reg  LOCK_raw;
    wire UNLOCK;
    wire GREEN;
    wire [2:0] STATE_DEBUG;
    
    // State names for debugging
    wire [39:0] state_name;
    assign state_name = 
        (dut.current_state == 3'b000) ? "S_IDLE" :
        (dut.current_state == 3'b001) ? "S_GOT_X" :
        (dut.current_state == 3'b010) ? "S_GOT_XY" :
        (dut.current_state == 3'b011) ? "S_GOT_XYX" :
        (dut.current_state == 3'b100) ? "S_GOT_XYXX" :
        (dut.current_state == 3'b101) ? "S_UNLOCKED" : "UNKNOWN";
    
    // Instantiate DUT
    DLC dut (
        .CLK_50MHz(CLK_50MHz),
        .nRESET(nRESET),
        .X_raw(X_raw),
        .Y_raw(Y_raw),
        .LOCK_raw(LOCK_raw),
        .UNLOCK(UNLOCK),
        .GREEN(GREEN),
        .STATE_DEBUG(STATE_DEBUG)
    );
    
    // Clock (50MHz) - 20ns period
    initial begin
        CLK_50MHz = 0;
        forever #10 CLK_50MHz = ~CLK_50MHz;
    end
    
    // Helper task to apply input with debounce time
    task apply_input;
        input x_val;
        input y_val;
        input integer duration_ns;
        begin
            X_raw = x_val;
            Y_raw = y_val;
            #(duration_ns);
        end
    endtask
    
    // Helper task to reset system
    task reset_system;
        begin
            $display("[%0t] Applying reset...", $time);
            nRESET = 0;
            LOCK_raw = 1;
            apply_input(0, 0, 1000000);
            nRESET = 1;
            apply_input(0, 0, 10000000);
            $display("[%0t] Reset complete. State: %s", $time, state_name);
        end
    endtask
    
    // Monitor for state changes
    always @(dut.current_state) begin
        $display("[%0t] State changed to: %s (Binary: %b)", 
                $time, state_name, dut.current_state);
    end
    
    // Monitor for output changes
    always @(UNLOCK or GREEN) begin
        $display("[%0t] Outputs changed - UNLOCK: %b, GREEN: %b", 
                $time, UNLOCK, GREEN);
    end
    
    // Main test sequence
    initial begin
        $display("============================================");
        $display("Starting Digital Lock Controller Testbench");
        $display("============================================\n");
        
        // Initialize all inputs
        X_raw = 0;
        Y_raw = 0;
        LOCK_raw = 1;
        nRESET = 1;
        
        // Wait a bit for initial stabilization
        #1000000;
		  
        // TEST 1: RESET AND IDLE CHECK
        $display("\nTEST 1: Reset and idle state check");
        reset_system();
        
        if (dut.current_state == 3'b000 && UNLOCK == 0 && GREEN == 0)
            $display("✅ PASS: System properly reset to IDLE state");
        else
            $display("❌ FAIL: Reset not working properly");
        
        // TEST 2: WRONG PATTERN (X→X→Y→X→Y)
        $display("\nTEST 2: Wrong pattern X→X→Y→X→Y (should NOT unlock)");
        reset_system();
        
        // Wrong sequence: X→X→Y→X→Y
        $display("[%0t] Applying X", $time);
        apply_input(1, 0, 25000000);
        apply_input(0, 0, 5000000);
        
        $display("[%0t] Applying X (WRONG - should be Y)", $time);
        apply_input(1, 0, 25000000);
        apply_input(0, 0, 5000000);
        
        $display("[%0t] Applying Y", $time);
        apply_input(0, 1, 25000000);
        apply_input(0, 0, 5000000);
        
        $display("[%0t] Applying X", $time);
        apply_input(1, 0, 25000000);
        apply_input(0, 0, 5000000);
        
        $display("[%0t] Applying Y", $time);
        apply_input(0, 1, 25000000);
        apply_input(0, 0, 5000000);

        $display("[%0t] Waiting for system to process...", $time);
        #100000000;
        
        $display("[%0t] Final check - State: %s, UNLOCK: %b, GREEN: %b", 
                $time, state_name, UNLOCK, GREEN);
        
        if (UNLOCK == 0)
            $display("✅ PASS: System correctly stayed locked");
        else
            $display("❌ FAIL: System unlocked with wrong pattern!");

        // TEST 3: CORRECT PATTERN (X→Y→X→X→Y)
        $display("\nTEST 3: Correct pattern X→Y→X→X→Y (should unlock)");
        reset_system();
        
        // Correct sequence: X→Y→X→X→Y
        $display("[%0t] Step 1: Applying X", $time);
        apply_input(1, 0, 25000000);
        apply_input(0, 0, 5000000);
        
        $display("[%0t] Step 2: Applying Y", $time);
        apply_input(0, 1, 25000000);
        apply_input(0, 0, 5000000);
        
        $display("[%0t] Step 3: Applying X", $time);
        apply_input(1, 0, 25000000);
        apply_input(0, 0, 5000000);
        
        $display("[%0t] Step 4: Applying X", $time);
        apply_input(1, 0, 25000000);
        apply_input(0, 0, 5000000);
        
        $display("[%0t] Step 5: Applying Y", $time);
        apply_input(0, 1, 25000000);
        
        // CRITICAL: Wait long enough for debounce and FSM updates
        $display("[%0t] Waiting for unlock...", $time);
        #100000000;
        
        $display("[%0t] Final check - State: %s, UNLOCK: %b, GREEN: %b", 
                $time, state_name, UNLOCK, GREEN);
        
        if (UNLOCK == 1 && GREEN == 1 && dut.current_state == 3'b101)
            $display("✅ PASS: System successfully unlocked!");
        else
            $display("❌ FAIL: System did not unlock. Check timing/debounce.");

        // TEST 4: LOCK BUTTON TEST
        $display("\nTEST 4: Testing LOCK button (reset from unlocked)");
        
        if (UNLOCK == 1) begin
            $display("[%0t] System is unlocked. Pressing LOCK...", $time);
            LOCK_raw = 0;  
            #50000000;     
            LOCK_raw = 1; 
            #50000000;
            
            $display("[%0t] After LOCK - State: %s, UNLOCK: %b, GREEN: %b", 
                    $time, state_name, UNLOCK, GREEN);
            
            if (dut.current_state == 3'b000 && UNLOCK == 0)
                $display("✅ PASS: LOCK button correctly reset system");
            else
                $display("❌ FAIL: LOCK button did not reset system");
        end else begin
            $display("⚠️  SKIP: System not unlocked, cannot test LOCK button");
        end

        // TEST 5: TEST INPUT CHANGE IN UNLOCKED STATE
        $display("\nTEST 5: Testing input change while unlocked");
        reset_system();
        
        // Go through correct sequence to unlock
        $display("[%0t] Unlocking system...", $time);
        apply_input(1, 0, 25000000);  // X
        apply_input(0, 0, 5000000);
        apply_input(0, 1, 25000000);  // Y
        apply_input(0, 0, 5000000);
        apply_input(1, 0, 25000000);  // X
        apply_input(0, 0, 5000000);
        apply_input(1, 0, 25000000);  // X
        apply_input(0, 0, 5000000);
        apply_input(0, 1, 25000000);  // Y
        
        #100000000;
        
        if (UNLOCK == 1) begin
            $display("[%0t] System unlocked. Changing X input...", $time);
            apply_input(1, 0, 25000000);
            #50000000;
            
            if (dut.current_state == 3'b000)
                $display("PASS: Input change correctly locked system");
            else
                $display("FAIL: System stayed unlocked after input change");
        end else begin
            $display("SKIP: Could not unlock system for this test");
        end

        // FINISH
        $display("\n============================================");
        $display("Testbench Complete");
        $display("============================================");
        
        #100000000;
        $finish;
    end

    initial begin
        $dumpfile("dlc_waveforms.vcd");
        $dumpvars(0, tb_DLC);
    end
    
endmodule
