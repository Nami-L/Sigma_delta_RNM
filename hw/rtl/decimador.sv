`timescale 1ns / 1ps
module cicr_generic_r3s3m2 #(parameter dec=3,bits=19)(
input logic clk,
input logic rst,
input  logic x_in,
output logic signed [bits-1:0] y_out
);	

parameter hold=0, sample=1;	
reg [1:0] state;
integer count;
reg signed [bits-1:0] i0,i1,i2,i2d1,i2d2,c0,c1,c1d1,c1d2,c2,c2d1,c2d2,c3;	

always@(posedge clk or posedge rst)
	begin: FSM
	if (rst==1) begin
		count<=0; 
		state<=hold;		
	end	else begin
	if (count==dec) begin
		count<=0;
		state<=sample;
	end else begin
		count<=count+1;
		state<=hold;
		end
    end
end

always@(posedge clk or posedge rst)
	begin: Int
		if (rst) begin
			i0 <= 0; 
			i1 <= 0; 
			i2 <= 0;
		end else begin
		i0 <= i0+x_in;
		i1 <= i1+i0;
		i2 <= i2+i1;
	end
end

always@(posedge clk or posedge rst)
	begin: Comb
		if (rst==1) begin
			c0 <= 0; 
			c1 <= 0; 
			c2 <= 0; 
			c3 <= 0;
			i2d1 <= 0; 
			i2d2 <= 0; 
			c1d1 <= 0; 
			c1d2 <= 0;
			c2d1 <= 0; 
			c2d2 <= 0;
		end else if (state == sample) begin
			c0 <= i2;
			i2d1 <= c0;
			i2d2 <= i2d1;
			c1 <= c0 - i2d2;
			c1d1 <= c1;
			c1d2 <= c1d1;
			c2 <= c1 - c1d2;
			c2d1 <= c2;
			c2d2 <= c2d1;
			c3 <= c2 - c2d2;
	end
end

assign y_out = c3; 



endmodule

	
		
				