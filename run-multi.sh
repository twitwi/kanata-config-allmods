#!/bin/bash

trap "trap - SIGTERM && kill -- -$$" SIGINT SIGTERM EXIT

# start two kanata, as some keyboards (SPLIT70) need base layout remapping
# kanata cannot do this conditionally
# kanata-companion can thus connect to a single server (this bash script)
(
    cd ~/shared/ergonomics/kanata-config-allmods
    cat kanata.kbd | sed 's@linux-dev-names-exclude@linux-dev-names-include@g' > ,,alternative.kbd
    DEV=SPLIT70 kanata --port 42222 -n -c ,,alternative.kbd &
    kanata --port 42221 -n &
    sleep .25
)

{
    nc localhost 42221 &
    nc localhost 42222 &
} | while true ; do
    sleep 0.5
    nc -l -p 42041
done

