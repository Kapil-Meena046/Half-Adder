// Code your design here
`timescale 1ns/1ps

module half_adder (
    input A,
    input B,
    output Sum,
    output Carry
);

    assign Sum = A ^ B;
    assign Carry = A & B;

endmodule