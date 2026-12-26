onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {CLOCK AND RESET}
add wave -noupdate /top/wr_clk
add wave -noupdate /top/rd_clk
add wave -noupdate /top/rst
add wave -noupdate -divider {WRITE SIGNALS}
add wave -noupdate /top/fifo_pif/wr_en
add wave -noupdate /top/fifo_pif/wdata
add wave -noupdate /top/fifo_pif/full
add wave -noupdate /top/fifo_pif/overflow
add wave -noupdate -divider {READ SIGNALS}
add wave -noupdate /top/fifo_pif/rd_en
add wave -noupdate /top/fifo_pif/rdata
add wave -noupdate /top/fifo_pif/empty
add wave -noupdate /top/fifo_pif/underflow
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {24 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {247 ns}
