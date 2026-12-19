module m;
    initial a().b = x;
    initial a()[0].b = x;
    initial a().b[0] = x;
    initial a()[0].b[0] = x;
    initial get().bar = me;
    initial get().bar[0] = me;
    initial foo::get().bar = me;
    initial obj.method().field = me;

    // existing parses must keep their shape
    initial foo.bar[0] = me;
    initial get().bar;
endmodule
