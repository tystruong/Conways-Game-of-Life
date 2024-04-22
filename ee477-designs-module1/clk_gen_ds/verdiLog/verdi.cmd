simSetSimulator "-vcssv" -exec \
           "/home/tysonlt/ee477/ee477-designs-module1/clk_gen_ds/build/sim-syn-rundir/simv" \
           -args
debImport "-full64" "-dbdir" \
          "/home/tysonlt/ee477/ee477-designs-module1/clk_gen_ds/build/sim-syn-rundir/simv.daidir"
debLoadSimResult \
           /home/tysonlt/ee477/ee477-designs-module1/clk_gen_ds/build/sim-syn-rundir/waveform.fsdb
debLoadSDFFile \
           "/home/tysonlt/ee477/ee477-designs-module1/clk_gen_ds/build/syn-rundir/clk_gen_ds.mapped.sdf" \
           -design clk_gen_ds
wvCreateWindow
srcHBSelect "clk_gen_ds_tb" -win $_nTrace1
srcSignalView -on
srcSignalViewSelect "clk_gen_ds_tb.dut_clk"
srcSignalViewSelect "clk_gen_ds_tb.dut_clk" "clk_gen_ds_tb.dut_cfg\[7:0\]"
srcSignalViewSelect "clk_gen_ds_tb.dut_clk" "clk_gen_ds_tb.dut_cfg\[7:0\]" \
           "clk_gen_ds_tb.ds_reset"
srcSignalViewSelect "clk_gen_ds_tb.dut_clk" "clk_gen_ds_tb.dut_cfg\[7:0\]" \
           "clk_gen_ds_tb.ds_reset" "clk_gen_ds_tb.cg_reset"
srcSignalViewSelect "clk_gen_ds_tb.dut_clk" "clk_gen_ds_tb.dut_cfg\[7:0\]" \
           "clk_gen_ds_tb.ds_reset" "clk_gen_ds_tb.cg_reset" \
           "clk_gen_ds_tb.clk"
wvCreateWindow
wvSetPosition -win $_nWave3 {("G1" 0)}
wvOpenFile -win $_nWave3 \
           {/home/tysonlt/ee477/ee477-designs-module1/clk_gen_ds/build/sim-syn-rundir/waveform.fsdb}
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvSetCursor -win $_nWave3 46574054.963563 -snap {("G1" 1)}
wvSetCursor -win $_nWave3 518228770.308849 -snap {("G2" 0)}
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
srcDeselectAll -win $_nTrace1
debExit
