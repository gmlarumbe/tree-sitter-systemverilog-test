task a();
`ifdef ABC
  int a;
`endif
endtask

module m;
  initial begin
`ifdef ABC
    int b;
`endif
  end
endmodule
