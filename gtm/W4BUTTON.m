W4BUTTON(ID,VL,PROC,STYLE,DOP,CLASS,PDN) ; [ 22.06.25 03:50 ] [ 19.06.25 19:35 ] [ 03.06.25 11:02 ] 
 W $$BTN(ID,VL,$G(PROC),$G(STYLE),$G(DOP),$G(CLASS),$G(PDN))
 Q
 ;
BTN(ID,VL,PROC,STYLE,DOP,CLASS,PDN)
  I $G(PDN)="" S PDN=$S($$^W4TABLET=1:1,$$1024^W4WDSCR:3,1:4)
  N WD S WD=$P($G(DOP),",",4)
  N VL1 S VL1=VL
  I VL["&#" S VL1=VL
  E  S VL1=$$^%W1DICT(VL)
  N ST
  S ST="<input type=""button"" id="""_ID_""" value="""_VL1_""" "
   N PADTOP S PADTOP=$$^W4KF(PDN+$$^W4TABLET-($$1024^W4WDSCR*2))
   I $G(STYLE)="" S STYLE="font-size:"_$$^W3FSZ(12)
   S STYLE=$G(STYLE)_";text-align:center"
   I WD S STYLE=$G(STYLE)_";width:"_$$^W4KF(WD)
   ;
   I $L($G(PROC)) D
   .I $D(W4BUTTON("CLICK")) S ST=ST_" onClick="""_PROC_""" " Q
   .S ST=ST_" "_$$^W4TOUCH_"="""_PROC_""" "
   ;
   I $L($G(CLASS)) S ST=ST_" class="""_CLASS_""" "
   S ST=ST_" style="""_STYLE_""" "
  S ST=ST_">"
 Q ST
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
