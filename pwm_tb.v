`timescale 1ns/1ps

module pwm_tb;

parameter WIDTH = 8;

reg clk;
reg rst;
reg [WIDTH-1:0] duty;
reg [WIDTH-1:0] period;
wire pwm_out;

pwm #(.WIDTH(WIDTH)) dut (
    .clk(clk),
    .rst(rst),
    .duty(duty),
    .period(period),
    .pwm_out(pwm_out)
);

always #5 clk = ~clk;

task apply_test;
    input [WIDTH-1:0] t_duty;
    input [WIDTH-1:0] t_period;
    begin
        duty   = t_duty;
        period = t_period;
        #200;
    end
endtask

initial begin
    clk = 0;
    rst = 1;
    duty = 0;
    period = 0;

    #20;
    rst = 0;

    apply_test(0, 9);
    apply_test(5, 9);
    apply_test(8, 9);
    apply_test(9, 9);
    apply_test(3, 5);
    apply_test(10, 5);

    #100;
    $finish;
end

initial begin
    $monitor("Time=%0t | duty=%0d period=%0d pwm_out=%b",
              $time, duty, period, pwm_out);
end

initial begin
    $dumpfile("pwm.vcd");
    $dumpvars(0, pwm_tb);
end

endmodule