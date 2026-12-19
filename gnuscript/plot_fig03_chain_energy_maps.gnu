#Author: Anwesa Karmakar, CEA, Marcoule
### Start multiplot 
set term postscript enhanced color
set key font ",20"
set output "chain_new4.eps"

# set margin
if (!exists("MP_LEFT"))   MP_LEFT = .1
if (!exists("MP_RIGHT"))  MP_RIGHT = .85
if (!exists("MP_BOTTOM")) MP_BOTTOM = .1
if (!exists("MP_TOP"))    MP_TOP = .9
if (!exists("MP_GAP"))    MP_GAP = 0.12

set multiplot layout 3,2 columnsfirst title "{/:Bold=15 {/Symbol k}^* = 2.5                                                                                          p_0 = 4 }" \
              margins screen MP_LEFT, MP_RIGHT, MP_BOTTOM, MP_TOP spacing screen MP_GAP

set key inside

###---Graph 1

set tics font ", 10"
set view map
set size 0.50,0.40
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" 
unset xlabel
set zrange [0:5]
set cbrange [0:5]
set cbtics 1 
#set ztics (0,6,12,18,24,30)
set nokey
#set title "p_0 = 3"font "Times-Roman,12"
#set label 1 '(a)' at 8, 1.8  front nopoint tc def
splot 'chain_p3.dat' u 1:2:3 with pm3d


####----new graph 2

set view map
set size 0.50,0.40
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" 
set xlabel "N_{water}" 
unset xlabel
set zrange [0:0.3]
set cbrange [0:0.3]
set cbtics 0.05
#set cbrange [0:1.8]
#set ztics (0,0.3,0.6,1.2,1.5,1.8)
set nokey
#set title "p_0 = 4" font "Times-Roman,12"
#set label 1 '(b)' at 8, 1.8  front nopoint tc def
splot 'chain_p4.1.dat' u 1:2:3 with pm3d


####----new graph 3

set view map
set size 0.50,0.40
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" 
set xlabel "N_{water}"
set zrange [0:5]
set cbrange [0:5]
set cbtics 1
#set cbrange [0:30]
#set ztics (0,6,10,18,24,30)
set nokey
#set title "p_0 = 5" font "Times-Roman,12"
#set label 1 '(c)' at 8, 1.8  front nopoint tc def
splot 'chain_p5.dat' u 1:2:3 with pm3d


###--- new Graph 4 

set view map
set size 0.50,0.40
set style line 1 lt 1
set style line 2 lt 3
unset xlabel
unset ylabel
set zrange [0:0.5]
set cbrange [0:0.5]

set cbtics 0.1
set nokey
#set title "{/Symbol k}^* = 2" font "Times-Roman,12"
#set label 1 '(d)' at 8, 1.8  front nopoint tc def
splot 'chain_k2.dat' u 1:2:3 with pm3d


###---new Graph 5 

set view map
set size 0.50,0.40
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" 
set xlabel "N_{water}" 
unset xlabel
unset ylabel
set zrange [0:0.5]
set cbrange [0:0.5]

set cbtics 0.1
set nokey
#set title "{/Symbol k}^* = 3 " font "Times-Roman, 12"
#set label 1 '(e)' at 8, 1.8  front nopoint tc def
splot 'chain_k3.dat' u 1:2:3 with pm3d


###--- new Graph 6 

set view map
set size 0.50,0.40
set style line 1 lt 1
set style line 2 lt 3
set ylabel "N_{electrolyte}" 
set xlabel "N_{water}" 
unset ylabel
set zrange [0:0.5]
set cbrange [0:0.5]
set cbtics 0.1

set nokey
#set title "{/Symbol k}^* = 4" font "Times-Roman,12"
#set label 1 '(f)' at 8, 1.8  front nopoint tc def
splot 'chain_k4.dat' u 1:2:3 with pm3d

unset multiplot
