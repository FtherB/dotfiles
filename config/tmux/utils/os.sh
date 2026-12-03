#!/bin/bash

if [ `uname` = "Darwin" ]; then
    product_name="$(sw_vers -ProductName)"
    product_version="$(sw_vers -ProductVersion)"
    osv="${product_name} ${product_version}"
elif [ "$(expr substr $(uname -s) 1 5)" = 'Linux' ]; then
    osv=$( . /etc/os-release; printf '%s' "$PRETTY_NAME" )
else
    osv="Other"
fi

HST=$(uname -n)
hn=${HST%.local}

echo "$hn @ $osv"
