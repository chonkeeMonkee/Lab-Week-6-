module LCD
(
    input CLK,
    output LCD_CLK, 
    output LCD_DEN,
    output [4:0] LCD_R,
    output [5:0] LCD_G,
    output [4:0] LCD_B,

    //added signals 
    input [15:0] pixel, 
    output[7:0] pixel_address
); 

    logic [9:0] x = 0; 
    logic [8:0] y = 0; 

    assign LCD_CLK = CLK; 

    always @ (posedge LCD_CLK) begin
        
        pixel_address <= {x[3:0], y[3:0]}; 

        //check that we are within active region values 
        LCD_DEN <= ((x < 480) && (y < 272)); 

        //go left to right until reach end of line
        if (x < 524) begin
            x <= x + 1;
        end else if (x == 524) begin
            //go down a row 
            if (y < 284) begin
                y <= y + 1; 
            end else if (y == 284) begin
                y <= 0; 
            end 

            //reset x to leftmost
            x <= 0; 
        end
    end

    always @ (*) begin 
        //ignore pixel data
        if (!((x < 480) && (y < 272))) begin
            LCD_B = 5'd0; 
            LCD_G = 6'd0; 
            LCD_R = 5'd0; 
        end else begin
            LCD_R = pixel[15:11];
            LCD_G = pixel[10:5];
            LCD_B = pixel[4:0];
        end
    end
        
    endmodule