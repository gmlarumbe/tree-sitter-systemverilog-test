module m;
  initial begin
    // several variables after one type
    for (int i = 0, j = 0; i < n; i++) x = j;
    for (int i = 0, j = n, k = 1; i < j; i++, j--) x = k;
    for (var logic [7:0] i = 0, j = 1; i < n; i++) x = j;
    for (T i = 0, j = 1; i < n; i++) x = j;
    for (p::T i = f(a, b), j = 1; i < n; i++) x = j;

    // both forms mixed
    for (int i = 0, j = 0, byte k = 0, l = 1; i < n; i++) x = l;
    for (int i = 0, T j = 0, k = 1; i < n; i++) x = k;

    // existing parses must keep their shape
    for (int i = 0; i < n; i++) x = i;
    for (int i = 0, int j = 0; i < n; i++) x = j;
    for (int i = 0, T j = 0; i < n; i++) x = j;
    for (i = 0, j = 0; i < n; i++) x = j;
  end
endmodule
