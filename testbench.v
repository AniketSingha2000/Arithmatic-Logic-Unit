// Enter testbench code
module alu_tb;
 
  reg [3:0]a, b;
  reg [2:0]sel;
  wire [7:0]y;

  alu dut(.a(a), .b(b), .sel(sel), .y(y));

  initial begin

      a = 4'b1111;
      b = 4'b0101;

      sel = 3'b000;
      #10; sel = 3'b001;
      #10; sel = 3'b010;
      #10; sel = 3'b011;
      #10; sel = 3'b100;
      #10; sel = 3'b101;
      #10; sel = 3'b110;
      #10; sel = 3'b111;
    
  end
  
  initial begin
      $dumpfile("waveform.vcd");
      $dumpvars(0, alu_tb);
  end
endmodule
