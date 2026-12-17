module top_empty_ifdef;
  abc dut(
      .a (a),
      .b (b),
  `ifdef abc
  `endif
      .e (e)
  );
endmodule

module top_include;
  abc dut(
      .a (a),
  `ifdef abc
      `include "xxx.sv"
  `endif
      .e (e)
  );
endmodule
