/**
 * Clock Generator with Downsampler -- Toplevel module.
 */
module clk_gen_ds
  ( input clk_reset_i     // Used for the clock generator only!
  , input ds_reset_i      // Used for the downsampler only!
  , input [7:0] select_i  // Lower 4 bits should control clkgen, upper 4 bits should control downsampler
  , output logic clk_o    // Should connect directly to the clkgen if the select is < 16, otherwise should output the downsampler
  );

  // New output signals
  logic clk_gen_out; // Signal for the clock gen output
  logic ds_clk; // Signal for the downsampler output

  // Clock Generator instance
  // TODO: Connecting ports from clk_gen.v in module 0
  clk_gen CG (
     .reset_i(clk_reset_i)
    ,.select_i(select_i[3:0])
    ,.clk_o(clk_gen_out)
  );

  // TODO: Instantiate your downsampler here. Note the port
  // list above, make sure to connect everything up correctly.
  bsg_counter_clock_downsample #(.width_p(4)) DS ( // Defining width_p as 4 given parameter
    .clk_i(clk_gen_out)  // Replace with clk_gen_out as input for downsampler 
    ,.reset_i(ds_reset_i) // Connecting reset_i to the downsampler reset
    ,.val_i(select_i[7:4]) // Connecting the 4 upper bits of select_i to downsampler
    ,.clk_r_o(ds_clk) // Connect the downscale clock output to a new signal
  );

  // Logic to select between clock generator output and downsampler output
  always_comb begin
    // if (select_i < 16) // Commented out previous if statement and replaced 16 with 8'b
    if (select_i < 8'b0001_0000)
      clk_o = clk_gen_out; // Select is less than 16 (output clk_gen_out)
    else
      clk_o = ds_clk;      // Select is greater or equal to 16 (output ds_clk)
  end
endmodule
