class c;
  constraint several_branches {
    if (a) { x == 1; }
`ifdef B
    else if (b) { x == 2; }
`endif
    else { x == 3; }
    z == 1;
  }

  constraint without_braces {
    if (a) x == 1;
`ifndef B
    else x == 2;
`endif
    z == 1;
  }

  constraint several_directives {
    if (a) { x == 1; }
`ifdef B
`ifdef C
    else { x == 2; }
`endif
`endif
  }

  constraint in_foreach {
    foreach (q[i]) {
      if (a) { q[i] == 1; }
`ifdef B
      else { q[i] == 2; }
`endif
    }
  }

  // the else belongs to the closest if
  constraint nested_if {
    if (a)
      if (b) x == 1;
`ifdef B
      else x == 2;
`endif
  }
endclass

// existing parses must keep their shape
class d;
  constraint directive_without_else {
    if (a) { x == 1; }
`ifdef B
    if (b) { z == 1; }
`endif
  }

  constraint else_without_directive {
    if (a) if (b) x == 1; else x == 2;
    if (a) { x == 1; } else if (b) { x == 2; } else { x == 3; }
  }
endclass
