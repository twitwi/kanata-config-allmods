#/bin/bash

#wl-kbptr -p -o modes=floating,click -o mode_floating.source=detect

killall wl-kbptr

#set -- $(wl-kbptr -p -o modes=split | tr 'x+' '  ')
set -- $(wl-kbptr -p -o modes=tile,split | tr 'x+' '  ')

if [ "$#" -gt 3 ] ; then
    w=$1
    h=$2
    l=$3
    t=$4

    x=$(( $l + $w / 2 ))
    y=$(( $t + $h / 2 ))
    #echo $x $y 
    ydotool mousemove -a -x 0 -y 0
    ydotool mousemove -x $x -y $y
    ydotool click 0xC0
fi

