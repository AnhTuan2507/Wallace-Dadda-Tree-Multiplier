onerror {quit -f}
vlib work
vlog -work work wallace32x32.vo
vlog -work work wallace32x32.vt
vsim -novopt -c -t 1ps -L cycloneii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.wallace32x32_ff_vlg_vec_tst
vcd file -direction wallace32x32.msim.vcd
vcd add -internal wallace32x32_ff_vlg_vec_tst/*
vcd add -internal wallace32x32_ff_vlg_vec_tst/i1/*
add wave /*
run -all
