%L1WEBHD(KOT,PRM,CLASS) ; [ 28.09.23 12:46 ] [ 31.07.23 13:31 ] [ 01.07.10 16:04 ] 
 S KOT=$G(KOT)
 I $G(CLASS)="" S CLASS="hdvw"
 I $G(PRM)["S" W "Session ID="_$G(JB,"?")_"<br>",!
 W "<table class="""_CLASS_""" width="""_$S($G(PRM)["W":$P(PRM,"W",2),1:"100%")_""" align=""center"" border=""1"">",!
 N %NM S %NM=$$^%W1PCNMR
 W "<tr><td dir="""_$$^%W1DIR_""">"
  I %NM'="" D
  .W "<span style=""font-size:"_$$^W3FSZ(11)_""">"_$$^%W1PCNMR_"</span>"
  .W $$NBSP^%L1FRM(2)
  W $S($G(PRM)["T":$$H2U^%L1FRM(KOT),1:$$^%W1DICT(KOT))
 W "</td></tr>",!
 W "</table>",!
 Q
STYLE(CLS,BC,FC,SZ,AL) ;
 I '$D(CLS) S CLS=""
 I '$D(BC) S BC="#000088"
 I '$D(FC) S FC="#FFFFFF"
 I '$D(SZ) S SZ="24pt"
 I '$D(AL) S AL="center"
 W "<style type=""text/css"">",!
 W $S(CLS="":"table {",1:"."_CLS_" {")
 W "   background-color:"_BC_";",!
 W "   color:"_FC_";",!
 W "   font-size:"_SZ_";",!
 W "   text-align:"_AL,!
 W "}"
 W "</style>"
 Q
 
 
 
 
 
 
