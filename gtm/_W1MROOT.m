%W1MROOT() ;  [ 15.10.25 14:59 ] [ 08.09.25 10:00 ] [ 31.08.25 09:17 ] 
 N (JB)
 I '$G(JB) S JB=0
 S FLOU="/tmp/w1mpath"_+$H_"_"_JB
 S CMD="which mumps > "_FLOU
 S PATH=""
 ZSY CMD
 O FLOU:(READONLY:REWIND):2 
 U FLOU R PATH C FLOU
 ZSY "rm "_FLOU
 Q PATH
 
 
 
 
 
 
