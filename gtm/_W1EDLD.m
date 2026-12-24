%W1EDLD ; [ 29.04.26 13:43 ] [ 28.04.26 17:20 ] [ 15.04.26 20:10 ] 
 N (JB,%ARG,%REM)
 ;
 S FILE=$$FUNC^%UCASE($G(%ARG("PROG")))
 S PROG=FILE
 I PROG["/" S PROG=$P(FILE,"/",$L(FILE,"/"))
 I PROG["." S PROG=$P(PROG,".")
 S PROG=$TR(PROG,"%","_")
 ;
 D PUT^%W1PRM("PROG",PROG)
 ;
 I FILE'[".m" S FILE=FILE_".m"
 I FILE'["/" S FILE=$ZDIR_FILE
 D ED(FILE)
 Q
 ;
 ;
ED(FFILE) ;
 D PUT^%W1PRM("PROGFILE",FFILE)
 ;
 N A S A=""
 I '$$EXIST^%L1ZOS(FFILE) G END
 ;
 c FFILE
 o FFILE:(readonly:record=4096:rewind)
 ;
 f  u FFILE r X  Q:$ZEOF  D
 .U 0 W X,!
REOF ;
 c FFILE
 ;
END ;
 Q
 
 
 
 
