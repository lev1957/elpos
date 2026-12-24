%W1G ; [ 03.05.26 10:28 ] [ 15.04.26 20:11 ] [ 12.03.26 12:43 ] 
 N (JB,%ARG,%REM)
 K @$$^W4MAIN("W1G")
 D ^%W1ARG
 ;
 S GLOB=$$GLOB(%ARG("GLOB"))
 D PUT^%W1PRM("GLOB",GLOB)
 ;
 D ED(GLOB)
 Q
 ;
 ;
ED(GLOB) ;
 D PREP(GLOB)
 D VRM
 S A="",ER=0
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  I N D
 .S X=$G(^(N))
 .I X["&amp;" S ER=1
 .S A=A_X_$C(10)
 ;
 W "<div align=""center"" >",!
 I ER D  W "</div>",! Q
 .W "<p>&nbsp</p>",! 
 .W "<p style=""font-size:"_$$^W3FSZ(16)_""">PROGRAMM HAS [AMP] SYMBOLS - EDITING FORBIDDEN !</p>",!
  ;
 ;
 N GLED S GLED=""
 D CHN^%W1EDIT
 ;
 S A=$$RPL^%L1FRM(A,"&","&amp;")
 ;
 W "<textarea cols=""80"" rows=""20"" style=""line-height:18px"" id=""glob"" name=""TXTGLOB"" >",!
  W A,!
 W "<" W "/textarea>",!
 W "<p></p>",!
 W "</div>",!
 ;
DIVBTN ;
 D DIVBTN^%W1EDIT
 Q
 ;
 ;
PREP(GLOB) ;
 N %PR,%MAC1,%MAC2,%ORD,FLAG,%PR,VRM
 N MAC S MAC=GLOB
 I $E(MAC)'="^" S MAC="^"_MAC
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 S %ORD=1
 S %PR=0,FLAG=0 I ($D(@MAC)#10)'=0 S %PR=1
 S %MAC2=$E($R,1,$L($R)-1)_$S($E(MAC,$L(MAC))=")":",",1:"")
 S @VRM@(1)=MAC_"=<<<<<UNDEF>>>>>"
 S @VRM=MAC
 I %PR S @VRM@(1)=MAC_"="_@MAC
 S %MAC1=MAC I $E(%MAC1,$L(%MAC1))=")" S %MAC1=$E(%MAC1,1,$L(%MAC1)-1)_","""")"
 I $E(%MAC1,$L(%MAC1))'=")" S %MAC1=%MAC1_"("""")"
 S %MAC1=$Q(@%MAC1) ;;I %MAC1="" W:%PR=0 *7,!?15,"*** ARRAY ",MAC," HASN'T DESCENDANTS !" H 2 Q
 F I=2:1:10000 Q:%MAC1'[%MAC2  Q:%MAC1=""  S @VRM@(I)=%MAC1_"="_@%MAC1 S %MAC1=$Q(@%MAC1)
 I I=10000 S FLAG=1
 Q
 ;
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
 ;
ER ;
 S @$$^W4MAIN("W1G")=$ZS_"~"_$$GETP^%W1PRM("GLOB")_"~"_I_"~IND="_$G(IND)_"~CONT="_$G(CONT)_"~"_$H
 S @$$^W4MAIN("W1G")@(+$G(I))=$ZS_"~"_$G(I)_"~IND="_$G(IND)_"~CONT="_$G(CONT)
 Q
 ;
GLOB(GLOB)
 S GLOB=$$RPL^%L1FRM(GLOB,"$28","(")
 S GLOB=$$RPL^%L1FRM(GLOB,"$29",")")
 S GLOB=$$RPL^%L1FRM(GLOB,"$22","""")
 S GLOB=$$RPL^%L1FRM(GLOB,"$2B","+")
 S GLOB=$$RPL^%L1FRM(GLOB,"$25","%")
 S GLOB=$$RPL^%L1FRM(GLOB,"0g","")
 Q GLOB
 ;
GETGLOB(STAM)
 N A
 S A=$$GETP^%W1PRM("GLOB")
 I A="" Q "<PUSTO>"
 I $E(A)'="^" S A="^"_A
 Q A
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
