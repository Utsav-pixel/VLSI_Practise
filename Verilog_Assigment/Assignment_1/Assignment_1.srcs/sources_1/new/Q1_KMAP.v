module Q1_KMAP(
input a,b,c,d,e,
output y1,y2,y3,y4,y5
);

assign y1 = (~b&~c&~d)|(~a&~b&d)| (a&b&~c&d)| (a&~b&c);
assign y2 =( ~a&~b) | (a&b);
assign y3 = (!a&!c&!d)  | (!b&!c&!d)| (a&d&!c)| (a&d&!b) | (!a&!b&c) | (!a&c&d)| (a&b&c&!d);
assign y4 = (!a&!b&!c&!e) | (a&b&d&e)| (!a&!d&!e)| (!a&c&!d)| (c&!d&!e) | (b&c&!e);
assign y5 = (!a&!b&!c&!d) |(!a&d&e)| (!a&b&c&e);
endmodule 