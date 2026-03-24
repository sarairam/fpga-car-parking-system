`timescale 1ns / 1ps

module parking_tb;

  reg [14:0] cars;
  wire [3:0] count;
  wire [6:0] seg;
  wire [3:0] an;

  // Instantiate the module
  top_module uut (
    .cars(cars),
    .count(count),
    .seg(seg),
    .an(an)
  );

  initial begin

    // Test case 1: No cars
    cars = 15'b000000000000000;
    #10;

    // Test case 2: 3 cars
    cars = 15'b000000000000111;
    #10;

    // Test case 3: 5 cars
    cars = 15'b000000001111100;
    #10;

    // Test case 4: 10 cars
    cars = 15'b001111111110000;
    #10;

    // Test case 5: All slots full
    cars = 15'b111111111111111;
    #10;

    // Test case 6: Random pattern
    cars = 15'b101010101010101;
    #10;

    $finish;

  end

endmodule