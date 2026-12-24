W4TAG ; [ 09.03.15 12:56 ] [
 Q
 ;
DIV ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 Q
 ;
TBL(SP,PD,ID,WD,STYLE,DOP) ;
 W "<table dir="""_$$^%W1DIR_""" "
 W " cellspacing="""_SP_""" "
 I $G(PD)?1N.N W " cellpadding="""_PD_""" "
 I $G(WD) W " width="""_WD_"%"" "
 I $G(ID)'="" W " id="""_ID_""" "
 I $G(STYLE)'="" W " style="""_STYLE_""" "
 I $G(DOP)'="" W DOP
 W ">",!
 Q
