module top_module(
  input [14:0] cars,
  output [3:0] count,
  output [6:0] seg,
  output [3:0] an
);

  assign an = 4'b1110;

  parking_system u0(cars, count);
  seven_segment u1(count, seg);

endmodule


module parking_system(
  input [14:0] cars,
  output reg [3:0] count
);

  always @(*) begin
    count = cars[0] + cars[1] + cars[2] + cars[3] + cars[4] +
            cars[5] + cars[6] + cars[7] + cars[8] + cars[9] +
            cars[10] + cars[11] + cars[12] + cars[13] + cars[14];
  end

endmodule


module seven_segment(
  input [3:0] in,
  output reg [6:0] seg
);

  always @(*) begin
    case(in)
      4'b0000: seg = 7'b0000001;
      4'b0001: seg = 7'b1001111;
      4'b0010: seg = 7'b0010010;
      4'b0011: seg = 7'b0000110;
      4'b0100: seg = 7'b1001100;
      4'b0101: seg = 7'b0100100;
      4'b0110: seg = 7'b0100000;
      4'b0111: seg = 7'b0001111;
      4'b1000: seg = 7'b0000000;
      4'b1001: seg = 7'b0000100;
      4'b1010: seg = 7'b0001000;
      4'b1011: seg = 7'b1100000;
      4'b1100: seg = 7'b0110001;
      4'b1101: seg = 7'b1000010;
      4'b1110: seg = 7'b0110000;
      4'b1111: seg = 7'b0111000;
    endcase
  end

endmodule