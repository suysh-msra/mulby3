module mulby3 #(parameter SIZE = 4)
  (output    [SIZE : 0] pro,
   input  [SIZE - 1: 0] in);

  assign pro = in + (in<<1);
endmodule
