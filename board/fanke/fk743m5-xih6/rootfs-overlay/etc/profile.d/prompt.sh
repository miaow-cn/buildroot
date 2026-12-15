# Hush sources /etc/profile before setting the interactive flag.
if [ ! -t 0 ] || [ ! -t 1 ]; then
	return
fi

if [ "${TERM:-dumb}" = dumb ] || [ -n "${NO_COLOR:-}" ]; then
	PS1='\u@\h:\w\$ '
elif [ "$(id -u)" -eq 0 ]; then
	PS1='\[\e[1;35m\]\u@\h:\w\[\e[0m\]\$ '
else
	PS1='\[\e[1;32m\]\u@\h:\w\[\e[0m\]\$ '
fi
