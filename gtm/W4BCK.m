W4BCK ; [ 28.09.25 08:03 ] [ 24.04.24 12:31 ] [ 06.12.20 17:16 ] 
  N SZ S SZ="" I $D(W4BCK("SZ")) S SZ=W4BCK("SZ")
  N PDN S PDN="" I $D(W4BCK("PDN")) S PDN=W4BCK("PDN")
  N NM S NM="BACK"
  I $D(W4BCK("NM")) S NM=W4BCK("NM")
  N PROC S PROC=$G(W4BCK("PROC"))
  I PROC="" S PROC="Back()"
  D ^W4BTN(NM,PROC,"red",,SZ,PDN)
  K W4BCK
 Q
 ;
BUT ;;D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red")
 D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red",",,,60")
 Q
 
 
 
 
 
 
 
