set terminal pdf font "Gill Sans,12" linewidth 1 size 7.2in,3.2in dashed
set output "micro.pdf"        #output format
set multiplot #layout 1,3

set termopt enhanced
#set tmargin at screen 0.78

#set grid    # Enable if you want grid lines
#set border 3 # Remove border on top and right.  These
#set xtics nomirror
set ytics nomirror

set style line 1 lt 1 lc rgb "#800020" lw 2 pt 2 ps 0.7 #red       EXT4
set style line 2 lt 4 lc rgb "#F25900" lw 2 pt 1 ps 0.7 #orange    EXT4-DAX
set style line 3 lt 4 lc rgb "#228B22" lw 2 pt 6 ps 0.7  #green    NOVA
set style line 4 lt 1 lc rgb "#483D8B" lw 2 pt 4 ps 0.7 #blue      FLAC
set style line 5 lt 5 lc rgb "steelblue" lw 2 pt 8 ps 0.7 #da ext-miss
set style line 6 lt 5 lc rgb "dark-salmon" lw 2 pt 3 ps 0.7  #green flac-miss
set style line 7 lt 2 lc rgb "dark-violet" lw 2 pt 10 ps 0.7 #red      ctfs
set style line 8 lt 2 lc rgb "yellow4" lw 2 pt 12 ps 0.7 #red      split
set style line 8 lt 2 lc rgb "#4A304B" lw 2 pt 9 ps 0.7 #red      split

# first row for write

set title "(a) Sequential Write " offset 0,-1
set origin 0, 0.54
set size 0.36,0.48

#set key width -10 samplen 1.5 box at 32, 15 maxrows 1
set key horizontal samplen 2 spacing 1.2 at 4.3, -6 maxrows 1 reverse right width -2.5
#unset key
set yrange [0:12]
set ytics 2
set ylabel "Bandwidth (GB/s)" offset 1.5,0 font ",10"
set xlabel offset 0, 0.5
set xlabel "I/O Size"

plot 'micro-seq-w.dat' using ($2/1000):xtic(1) with lp    ls 3 t '    EXT4' , \
                       '' using ($7/1000):xtic(1) with lp ls 5 t '     AgentNS' , \
                       '' using ($6/1000):xtic(1) with lp ls 2 t "       Btrfs" , \
                       '' using ($5/1000):xtic(1) with lp ls 7 t '     DeltaFS', \
		       '' using ($3/1000):xtic(1) with lp ls 4 t '   BranchFS' , \
                       '' using ($9/1000):xtic(1) with lp ls 1 t '    YoloFS' , \
		       '' using ($4/1000):xtic(1) with lp ls 6 t '   ContextFS' , \
                       '' using ($8/1000):xtic(1) with lp ls 8 t 'AgentNS\Pipeline', \



set title "(b) Random Write" offset 0,-1
set origin 0.33, 0.54
set size 0.36,0.48

unset key
unset ylabel
set yrange [0:8]
set ytics 2

plot 'micro-ran-w.dat' using ($2/1000):xtic(1) with lp    ls 3 t '    EXT4' , \
		       '' using ($3/1000):xtic(1) with lp ls 4 t '   BranchFS' , \
		       '' using ($4/1000):xtic(1) with lp ls 6 t '   ContextFS' , \
                       '' using ($5/1000):xtic(1) with lp ls 7 t '     DeltaFS', \
                       '' using ($6/1000):xtic(1) with lp ls 2 t "       Btrfs" , \
                       '' using ($7/1000):xtic(1) with lp ls 5 t '     AgentNS' , \
                       '' using ($8/1000):xtic(1) with lp ls 8 t 'AgentNS\Pipeline', \
                       '' using ($9/1000):xtic(1) with lp ls 1 t '    YoloFS' , \



set title "(c) Sequential Read" offset 0,-1
set origin 0.65, 0.54
set size 0.36,0.48

unset key
set yrange [0:12]
set ytics 2

plot 'micro-ran-r.dat' using ($2/1000):xtic(1) with lp    ls 3 t '    EXT4' , \
		       '' using ($3/1000):xtic(1) with lp ls 4 t '   BranchFS' , \
		       '' using ($4/1000):xtic(1) with lp ls 6 t '   ContextFS' , \
                       '' using ($5/1000):xtic(1) with lp ls 7 t '     DeltaFS', \
                       '' using ($6/1000):xtic(1) with lp ls 2 t "       Btrfs" , \
                       '' using ($7/1000):xtic(1) with lp ls 5 t '     AgentNS' , \
                       '' using ($8/1000):xtic(1) with lp ls 1 t '    YoloFS' , \



set title "(d) Random Read" offset 0,-1
set origin 0.18, 0
set size 0.34,0.58

unset key
set yrange [0:12]
set ytics 2

plot 'micro-seq-r.dat' using ($2/1000):xtic(1) with lp    ls 3 t '    EXT4' , \
		       '' using ($3/1000):xtic(1) with lp ls 4 t '   BranchFS' , \
		       '' using ($4/1000):xtic(1) with lp ls 6 t '   ContextFS' , \
                       '' using ($5/1000):xtic(1) with lp ls 7 t '     DeltaFS', \
                       '' using ($6/1000):xtic(1) with lp ls 2 t "       Btrfs" , \
                       '' using ($7/1000):xtic(1) with lp ls 5 t '     AgentNS' , \
                       '' using ($8/1000):xtic(1) with lp ls 1 t '    YoloFS' , \


set style data histogram
set style histogram cluster gap 2.2                #set histogram
set boxwidth 0.95 relative


#set title "(e) Meta Operations" offset 0,-1
#set origin 0.52, 0
#set size 0.5,0.58
#set key horizontal spacing 1.2  sample 2 at -6.2,110 maxcols 1
#set ylabel "Normalized Bandwidth" offset 1.5,0 font ",10"
#set yrange [0:400]
#set ytics 100
unset xlabel
set xrange [-0.8:4.7]


unset title
set origin 0.52, 0
set size 0.5,0.4
set key horizontal spacing 1.2  sample 2 at -6.6,230 maxcols 1
set ylabel "Normalized Bandwidth" offset 1.5,2 font ",10"
set yrange [0:150]
set ytics 50

plot 'meta.dat' using ($2/1):xtic(1)    ls 3 t '      '  fs pattern 6, \
                       '' using ($7/1):xtic(1)  ls 5 t '       '  fs pattern 2, \
                       '' using ($6/1):xtic(1)  ls 2 t "         "  fs pattern 8, \
                       '' using ($5/1):xtic(1)  ls 7 t '       ' fs pattern 5, \
		       '' using ($3/1):xtic(1) ls 4 t '     '  fs pattern 7, \
                       '' using ($8/1):xtic(1)  ls 1 t '      '  fs pattern 1, \
		       '' using ($4/1):xtic(1)  ls 6 t '     '  fs pattern 4, \


set title "(e) Meta Operations" offset 0,-1
set origin 0.52, 0.35
set size 0.5,0.23
unset key
set ylabel " " offset 1.5,0 font ",10"
set yrange [300:400]
set ytics 50
unset xtic

plot 'meta-yolo.dat' using ($2/1):xtic(1)    ls 3 t '      '  fs pattern 6, \
                       '' using ($7/1):xtic(1)  ls 5 t '       '  fs pattern 2, \
                       '' using ($6/1):xtic(1)  ls 2 t "         "  fs pattern 8, \
                       '' using ($5/1):xtic(1)  ls 7 t '       ' fs pattern 5, \
		       '' using ($3/1):xtic(1) ls 4 t '     '  fs pattern 7, \
                       '' using ($8/1):xtic(1)  ls 1 t '      '  fs pattern 1, \
		       '' using ($4/1):xtic(1)  ls 6 t '     '  fs pattern 4, \









