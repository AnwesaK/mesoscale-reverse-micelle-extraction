### Start multiplot (2x2 layout)
#set title "Free energy due to volume term: a function of N_{el} and N_w"
#set title "Free energy due to volume term: a function of N_{el} and N_w"
set term postscript enhanced color
set key font ",20"
#set terminal postscript eps enhanced color font 'Helvetica,10'
set output "tot_ener_low.eps"
#replot
#unset multiplot
#pause -1 "Hit any key to continue"
#set multiplot layout 3,2 title "Free energy due to polar term" font "Times-Roman, 14
#set multiplot layout 3,1 
if (!exists("MP_LEFT"))   MP_LEFT = .1
if (!exists("MP_RIGHT"))  MP_RIGHT = .85
if (!exists("MP_BOTTOM")) MP_BOTTOM = .1
if (!exists("MP_TOP"))    MP_TOP = .9
if (!exists("MP_GAP"))    MP_GAP = 0.12


set multiplot layout 3,2 columnsfirst title " "\
              margins screen MP_LEFT, MP_RIGHT, MP_BOTTOM, MP_TOP spacing screen MP_GAP

set key inside

#set multiplot margins 0.1,0.98,0.1,0.98
#set spacing 0.08, 0.08
#set multiplot layout 2,2 rowsfirst
###---Graph 1
set tics font ", 10"
set view map
set size 0.50,0.40
#set origin 0.1,0.1
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" 
#set xlabel "N_{water}" textcolor lt 1
unset xlabel
set zrange [-20:10]
set cbrange[-20:10] 
#set cbrange[-10:2] 
set nokey
set title "m_{ext} = 0.5 mol.kg^{-1}" font "Times-Roman,12"
set label 1 '(a)' at graph 0.1,0.9 font ',12'
splot 'gmic_0.5.dat' u 1:2:3 with pm3d
###---Graph 2 
set view map
set size 0.50,0.40
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" 
#unset xlabel
#unset ylabel
set zrange [-20:10]
set cbrange [-20:10]
#set cbrange[-10:2]
#set pm3d interpolate 0,0
set nokey
set title "m_{ext} = 3 mol.kg^{-1}" font "Times-Roman,12"
set label 1 '(b)' at graph 0.1,0.9 font ',12'
splot 'gmic_3.dat' u 1:2:3 with pm3d
###---Graph 3 
set view map
set size 0.50,0.40
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" 
set xlabel "N_{water}" 
#unset xlabel
#unset ylabel
#set pm3d interpolate 0,0
set zrange [-20:10]
set cbrange [-20:10]
#set cbrange[-10:2]
set nokey
set title "m_{ext} = 10 mol.kg^{-1}"font "Times-Roman,12"
set label 1 '(c)' at graph 0.1,0.9 font ',12'
splot 'gmic_10.dat' u 1:2:3 with pm3d
###---Graph 4 
unset multiplot
### End multiplot
#replot
#pause -1 "Hit any key to continue"
