// Code your testbench here
// or browse Examples
module testbench();
  reg [3:0] x;
  reg [3:0] y;
  wire greater, lesser, equal;
  
  
  four_bit_comparator dut(.a(x), .b(y), .g(greater), .e(equal), .l(lesser));
  
  reg clk;
  reg rst;
  initial begin
    clk=0;
    rst=1;
    #20
    rst=0;
  end
  
  always begin
    #10
    clk=~clk;
  end
  
  reg [3:0]i;
  reg [3:0]j;
  always@(posedge clk, posedge rst) begin
    if(rst) begin
      i<=0;
      j<=0;
      x<=0;
      y<=0;
    end
    else begin
      x<=i;
      y<=j;
      if(i==15 && j==15) begin
        $finish;
      end
      else if(j==15)begin
        j<=0;
        i<=i+1;
      end
      else begin
        j<=j+1;
      end
    end
  end
  
  
  initial begin
    $monitor("%0t: x=%b y=%b greater=%b lesser=%b equal=%b",
             $time, x, y, greater, lesser, equal);
  end
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, testbench);
  end
          
        
        
      
endmodule

    
  
  
  
  
  
  
  