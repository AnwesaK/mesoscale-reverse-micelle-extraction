### Start multiplot (2x2 layout)
#set title "Free energy due to volume term: a function of N_{el} and N_w"
#set title "Free energy due to volume term: a function of N_{el} and N_w"
set term postscript enhanced color
set key font ",20"
#set terminal postscript eps enhanced color font 'Helvetica,10'size 640,480
set output "tot_ener_comb.eps"
#replot
#unset multiplot
#pause -1 "Hit any key to continue"
#set title "Free energy of an aggregate: a function of N_{el} and N_w for different p_0 values"
set multiplot layout 3,2
set lmargin 3
set rmargin 3 
set bmargin 3 
set tmargin 8 
set key inside
#set multiplot margins 0.1,0.98,0.1,0.98
#set spacing 0.08, 0.08
#set multiplot layout 2,2 rowsfirst
###---Graph 1
set tics font ", 10"
set view map
set size 0.50,0.36
#set origin 0.1,0.1
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" textcolor lt 1
#set xlabel "N_{water}" textcolor lt 1
unset xlabel
set zrange [-30:30]
set nokey
set title "m_{ext} = 0.5m"font "Times-Roman,12"
#set title "Free energy of an aggregate: a function of N_{el} and N_w"
#set label 1 '(a)' at graph 0.92,0.9 font ',12'
set label 1 '(a)' at 8, 1.8  front nopoint tc def
splot 'gmic_0.5.dat' u 1:2:3 with pm3d
###---Graph 2 
set view map
set size 0.50,0.36
#set origin 0.5,0.5
set style line 1 lt 1
set style line 2 lt 3
#set ylabel "N_{electrolyte}" textcolor lt 1
#set xlabel "N_{water}" textcolor lt 1
unset xlabel
unset ylabel
set zrange [-30:30]
#set pm3d interpolate 0,0
set nokey
set title "m_{ext} = 0.5m" font "Times-Roman,12"
#set title "Free energy of an aggregate: a function of N_{el} and N_w"
set label 1 '(d)' at 8, 1.8  front nopoint tc def
#set label 1 '(d)' at graph 0.92,0.9 font ',12'
splot 'gmic_0.5_h.dat' u 1:2:3 with pm3d
###---Graph 3 
set view map
set size 0.50,0.36
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" textcolor lt 1
set xlabel "N_{water}" textcolor lt 1
unset xlabel
#unset ylabel
#set pm3d interpolate 0,0
set zrange [-30:30]
set nokey
set title "m_{ext} = 3m" font "Times-Roman,12"
#set title "Free energy of an aggregate: a function of N_{el} and N_w"
set label 1 '(b)' at 8, 1.8  front nopoint tc def
#set label 1 '(b)' at graph 0.92,0.9 font ',12'
splot 'gmic_3.dat' u 1:2:3 with pm3d
###---Graph 4 
set view map
set size 0.50,0.36
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" textcolor lt 1
set xlabel "N_{water}" textcolor lt 1
unset xlabel
unset ylabel
#set pm3d interpolate 0,0
set zrange [-30:30]
set nokey
set title "m_{ext} = 3m" font "Times-Roman, 12"
#set title "Free energy of an aggregate: a function of N_{el} and N_w"
set label 1 '(e)' at 8, 1.8  front nopoint tc def
#set label 1 '(e)' at graph 0.92,0.9 font ',12'
splot 'gmic_3_h.dat' u 1:2:3 with pm3d
###---Graph 5 
set view map
set size 0.50,0.36
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" textcolor lt 1
set xlabel "N_{water}" textcolor lt 1
#unset xlabel
#unset ylabel
#set pm3d interpolate 0,0
set zrange [-30:30]
set nokey
set title "m_{ext} = 10m" font "Times-Roman,12"
#set title "The effect of packing parameter as a function of N_{el} and N_w"
set label 1 '(c)' at 8, 1.8  front nopoint tc def
#set label 1 '(c)' at graph 0.92,0.9 font ',12'
splot 'gmic_10.dat' u 1:2:3 with pm3d
###---Graph 6 
set view map
set size 0.50,0.36
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" textcolor lt 1
set xlabel "N_{water}" textcolor lt 1
#unset xlabel
unset ylabel
#set pm3d interpolate 0,0
set zrange [-30:30]
set nokey
set title "m_{ext} = 10m" font "Times-Roman,12"
#set title "Free energy of an aggregate: a function of N_{el} and N_w"
set label 1 '(f)' at 8, 1.8  front nopoint tc def
#set label 1 '(f)' at graph 0.92,0.9 font ',12'
splot 'gmic_10_h.dat' u 1:2:3 with pm3d
unset multiplot
### End multiplot
#replot
#pause -1 "Hit any key to continue"
