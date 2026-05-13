  `include "src/sprite_buf_EX2.sv"
  `include "src/lcd.sv"
  `include "src/spi.sv"

   module top
    (
        input  CLK, //FPGA's clocck

        output LCD_CLK,//LCD clock. 
        output LCD_DEN,
        output [4:0] LCD_R,
        output [5:0] LCD_G,
        output [4:0] LCD_B,

        //SPI
        input SCK, 
        input MOSI, 
        input CS
    );

    logic [15:0] pixel;
    logic [7:0] pixel_address;

    //write ports
    logic writeEnable; 
    logic [7:0] writeAddr;
    logic [15:0] writeData; 

    spi recieve(
        .SCK(SCK), 
        .MOSI(MOSI),
        .CS(CS),

        .we(writeEnable),
        .waddr(writeAddr),
        .wdata(writeData)
    );

    dp_buffer sprite(
        .clk(CLK),

        //write
        .we(writeEnable),
        .waddr(writeAddr),
        .wdata(writeData),

        //read
        .raddr(pixel_address),
        .rdata(pixel)
    );

    LCD display(
        .CLK(CLK),
        .LCD_CLK(LCD_CLK),
        .LCD_DEN(LCD_DEN),
        .LCD_R(LCD_R),
        .LCD_G(LCD_G),
        .LCD_B(LCD_B),
        .pixel(pixel),
        .pixel_address(pixel_address)
    ); 



    endmodule
 