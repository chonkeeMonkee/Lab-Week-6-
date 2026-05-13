module spi
(
    input SCK, 
    input MOSI, 
    input CS,
    output logic we,
    output logic [7:0] waddr, 
    output logic [15:0] wdata
); 

    logic [4:0] bitCount = 0; 
    logic [15:0] data = 0; 

    logic lastCS; 


always @ (posedge SCK) begin
    //switch to low to activate slave
    lastCS <= CS; 
    we <= 0; 

    //CS intializied to 1, when CS switches low Activate
    if (lastCS && !CS) begin 
        bitCount <= 0; 
        data <= 0; 
    end 

    //data tranmission
    if (!CS) begin 
        //data passed on the MOSI LINE 
        data <= {data[14:0], MOSI}; 
        bitCount <= bitCount + 1; 

        if (bitCount == 15) begin
            wdata <= {data[14:0], MOSI};
            we <= 1;
            waddr <= waddr + 1;
            bitCount <= 0;
        end

        if (waddr > 255) begin
            waddr <= 0; 
        end 
    end
end

endmodule





