`timescale 1ns / 1ps

module toupper_circuit(
    input [7:0] char_in,
    output [7:0] char_out
);

    // NOT gates 
    wire not7, not6, not4, not3, not2, not1, not0;
    not #5 n1(not7, char_in[7]);
    not #5 n2(not6, char_in[6]);
    not #5 n3(not4, char_in[4]);
    not #5 n4(not3, char_in[3]);
    not #5 n5(not2, char_in[2]);
    not #5 n6(not1, char_in[1]);
    not #5 n7(not0, char_in[0]);

    // And gates
    wire t1,t2,t3,t4,t5;
    
    // Term 1: I[5]·I[7] 
    and #10 a1(t1, char_in[5], char_in[7]);
    
    // Term 2: I[7]'·I[5]·I[6]'
    and #10 a2(t2, not7, char_in[5], not6);
    
    // Term 3: I[7]'·I[6]·I[5]·I[4]'·I[3]'·I[2]'·I[1]'·I[0]'
    and #10 a3(t3, not7, char_in[6], char_in[5], not4, not3, not2, not1, not0);
    
    // Term 4: I[7]'·I[6]·I[5]·I[4]·I[3]·I[2] 
    and #10 a4(t4, not7, char_in[6], char_in[5], char_in[4], char_in[3], char_in[2]);
    
    // Term 5: 	I[7]'·I[6]·I[5]·I[4]·I[3]·I[2]'·I[1]·I[0]
    and #10 a5(t5, not7, char_in[6], char_in[5], char_in[4], char_in[3], not2, char_in[1], char_in[0]);
    
    // Direct output to char_out[5]
    or #10 o1(char_out[5],t1,t2,t3,t4,t5);
   

    // Other bits pass through unchanged 
    buf #4 b7(char_out[7], char_in[7]);
    buf #4 b6(char_out[6], char_in[6]);
    buf #4 b4(char_out[4], char_in[4]);
    buf #4 b3(char_out[3], char_in[3]);
    buf #4 b2(char_out[2], char_in[2]);
    buf #4 b1(char_out[1], char_in[1]);
    buf #4 b0(char_out[0], char_in[0]);

endmodule