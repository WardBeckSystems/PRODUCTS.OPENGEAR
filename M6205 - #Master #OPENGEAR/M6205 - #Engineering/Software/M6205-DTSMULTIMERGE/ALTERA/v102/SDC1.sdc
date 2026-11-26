#3g 6.734
create_clock	-period 6.734 \
					-name RECEIVER_PCLK_PLL_3G \
					[get_ports {RECEIVER_PCLK_PLL}]
            
create_clock	-period 37.04 \
					-add \
					-name RECEIVER_PCLK_PLL_SD \
					[get_ports {RECEIVER_PCLK_PLL}]
					
##### audio clocks 3G-SDI	##########			
		# mclk
#create_clock	-period 81.38 \
					-name PLL1705_AUDIO_CLOCK \
					[get_ports {PLL1705_AUDIO_CLOCK}]

			
create_generated_clock [get_ports {PLL1705_AUDIO_CLOCK}] \
		-name PLL1705_AUDIO_CLOCK_3G \
		-source [get_ports {RECEIVER_PCLK_PLL}] \
		-divide_by 12 \
		-duty_cycle 50 \
		-master_clock [get_clocks {RECEIVER_PCLK_PLL_3G}]			
		
		# lrclk
create_generated_clock [get_pins {IngressVideo_inst|i2s_clk_gen_cuz_inst|FSYNCH|regout}] \
		-name lrclk_3G \
		-source [get_ports {PLL1705_AUDIO_CLOCK}] \
		-divide_by 256 \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_3G}]

		# sclk
create_generated_clock [get_pins {IngressVideo_inst|i2s_clk_gen_cuz_inst|SCLK|regout}] \
		-name sclk_3G \
		-divide_by 4 \
		-source [get_ports {PLL1705_AUDIO_CLOCK}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_3G}]

##### audio clocks SD-SDI	##########			
		# mclk
#create_clock	-period 81.38 \
					-name PLL1705_AUDIO_CLOCK \
					[get_ports {PLL1705_AUDIO_CLOCK}]

			
create_generated_clock [get_ports {PLL1705_AUDIO_CLOCK}] \
		-add \
		-name PLL1705_AUDIO_CLOCK_SD \
		-source [get_ports {RECEIVER_PCLK_PLL}] \
		-divide_by 2 \
		-duty_cycle 50 \
		-master_clock [get_clocks {RECEIVER_PCLK_PLL_SD}]			
		
		# lrclk
create_generated_clock [get_pins {IngressVideo_inst|i2s_clk_gen_cuz_inst|FSYNCH|regout}] \
		-add \
		-name lrclk_SD \
		-source [get_ports {PLL1705_AUDIO_CLOCK}] \
		-divide_by 256 \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_SD}]

		# sclk
create_generated_clock [get_pins {IngressVideo_inst|i2s_clk_gen_cuz_inst|SCLK|regout}] \
		-add \
		-name sclk_SD \
		-divide_by 4 \
		-source [get_ports {PLL1705_AUDIO_CLOCK}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_SD}]

##### end of audio clocks #######
		
				
set_clock_groups \
	-exclusive \
	-group [get_clocks {RECEIVER_PCLK_PLL_3G lrclk_3G sclk_3G PLL1705_AUDIO_CLOCK_3G}] \
	-group [get_clocks {RECEIVER_PCLK_PLL_SD lrclk_SD sclk_SD PLL1705_AUDIO_CLOCK_SD}]

set_false_path -from [get_clocks {RECEIVER_PCLK_PLL_3G}] \
					-to [get_registers {IngressVideo:IngressVideo_inst|sd_demux:sd_demux_inst|group_detector*}]
					
set_false_path -from [get_clocks {RECEIVER_PCLK_PLL_3G}] \
					-to [get_registers {IngressVideo:IngressVideo_inst|sd_demux*}]
					
#set_false_path -from [get_clocks {lrclk_3G}] \
					-to [get_registers {par_sel_1of8*}]