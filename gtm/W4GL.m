W4GL(GL,JBB) ; [ 04.06.26 06:14 ] [ 05.12.21 09:06 ] [ 14.02.21 05:28 ] 
 I GL["$$^W3MAIN" Q $S($E(GL)="^":GL,1:"^"_GL)
 I $E(GL,1,2)="^|" Q GL
 I $E(GL,1,2)="^[" Q GL
 S:$E(GL)="^" GL=$E(GL,2,200)
 I $G(JBB)="M" Q "^|"""_$$^W3MAIN_"""|"_GL
 I $G(JBB) N JB S JB=JBB
 N JB0 S JB0=+$G(JB) N JB S JB=$P(JB0,".")
 I '$G(JB) Q "^|"""_$$^W3MAIN_"""|"_GL
 N UCI S UCI=$$^%W1UCI(+JB)
 N MAIN S MAIN=$$^W3MAIN
 I $G(^[MAIN]P1PRM("MM"))'=1 G END
 ;
 N UCI S UCI=$$UCIMM(GL)
 ;
END Q "^|"""_UCI_"""|"_GL
 ;
 ;
UCIMM(GL)
 N NMGL S NMGL=GL
 I GL["|" S NMGL=$P(GL,"|",3)
 I GL["(" S NMGL=$P(GL,"(")
 N UCI S UCI=$$^W3MAIN
 ;
 G:NMGL="" EUCIMM
 N CURREST S CURREST=$$GETP^%W1PRM("CURREST") G:'CURREST EUCIMM
 ;
 I $D(^[UCI]W4MMGL(NMGL)) S UCI=$$TV^%W1UCI(CURREST)
EUCIMM Q UCI
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
