#!/bin/sh
set -eu

# Install dhcpcd for manual use only.
rm -f -- "${1:?missing target directory}/etc/init.d/S41dhcpcd"
