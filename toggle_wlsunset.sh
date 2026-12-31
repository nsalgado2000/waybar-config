#!/bin/bash
if pgrep -x "wlsunset" > /dev/null
then
    pkill wlsunset
else
    wlsunset -T 3001 -t 3000 &
fi
