#!/bin/bash

if [ "$(expr substr $(uname -s) 1 5)" = 'Linux' ]; then
    osv="$(sed -n 's/^PRETTY_NAME="\?\(.*\)"\?\1/p' /etc/os-release)"
elif [ `uname` = "Darwin" ]; then
    product_name="$(sw_vers -ProductName)"
    product_version="$(sw_vers -ProductVersion)"
    osv="${product_name} ${product_version}"
else
    osv="Other"
fi

hn="$(hostname | sed 's/\.local$//')"

echo "$hn @ $osv"
