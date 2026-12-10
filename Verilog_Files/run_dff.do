vlib work
vlog ALU_DUT.v ALU_REF.v ALU_tb.v
vsim -voptargs=+acc work.ALU_tb
add wave * 
run -all
#quit -sim