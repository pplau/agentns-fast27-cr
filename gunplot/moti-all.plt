set terminal pdfcairo font "Gill Sans,10" linewidth 1 size 3.2in,4.5in dashed
set output "moti.pdf"        #output format
set multiplot layout 3,2

set border 3 # Remove border on top and right.  These
set xtics nomirror
set ytics nomirror

set style data histogram
set style histogram rowstacked gap 20
set boxwidth 0.4
set style fill solid border -1

set style line 1 lt 1 lc rgb "#B00000" lw 2 pt 2 ps 0.5 #red
set style line 2 lt 1 lc rgb "#228B22" lw 2 pt 6 ps 0.5 #green
set style line 3 lt 1 lc rgb "#483D8B" lw 2 pt 4 ps 0.5 #blue
set style line 4 lt 1 lc rgb "#F25900" lw 2 pt 8 ps 0.5 #orange
set style line 5 lt 1 lc rgb "#9400d3" lw 2 pt 9 ps 0.5 #magenta
set style line 6 lt 1 lc rgb "#72490d" lw 2 pt 9 ps 0.5 #darkorange

set origin 0, 0.666
set size 0.6, 0.333
set title "(a) N=8" offset 0, -1
set key at 3.7, 80 font ",10" spacing 0.9 samplen 2 invert 
# maxrows 1 width -6.5
set xtics offset 0, 0 font ",8"
set xtics rotate by 20right
#set xrange [0:8]
#set xtics ("Native" 1, "LLM-Precog" 3, "BranchFS" 5, "Btrfs" 7)

#set ylabel "Time (s)" offset 1.5,-0.5 font ",10"
set ytics 20
plot 'moti.dat' using ($2/1):xtic(1) ls 2 t 'Write' fs pattern 6, \
                       '' using ($3/1):xtic(1) ls 1 t 'C/R' fs pattern 1, \



set origin 0.48, 0.666
set size 0.6, 0.333
set title "(b) N=64" offset 0, -1
set key at 3.7, 12 font ",10" spacing 0.9 samplen 2
#set key at 2.2, 180  font ",10" spacing 0.9 samplen 2 
set yrange [0:12]
set ytics 2
unset ylabel
plot 'moti.dat' using ($4/1):xtic(1) ls 2 t 'Write' fs pattern 6, \
                       '' using ($5/1):xtic(1) ls 1 t 'C/R' fs pattern 1, \


set origin 0, 0.333
set size 0.6, 0.333
set title "(b) N=128" offset 0, -1
set key at 3.7, 6 font ",10" spacing 0.9 samplen 2
#set key at 2.2, 180  font ",10" spacing 0.9 samplen 2 
set yrange [0:6]
set ytics 1
unset ylabel
plot 'moti.dat' using ($6/1):xtic(1) ls 2 t 'Write' fs pattern 6, \
                       '' using ($7/1):xtic(1) ls 1 t 'C/R' fs pattern 1, \

set origin 0.48, 0.333
set size 0.6, 0.333
set title "(b) N=256" offset 0, -1
set key at 3.7, 4 font ",10" spacing 0.9 samplen 2
#set key at 2.2, 180  font ",10" spacing 0.9 samplen 2 
set yrange [0:4]
set ytics 1
unset ylabel
plot 'moti.dat' using ($8/1):xtic(1) ls 2 t 'Write' fs pattern 6, \
                       '' using ($9/1):xtic(1) ls 1 t 'C/R' fs pattern 1, \


set origin 0, 0
set size 0.6, 0.333
set title "(b) N=512" offset 0, -1
set key at 3.7, 2 font ",10" spacing 0.9 samplen 2
#set key at 2.2, 180  font ",10" spacing 0.9 samplen 2 
set yrange [0:2]
set ytics 0.4
unset ylabel
plot 'moti.dat' using ($10/1):xtic(1) ls 2 t 'Write' fs pattern 6, \
                       '' using ($11/1):xtic(1) ls 1 t 'C/R' fs pattern 1, \





