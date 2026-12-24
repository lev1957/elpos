%L1JRST ; [ 09.05.06 06:53 ] [ 27.04.06 14:52 ] [ 20.11.05 16:45 ]
 I $V("JNLACTIVE","DEFAULT")=1 D
 .Q:$$^%L1ZOS(10,$$^%L1ENVAR("gtm_dist")_"/mumps.mjl")'<0
 .ZSY "mupip SET -JOURNAL=ENABLE,BEFORE_IMAGES -FILE $gtm_dist/mumps.dat"
 Q
TV Q:$$^%L1ZOS(10,$$^%L1ENVAR("gtm_dist")_"/mumps.mjl")'<0
 ZSY "mupip SET -JOURNAL=ENABLE,BEFORE_IMAGES -FILE $gtm_dist/mumps.dat"
 Q
DIS ;
 ZSY "mupip SET -JOURNAL=DISABLE -FILE $gtm_dist/mumps.dat"
 Q
