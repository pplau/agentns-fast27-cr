 set terminal pdfcairo font "Gill Sans,10" linewidth 1 size 3.2in,1.6in dashed
set output "app.pdf"        #output format
set multiplot layout 1,2

#set border 3 # Remove border on top and right.  These
#set xtics nomirror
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

unset title
set origin 0.0, 0
set size 0.56,0.75
set key at 6.15, 4.5 font ",10" spacing 0.9 samplen 2 invert 

# maxrows 1 width -6.5
set xtics offset 0, 0 font ",8"
set xtics rotate by 25right
set ylabel "Time (100s)" offset 1.5,1 font ",10"
set yrange [0:5]
set ytics 1
set format y "%2.0f"

plot 'email.dat' using  ($4/100):xtic(1) ls 4 t 'LLM' fs pattern 6, \
                       '' using ($2/100):xtic(1) ls 1 t 'C/R' fs pattern 3, \
                       '' using ($3/100):xtic(1) ls 3 t 'Execute' fs pattern 3, \




set origin 0, 0.66
set size 0.56, 0.38
set title "(a) OpenClaw/Email" offset -1, -0.7 font ",10" 
set key at 6.5, 10 font ",10" spacing 0.9 samplen 2 invert 
unset key
# maxrows 1 width -6.5
set xtics offset 0, 0 font ",8"
set xtics rotate by 25right
unset xtic
set ylabel "  " offset 1.5,-0.5 font ",10"
set yrange [6:10]
set ytics 2


plot 'email.dat' using ($4/100):xtic(1) ls 4 t 'LLM' fs pattern 6, \
                       '' using ($2/100):xtic(1) ls 1 t 'C/R' fs pattern 3, \
                       '' using ($3/100):xtic(1) ls 3 t 'Execute' fs pattern 3, \


unset title
set origin 0.48, 0
set size 0.56,0.75
set key at 6.5, 10 font ",10" spacing 0.9 samplen 2 invert 
unset key
# maxrows 1 width -6.5
set xtics offset 0, 0 font ",8"
set xtics rotate by 25right
unset ylabel
set yrange [0:8]
set ytics 2

plot 'mysql.dat' using ($4/100):xtic(1) ls 4 t 'LLM' fs pattern 6, \
                       '' using ($3/100):xtic(1) ls 3 t 'Execute' fs pattern 3, \
                       '' using ($2/100):xtic(1) ls 1 t 'C/R' fs pattern 3, \


set origin 0.48, 0.66
set size 0.56, 0.38
set title "(b) Claude Code/PGSQL Tuning" offset -1, -0.7 font ",10" 
#set key at 5.7, 30 font ",10" spacing 0.9 samplen 2 invert
set yrange [10:30]
set ytics 10
unset ylabel
unset xtic

plot 'mysql.dat' using ($4/100):xtic(1) ls 4 t 'LLM' fs pattern 6, \
                       '' using ($3/100):xtic(1) ls 3 t 'Execute' fs pattern 3, \
                       '' using ($2/100):xtic(1) ls 1 t 'C/R' fs pattern 3, \


