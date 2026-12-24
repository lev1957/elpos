W4MVLINE ; [ 29.12.21 08:09 ] [ 22.02.17 22:42 ] [ 20.02.17 15:48 ] 
 W "<div align=""center"" dir="""_$$^%W1DIR_""" "
  W " style=""font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_""" "
 W ">"
 W "<br><br>",!
 W $$^%W1DICT("MOVELINE")
 W "<br><br>",!
 N STYLE S STYLE="background-color:white;color:red;font-size:"_$$^W3FSZ(16)
 D ^W4BUTTON("backid",$$^%W1DICT("BACK"),"Back()",STYLE)
 ;
 ;;D ^W4BTN($$^%W1DICT("BACK"),"Back()","red")
 W "</div>",!
 Q
 ;
 ;
SWAP(PRM) ;
 N (JB,%ARG,PRM)
 S CUR=$P(PRM,";")
 S MVL=$P(PRM,";",2)
 I CUR=MVL G SWE
 ;
 S SHC=$E(CUR,4,20)
 S SHM=$E(MVL,4,20)
 ;
 S TMPORD=$$^W4TMPORD
 S TMPORDM="^[$$^W3MAIN]TMPORDM"
 K @TMPORDM@(JB)
 ;
 S K=0,END=0
 F SH=SHM:1 Q:'$D(@TMPORD@(SH))  D  Q:END
 .S A=$G(^(SH))
 .I SH>SHM,$P(A,"~")=0 S END=1 Q
 .S K=K+1
 .S VRM(K)=A
 ;
 S I=0,K=0
SWAPC ;
 S I=I+1
 I '$D(@TMPORD@(I)) G SWAPE
 ;
 I I=SHC D  G SWAPC
 .F II=1:1 Q:'$D(VRM(II))  D
 ..S K=K+1
 ..S @TMPORDM@(JB,K)=VRM(II)
 ..I II=1 S @TMPORDM@(JB,K,"MVL")=""
 .S K=K+1
 .S @TMPORDM@(JB,K)=$G(@TMPORD@(SHC))
 ;
 I I=SHM D  G SWAPC
 .F II=I+1:1 Q:'$D(@TMPORD@(II))  Q:$P(^(II),"~")=0
 .S I=II-1 
 ;
 S K=K+1
 S @TMPORDM@(JB,K)=$G(@TMPORD@(I))
 G SWAPC
 ;
SWAPE ; 
 N HD S HD=$G(@TMPORD)
 K @TMPORD
 M @TMPORD=@TMPORDM@(JB)
 S @TMPORD=HD
 K @TMPORDM@(JB)
SWE D KILL^%W1PRM("MVLN")
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
