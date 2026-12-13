// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module tb_half_adder;

    reg A;
    reg B;

    wire Sum;
    wire Carry;

    integer pass_count;
    integer fail_count;

    half_adder uut (
        .A(A),
        .B(B),
        .Sum(Sum),
        .Carry(Carry)
    );

    initial begin
        $dumpfile("half_adder.vcd");
        $dumpvars(0, tb_half_adder);

        pass_count = 0;
        fail_count = 0;

        A = 0; B = 0;
        #10;
        check_result(0, 0);

        A = 0; B = 1;
        #10;
        check_result(1, 0);

        A = 1; B = 0;
        #10;
        check_result(1, 0);

        A = 1; B = 1;
        #10;
        check_result(0, 1);

        $display("------------------------------");
        $display("SIMULATION SUMMARY");
        $display("PASS COUNT = %0d", pass_count);
        $display("FAIL COUNT = %0d", fail_count);
        $display("------------------------------");

        $finish;
    end

    task check_result;
        input expected_sum;
        input expected_carry;

        begin
            if ((Sum === expected_sum) &&
                (Carry === expected_carry)) begin

                $display("PASS: A=%b B=%b Sum=%b Carry=%b",
                         A, B, Sum, Carry);

                pass_count = pass_count + 1;
            end
            else begin
                $display("FAIL: A=%b B=%b Sum=%b Carry=%b",
                         A, B, Sum, Carry);

                fail_count = fail_count + 1;
            end
        end
    endtask

endmodule