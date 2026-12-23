set terminal pdf font "Gill Sans,12" linewidth 1 size 3.2in,1.6in dashed
set output "micro-meta.pdf"        #output format
set multiplot #layout 1,3

set termopt enhanced
#set tmargin at screen 0.8

#set grid    # Enable if you want grid lines
#set border 3 # Remove border on top and right.  These
#set xtics nomirror
set ytics nomirror

set style line 1 lt 1 lc rgb "#800020" lw 2 pt 2 ps 0.7 #red       EXT4
set style line 2 lt 1 lc rgb "#F25900" lw 2 pt 1 ps 0.7 #orange    EXT4-DAX
set style line 3 lt 1 lc rgb "#228B22" lw 2 pt 6 ps 0.7  #green    NOVA
set style line 4 lt 1 lc rgb "yellow4" lw 2 pt 4 ps 0.7 #blue      FLAC
set style line 5 lt 1 lc rgb "#483D8B" lw 2 pt 8 ps 0.7 #da ext-miss
set style line 6 lt 1 lc rgb "dark-salmon" lw 2 pt 3 ps 0.7  #green flac-miss
set style line 7 lt 1 lc rgb "dark-violet" lw 2 pt 10 ps 0.7 #red      ctfs
set style line 8 lt 1 lc rgb "steelblue" lw 2 pt 12 ps 0.7 #red      split
#set style line 8 lt 2 lc rgb "#4A304B" lw 2 pt 9 ps 0.7 #red      split

set style data histogram
set style histogram cluster gap 2.2                #set histogram
set boxwidth 0.95 relative


#set title "(e) Meta Operations" offset 0,-1
#set origin 0.52, 0
#set size 0.5,0.58
#set key horizontal spacing 1.2  sample 2 at -6.2,110 maxcols 1 font ",10"
#set ylabel "Normalized Bandwidth" offset 1.5,0 font ",10"
#set yrange [0:400]
#set ytics 100
unset xlabel
set xrange [-0.8:4.7]


unset title
set origin 0.0, 0
set size 1,0.63
set key  spacing 1.2  sample 2 at 5,335 maxrows 2 width -2.3 font ",10"
set ylabel "Normalized Bandwidth" offset 1.5,1.2 font ",10"
set yrange [0:150]
set ytics 50

plot 'meta.dat' using ($2/1):xtic(1)    ls 3 t 'EXT4'  fs pattern 6, \
                       '' using ($6/1):xtic(1)  ls 2 t "Btrfs"  fs pattern 8, \
                       '' using ($5/1):xtic(1)  ls 7 t 'DeltaFS' fs pattern 5, \
		       '' using ($3/1):xtic(1) ls 4 t 'BranchFS'  fs pattern 7, \
                       '' using ($8/1):xtic(1)  ls 1 t 'YoloFS'  fs pattern 1, \
		       '' using ($4/1):xtic(1)  ls 6 t 'ContextFS'  fs pattern 4, \
                       '' using ($7/1):xtic(1)  ls 5 t 'AgentNS'  fs pattern 3, \


#set title "(e) Meta Operations" offset 0,-1
set origin 0.0, 0.54
set size 1,0.33
set key horizontal  spacing 1.2  sample 2 at 5,500 maxcols 2 #width -2.3
unset key
set ylabel " " offset 1.5,0 font ",10"
set yrange [300:400]
set ytics 50
unset xtic

plot 'meta-yolo.dat' using ($2/1):xtic(1)    ls 3 notitle '      '  fs pattern 6, \
                       '' using ($6/1):xtic(1)  ls 2 notitle "         "  fs pattern 8, \
                       '' using ($5/1):xtic(1)  ls 7 t 'DeltaFS' fs pattern 5, \
		       '' using ($3/1):xtic(1) ls 4 t 'BranchFS'  fs pattern 7, \
                       '' using ($8/1):xtic(1)  ls 1 notitle '      '  fs pattern 1, \
		       '' using ($4/1):xtic(1)  ls 6 t 'ContextFS'  fs pattern 4, \
                       '' using ($7/1):xtic(1)  ls 5 notitle        fs pattern 3, \







