module fsm_ctrl(
	input wire clock,
	input wire reset,

	input wire valid_enter,
	input wire valid_exit,
	input wire is_full,
	input wire is_empty,

	output reg gate_in_open,
	output reg gate_out_open,
	output reg enable_count,
	output reg count_direction
);

parameter [1:0] IDLE	 = 2'b00;
parameter [1:0] OPEN_IN	 = 2'b01;
parameter [1:0] OPEN_OUT = 2'b10;

reg [1:0] state, next_state;

always @(state or valid_enter or valid_exit or is_full or is_empty)
begin
	next_state = state;

	case(state)
		IDLE: begin
			if (valid_enter && !is_full)
				next_state = OPEN_IN;
			else if (valid_exit && !is_empty)
				next_state = OPEN_OUT;
			else
				next_state = IDLE;
		end 

		OPEN_IN: begin
			next_state = IDLE;
		end

		OPEN_OUT: begin
			next_state = IDLE;
		end

		default: next_state = IDLE;
	endcase
end

always @(posedge clock or posedge reset)
begin
	if (reset)
		state <= IDLE;
	else
		state <= next_state;
end

always @(state)
begin
	gate_in_open  	= 0;
	gate_out_open 	= 0;
	enable_count  	= 0;
	count_direction = 0;
	
	case (state)
		IDLE: begin
			gate_in_open  = 0;
			gate_out_open = 0;
			enable_count  = 0;
		end

		OPEN_IN: begin
			gate_in_open    = 1;
			gate_out_open   = 0;
			enable_count    = 1;
			count_direction = 1;
		end

		OPEN_OUT: begin
			gate_in_open	= 0;
			gate_out_open	= 1;
			enable_count    = 1;
			count_direction = 0;
		end
		
		default: begin
			gate_in_open	= 0;
			gate_out_open	= 0;
			enable_count	= 0;
		end
	endcase
end

endmodule

			
			

	