module testbench();

  reg [3:0] x;
  reg [3:0] y;
  integer i, j;

  wire greater, equal, lesser;

  four_bit_comparator dut(
      .a(x),
      .b(y),
      .g(greater),
      .e(equal),
      .l(lesser)
  );

  initial begin
    $monitor("%0t: x=%d y=%d g=%b e=%b l=%b",
             $time, x, y, greater, equal, lesser);

    for (i = 0; i < 16; i = i + 1) begin
      for (j = 0; j < 16; j = j + 1) begin
        x = i;
        y = j;
        #10;         
      end
    end

    $finish;
  end

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, testbench);
  end

endmodule