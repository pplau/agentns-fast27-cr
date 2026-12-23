set terminal pdfcairo font "Gill Sans,12" linewidth 1 size 3.2in,1.6in dashed
set output "cr_re.pdf"        #output format
set multiplot layout 1,2
set termopt enhanced
set tmargin at screen 0.65

set border 3 # Remove border on top and right.  These
set xtics nomirror
set ytics nomirror

set style line 1 lt 2 lc rgb "#800020" lw 2 pt 2 ps 0.7 #red       EXT4
set style line 2 lt 4 lc rgb "#F25900" lw 2 pt 1 ps 0.7 #orange    EXT4-DAX
set style line 3 lt 4 lc rgb "#228B22" lw 2 pt 6 ps 0.7  #green    NOVA
set style line 4 lt 2 lc rgb "yellow4" lw 2 pt 4 ps 0.7 #blue      FLAC
set style line 5 lt 1 lc rgb "#483D8B" lw 2 pt 8 ps 0.7 #da ext-miss
set style line 6 lt 2 lc rgb "dark-salmon" lw 2 pt 3 ps 0.7  #green flac-miss
set style line 7 lt 2 lc rgb "dark-violet" lw 2 pt 10 ps 0.7 #red      ctfs
set style line 8 lt 1 lc rgb "steelblue" lw 2 pt 12 ps 0.7 #red      split
#set style line 8 lt 2 lc rgb "#4A304B" lw 2 pt 9 ps 0.7 #red      split

set title "(a) Checkpoint" offset 0, -0.2
#set origin 0, 0
set size 0.56,0.8
set xlabel "Checkpoint Size" offset 0,0.5 font ",10"
set key  samplen 1.5 width -6 at graph 1.65, graph 1.75 font ",10" maxrows 2
unset key
set logscale y
set yrange [0.01:10000]
set ytics 100
#set ytics (0.01, 0.1, 1, 10, 100, 2000)
#set format y "10^{%L}"       
set ylabel "Time (ms)" offset 1.5,-0.5 font ", 10"
plot 'chpt.dat' using ($2/1):xtic(1) with lp    ls 3 t '    Precopy' , \
                       '' using ($8/1):xtic(1) with lp ls 5 t '     AgentNS' , \
                       '' using ($5/1):xtic(1) with lp ls 2 t "       Btrfs" , \
                       '' using ($6/1):xtic(1) with lp ls 7 t '     DeltaFS', \
		       '' using ($3/1):xtic(1) with lp ls 4 t '   BranchFS' , \
                       '' using ($7/1):xtic(1) with lp ls 1 t '    YoloFS' , \
		       '' using ($4/1):xtic(1) with lp ls 6 notitle '   ContextFS' , \




set title "(b) Restoration" offset 0, -0.2
set origin 0.465, 0
set size 0.565,0.8
set key  samplen  1.5 width -2.5  at graph 1.2, graph 1.75 font ",10"   maxrow 2
#set arrow 106 from graph 0.4, graph 1.6 to graph 1, graph 1.465 nohead ls 8 
#set label 105 "ContextFS"    at graph 0.36, graph 1.665 font ",10" 
#set label 106 "AgentNS/Preview"    at graph 0.06, graph 1.465 font ",10" 
unset ylabel
#set yrange [0:8]
#set ytics 2

plot 'restore.dat' using ($2/1):xtic(1) with lp ls 3 t 'Precopy' , \
                '' using ($5/1):xtic(1) with lp ls 2 t "Btrfs" , \
                '' using ($6/1):xtic(1) with lp ls 7 t 'DeltaFS', \
	        '' using ($3/1):xtic(1) with lp ls 4 t 'BranchFS' , \
                '' using ($7/1):xtic(1) with lp ls 1 t 'YoloFS' , \
	        '' using ($4/1):xtic(1) with lp ls 6 t 'ContextFS' , \
                '' using ($8/1):xtic(1) with lp ls 5 t 'AgentNS' , \
                '' using ($9/1):xtic(1) with lp ls 8 t 'No-Preview' , \


# NaN with lp ls 3 t 'AgentNS/preview', \




