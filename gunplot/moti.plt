set terminal pdfcairo font "Gill Sans,10" linewidth 1 size 3.2in,1.43in dashed
set output "moti.pdf"        #output format
set multiplot layout 1,2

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

set origin 0, -0.02
set size 0.6, 1
set title "(a) 64MB checkpoint interval" offset -3, -0 font ",10"
set key at 1.7, 14 font ",10" spacing 0.9 samplen 2 invert 
# maxrows 1 width -6.5
set xtics offset 0, 0 font ",8"
set xtics rotate by 20right
set ylabel "Time (s)" offset 1.5,-0.5 font ",10"
set yrange [0:14]
set ytics 2

plot 'moti.dat' using ($4/1):xtic(1) ls 3 t 'Write' fs pattern 3, \
                       '' using ($5/1):xtic(1) ls 1 t 'C/R' fs pattern 3, \



set origin 0.48, -0.02
set size 0.6, 1
set title "(b) 512MB checkpoint interval" offset -3, 0
set key at 1.7, 2.5 font ",10" spacing 0.9 samplen 2 invert 
unset key
set yrange [0:2.5]
set ytics 0.5
unset ylabel
plot 'moti.dat' using ($10/1):xtic(1) ls 3 t 'Write' fs pattern 3, \
                       '' using ($11/1):xtic(1) ls 1 t 'C/R' fs pattern 3, \


