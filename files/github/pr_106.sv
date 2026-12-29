`define W 16
`define F(x) x
`define V 1

module m;
  // macro as the size
  assign a = `W'd34;
  assign b = `W'b01;
  assign c = `W'o17;
  assign d = `W'h2a;
  assign e = `W'sh2a;
  assign f = `W 'h2a;
  assign g = `F(4)'h3;
  assign h = `W'dx;
  assign i = {`W'h3, j} + `W'd1;

  // macro as the value
  assign k = 8'd`V;
  assign l = 8'b`V;
  assign n = 8'o`V;
  assign o = 8'h`V;
  assign p = 'h`V;

  // macro as the size and the value
  assign q = `W'h`V;

  // existing parses must keep their shape
  assign r = 16'h2a;
  assign s = `W'(t);
  assign u = `V;
endmodule
