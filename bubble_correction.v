module bubble_correction( input [7:0] comp, output reg [7:0] correct);
integer i;
always @(*) begin
	correct = 8'b00000000;
	for ( i=1; i< 7; i= i+1) begin
		 correct[i] =(comp[i-1] & comp[i] | comp[i] & comp[i+1] | comp[i+1] & comp[i-1]);
	end
end 
endmodule

module bubble_correction_tb();
reg [7:0]comp;
wire [7:0] correct;
bubble_correction uut(.comp(comp), .correct(correct));

initial begin
	$dumpfile("bubble.vcd");
	$dumpvars(0, bubble_correction_tb);
	comp = 8'b00001100; #10
	comp = 8'b00000011; #10
	comp = 8'b00001010; #10
	comp = 8'b11000100; #10
	comp = 8'b01101000; #10
	comp = 8'b00110000; #10
	comp = 8'b00100010; #10
	comp = 8'b01000000; #10
	$finish;
end
endmodule
