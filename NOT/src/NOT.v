module inversor(
    input btn1,
    output led
);


assign led = ~btn1;

endmodule
