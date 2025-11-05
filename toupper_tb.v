`timescale 1ns / 1ps

module toupper_tb;

    reg [7:0] char_in;
    wire [7:0] char_out;
    integer pass_count, fail_count;
    
    // Instantiate the circuit
    toupper_circuit circuit_1 (
        .char_in(char_in),
        .char_out(char_out)
    );
    
    initial begin
        // VCD dump for waveform viewing
        $dumpfile("toupper_tb.vcd");
        $dumpvars(0, toupper_tb);
        
        pass_count = 0;
        fail_count = 0;
        
        $display("=================================================================");
        $display("  toUpper() Circuit Test - All 19 Required Test Cases");
        $display("=================================================================");
        $display("Time(ns) | Input(dec) | Input(bin) | Output(dec) | Output(bin) | Expected | Status");
        $display("---------|------------|------------|-------------|-------------|----------|--------");
        
        // Test case 1: 40 - '('
        char_in = 8'd40;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd40, 8'd40, char_out, char_out, 40,
                 (char_out == 40) ? "PASS" : "FAIL");
        if (char_out == 40) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 2: 72 - 'H'
        char_in = 8'd72;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd72, 8'd72, char_out, char_out, 72,
                 (char_out == 72) ? "PASS" : "FAIL");
        if (char_out == 72) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 3: 183
        char_in = 8'd183;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd183, 8'd183, char_out, char_out, 183,
                 (char_out == 183) ? "PASS" : "FAIL");
        if (char_out == 183) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 4: 131
        char_in = 8'd131;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd131, 8'd131, char_out, char_out, 131,
                 (char_out == 131) ? "PASS" : "FAIL");
        if (char_out == 131) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 5: 124 - '|'
        char_in = 8'd124;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd124, 8'd124, char_out, char_out, 124,
                 (char_out == 124) ? "PASS" : "FAIL");
        if (char_out == 124) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 6: 20
        char_in = 8'd20;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd20, 8'd20, char_out, char_out, 20,
                 (char_out == 20) ? "PASS" : "FAIL");
        if (char_out == 20) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 7: 235
        char_in = 8'd235;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd235, 8'd235, char_out, char_out, 235,
                 (char_out == 235) ? "PASS" : "FAIL");
        if (char_out == 235) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 8: 97 ('a' → 'A')
        char_in = 8'd97;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd97, 8'd97, char_out, char_out, 65,
                 (char_out == 65) ? "PASS" : "FAIL");
        if (char_out == 65) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 9: 65 - 'A'
        char_in = 8'd65;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd65, 8'd65, char_out, char_out, 65,
                 (char_out == 65) ? "PASS" : "FAIL");
        if (char_out == 65) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 10: 122 ('z' → 'Z')
        char_in = 8'd122;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd122, 8'd122, char_out, char_out, 90,
                 (char_out == 90) ? "PASS" : "FAIL");
        if (char_out == 90) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 11: 71 - 'G'
        char_in = 8'd71;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd71, 8'd71, char_out, char_out, 71,
                 (char_out == 71) ? "PASS" : "FAIL");
        if (char_out == 71) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 12: 109 ('m' → 'M')
        char_in = 8'd109;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd109, 8'd109, char_out, char_out, 77,
                 (char_out == 77) ? "PASS" : "FAIL");
        if (char_out == 77) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 13: 146
        char_in = 8'd146;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd146, 8'd146, char_out, char_out, 146,
                 (char_out == 146) ? "PASS" : "FAIL");
        if (char_out == 146) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 14: 48 - '0'
        char_in = 8'd48;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd48, 8'd48, char_out, char_out, 48,
                 (char_out == 48) ? "PASS" : "FAIL");
        if (char_out == 48) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 15: 207
        char_in = 8'd207;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd207, 8'd207, char_out, char_out, 207,
                 (char_out == 207) ? "PASS" : "FAIL");
        if (char_out == 207) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 16: 58 - ':'
        char_in = 8'd58;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd58, 8'd58, char_out, char_out, 58,
                 (char_out == 58) ? "PASS" : "FAIL");
        if (char_out == 58) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 17: 123 - '{'
        char_in = 8'd123;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd123, 8'd123, char_out, char_out, 123,
                 (char_out == 123) ? "PASS" : "FAIL");
        if (char_out == 123) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 18: 148
        char_in = 8'd148;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd148, 8'd148, char_out, char_out, 148,
                 (char_out == 148) ? "PASS" : "FAIL");
        if (char_out == 148) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        // Test case 19: 127 - DEL
        char_in = 8'd127;
        #30
        $display("%7t  | %10d | %10b | %11d | %11b | %8d | %s", 
                 $time, 8'd127, 8'd127, char_out, char_out, 127,
                 (char_out == 127) ? "PASS" : "FAIL");
        if (char_out == 127) pass_count = pass_count + 1; else fail_count = fail_count + 1;
        
        #30
        $display("=================================================================");
        $display("  Test Summary: %0d PASSED, %0d FAILED out of 19 tests", pass_count, fail_count);
        $display("=================================================================");
        $finish;
    end

endmodule
