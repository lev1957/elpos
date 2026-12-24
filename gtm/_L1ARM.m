%L1ARM(VV) ; [ 16.10.08 13:39 ] [ 22.04.08 10:51 ] [ 17.04.08 12:42 ] [
 N TM S TM=$P($H,",",2)
 ;;U 0 W "TM="_TM_" %STARTVV="_%STARTVV,! H 2
 I TM-$G(%STARTVV)>1 Q 1
 I TM-$G(%STARTVV)=1,$L($G(VV))<8 Q 1
 Q 0
