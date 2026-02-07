#!/bin/sh

# Check if any argument contains --config
has_config=0
for arg in "$@"; do
	case $arg in
		--config*)
			has_config=1
			;;
	esac
done

if [ $has_config -eq 0 ]; then
	# No --config given, use default config and build
	if [ ! -f .config ]; then
		cp configs/config.lenovo_x201_all_debug_option_table_bt_on_wifi
	fi
fi

make olddefconfig
make -j3
