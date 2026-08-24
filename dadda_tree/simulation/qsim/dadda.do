onerror {quit -f}
vlib work
vlog -work work dadda.vo
vlog -work work dadda.vt
vsim -novopt -c -t 1ps -L cycloneii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.dadda32x32_ff_vlg_vec_tst
vcd file -direction dadda.msim.vcd
vcd add -internal dadda32x32_ff_vlg_vec_tst/*
vcd add -internal dadda32x32_ff_vlg_vec_tst/i1/*
add wave /*
run -all
