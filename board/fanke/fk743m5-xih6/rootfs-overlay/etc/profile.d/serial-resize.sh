if [ -t 0 ] && [ -t 1 ] && [ -t 2 ] && [ "$(tty)" = /dev/ttySTM0 ]; then
	resize || echo "Could not detect serial terminal size." >&2
fi
