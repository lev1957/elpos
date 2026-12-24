%L1DG ; DIAGRAMMA UNIVERSALI ; SHEER ; 23/09/93  [ 25.02.05 12:16 ] [ 28.03.04 11:35 ] [ 02.04.01  9:08 AM ]
  N (MM1,YY1,TOT,%L1DG,%UPRCOD,%XMSGV,%XMSG,%XMSGN) D ^%L1C S %HBRY=""
  ; %L1DG("Y")    - EDINICA IZMERENIA PO Y
  ; %L1DG("X1")   - EDINICA IZMERENIA PO X
  ; %L1DG("X2")   - EDINICA IZMERENIA PO X
  ; %L1DG("SHEM") - NAZVANIE GRAFIKA
  ; %L1DG("DATE") - DATE
  ; %L1DG("SHIR") - SHIRINA EDINICY PO X
  ; %L1DG("KOL")  - KOLICHESTVO   %L1DG("SHIR")*%L1DG("KOL")'>62
  ; %L1DG("TIP")  - TIP GRAFIKA  1 - MESAC PO DNAM, 2 - GOD PO MESACAM
  ;                              3 - DEN PO CHASAM , 4 - MESSYC PO NEDELJAM
  ; %L1DG("RAZ")  - IF $G(%L1DG("RAZ")) BYDET PROBEL MEGDU GRAFAMI
  ; %L1DG("HELP") - HELP NA 25 STROKE
  ; TOT(IND)      - LOKAL NETYNIM GDE IND NUMBER PO X
  ; IF %L1DG("TIP")=1 --- %L1DG("DATE"),%L1DG("SHEM"),MM1,YY1
  ; IF %L1DG("TIP")=2!3 --- %L1DG("DATE"),%L1DG("SHEM")
  ; ELSE  ---  %L1DG("Y"),%L1DG("X1"),%L1DG("X2"),%L1DG("SHEM"),%L1DG("DATE")
  ;            %L1DG("SHIR"),%L1DG("KOL")
  S %L1DG("TIP")=$G(%L1DG("TIP"),0),%L1DG("Y")=$TR($TR($G(%L1DG("Y"),"g''y"),%TES1,%TES2),%TEN,%THB)
  S %L1DG("RAZ")=$S($G(%L1DG("RAZ")):1,1:0)
0 ; I '$D(TOT) W *7,!!?30," mipezp oi` " H 1 W *7 H 1 W *27,"[2K" G END
  I '$D(TOT) S %SAY=" mipezp oi` " X %XMSGN(1) G END
  S IND=$O(TOT("")),MAX=TOT(IND) F  S IND=$O(TOT(IND)) Q:IND=""  I TOT(IND)>MAX S MAX=TOT(IND)
  S TYP=$S(%TYPCRT["PC":1,1:0)
  I TYP S VRT=$C(180),HRZ=$C(196),UGOL=$C(192),DA=$C(219),BB=$C(223),NIZ=$C(220),MIN=$C(205),MINUS=$C(220)
  E  S VRT=$C(117),HRZ=$C(113),UGOL=$C(109),DA=$C(97),BB=$C(111),NIZ=$C(113),MIN=$C(112),MINUS=$C(115)
  S MASH=1,ELEF=""
  S MAX=MAX/20 S:MAX>1000 MAX=MAX/1000,ELEF=$TR($TR("sl` ",%TES1,%TES2),%TEN,%THB) I MAX>100 S MAX=MAX/100,MASH=100
  ;S MASH=MASH*$S(MAX>3:MAX+$S(MAX#5=0:0,1:5)\5*5,MAX>2:3,MAX>1:2,1:1),MSH=MASH*$S(ELEF="":1,1:1000)
  S MASH=MASH*$S(MAX>3:MAX+$S(MAX#10=0:0,1:10)\10*10,MAX>2:3,MAX>1:2,1:1),MSH=MASH*$S(ELEF="":1,1:1000)
  S XXX="",SAX="" F  S XXX=$O(TOT(XXX)) Q:XXX=""  S SAX=SAX+TOT(XXX)
  S SAX=$J(SAX,0,2) ; --- I ELEF["sl`" S SAX=$J(SAX/1000,0,3)
  F I=4:1:23 S LIN(I)=%CV("YF")_$J(I-3*MASH,6)_%CV("WF")_" "_VRT
  S LIN(3)=$J(UGOL,8)
  S LIN(1)=$J(" ",8)_$G(%L1DG("X1")),LIN(2)=$J(" ",8)_$G(%L1DG("X2"))
1 I %L1DG("TIP")=1 S %L1DG("KOL")=31,%L1DG("SHIR")=2 D
  .S DAY=$$^%L1DC("01/"_MM1_"/"_YY1,8) S DAY=DAY*2
  .S LIN(1)=$J("",9)_$TR($TR($E(" ` a b c d e y ` a b c d e y ` a b c d e y ` a b c d e y ` a b c d e y ` a b",%TES1,%TES2),%TEN,%THB),DAY,DAY+61)
  .S LIN(1)=LIN(1)_$TR($TR(" --   mei",%TES1,%TES2),%TEN,%THB)
  .S LIN(2)=$J(" ",8) F I=1:1:31 S LIN(2)=LIN(2)_$J(I#10,2)
  .S LIN(2)=LIN(2)_$TR($TR(" -- jix`z",%TES1,%TES2),%TEN,%THB)
2 I %L1DG("TIP")=2 S %L1DG("KOL")=12,%L1DG("SHIR")=5 D
  .S LIN(2)=$J(" ",6) F I=1:1:12 S LIN(2)=LIN(2)_$J(I,5)
  .S LIN(2)=LIN(2)_$TR($TR("  ---  yceg",%TES1,%TES2),%TEN,%THB)
  .S LIN(1)=$J(" ",8)_$TR($TR(" epi  xat  uxn  xt`  i`n  ipei ilei be`  htq  we`  aep  nvc ",%TES1,%TES2),%TEN,%THB)
3 I %L1DG("TIP")=3 S %L1DG("KOL")=24,%L1DG("SHIR")=3 D
  .S LIN(2)=$J($TR($TR("zery ",%TES1,%TES2),%TEN,%THB),7) F I=0:1:23 S LIN(2)=LIN(2)_$J(I,2)_" "
  .S LIN(1)=""
4 I %L1DG("TIP")=4 S %WK=$$^%L1WEEK(YY1,MM1) D
  .S %L1DG("KOL")=$L(%WK,","),%L1DG("SHIR")=8,%L1DG("RAZ")=1
  .S LIN(1)=""
  .S LIN(2)=$J(" ",8)
  .F I=1:1:%L1DG("KOL") S LIN(2)=LIN(2)_$J($P(%WK,",",I),7)_" "
  .S LIN(2)=LIN(2)_$TR($TR(" : zereay",%TES1,%TES2),%TEN,%THB)
  ;
  ; --- S LIN(24)="   "_%L1DG("Y")_" "_ELEF_SAX_$J(%L1DG("SHEM"),40)_$J(%L1DG("DATE"),60-$L($J(%L1DG("SHEM"),40)))
  S LIN(24)="   "_%L1DG("Y")_$J(ELEF,5)_%CV("RF")_$J($TR($TR(%L1DG("SHEM"),%TES1,%TES2),%TEN,%THB),40)_$J(%L1DG("DATE"),60-$L($J(%L1DG("SHEM"),40)))
  I $D(%L1DG("HELPCOM")) X "S %L1DG(""HELP"")="_$TR($TR(%L1DG("HELPCOM"),%TES1,%TES2),%TEN,%THB) G L1
  S %L1DG("HELP")=$S($G(%L1DG("HELP"))="":$J("",50),1:"("_$G(%L1DG("HELP"))_") ")_%CV("WF")_" "_SAX_" : "_%L1DG("Y")_" k""dq++24,72,HH,,,C"
L1 F I=1:1:%L1DG("KOL") S TOT(0)=$G(TOT(I))/MSH S TOT=$J($G(TOT(I))/MSH+.5*2,0,0)/2 D
  .S CVET=%CV("CF")
  .S:TOT(0) LIN(3)=LIN(3)_CVET D  S:'%L1DG("RAZ") LIN(3)=LIN(3)_%CV("WF")
  ..F XX=1:1:%L1DG("SHIR") S LIN(3)=LIN(3)_$S(TOT>1:$S(TYP:BB,1:HRZ),TOT=1:BB,TOT(0)>0:MIN,$G(TOT(I))<0:MINUS,1:HRZ) S:%L1DG("RAZ")&(XX=%L1DG("SHIR")) $E(LIN(3),$L(LIN(3)))=%CV("WF")_HRZ
  .I TOT<0 X "F LIN=4:1:23 F XX=1:1:%L1DG(""SHIR"") S LIN(LIN)=LIN(LIN)_""-""" Q
  .I TOT<1 G T
  .F LIN=4:1:TOT+2 D
  ..S CVET=%CV("CF") I $D(TOT(I))>1,LIN>(TOT(I,1)/MSH+3) I TOT(I)'=TOT(I,1) S CVET=%CV("RF") ;---- CEVA AHER
  ..S LIN(LIN)=LIN(LIN)_CVET D  S LIN(LIN)=LIN(LIN)_%CV("WF")
  ...F XX=1:1:%L1DG("SHIR") S LIN(LIN)=LIN(LIN)_DA S:%L1DG("RAZ")&(XX=%L1DG("SHIR")) $E(LIN(LIN),$L(LIN(LIN)))=" "
  .S TOP=TOT\1+3
  .S LIN(TOP)=LIN(TOP)_CVET D  S LIN(TOP)=LIN(TOP)_%CV("WF")
  ..F XX=1:1:%L1DG("SHIR") S LIN(TOP)=LIN(TOP)_$S(TOT#1=0:"-",1:NIZ) I %L1DG("RAZ")&(XX=%L1DG("SHIR"))&(TOT#1) S $E(LIN(TOP),$L(LIN(TOP)))=" "
T .F LIN=TOT\1+4:1:23 F XX=1:1:%L1DG("SHIR") S LIN(LIN)=LIN(LIN)_"-"
  S SHIR=%L1DG("KOL")*%L1DG("SHIR")
  I SHIR<71 S LIN(3)=LIN(3)_$TR($J(" ",71-SHIR)," ",HRZ)_">"
PRINT ;
  W %HBR X %chista U $P:(NOECHO:NOWRAP)
  I %TYPCRT["VT" W *27,"(B"
  X %LIGHT W %CV("CF"),LIN(24) W %CL0
  ;W *27,"(0" W ! F I=23:-1:3 D:%TYPCRT["PC"  W:%TYPCRT["VT" LIN(I) W !
  I %TYPCRT["VT" W *27,"(0"
  W ! F I=23:-1:3 W LIN(I) W !
  .F I1=1:1:$L(LIN(I)) S SMB=$E(LIN(I),I1) W $S(SMB="-":$C(27,91)_"37;2m"_"-"_$C(27,91)_"1m",1:SMB)
  I %TYPCRT["VT" W *27,"(B"
  W %CV("YF") S $X=0 W LIN(2),!,LIN(1)
  S J=0 K ^GRPH($J) F I=24:-1:1 S J=J+1 S LN=LIN(I) S ^GRPH($J,J)=$$TR(LN)
  S %SAY=%L1DG("HELP") X %XMSG
  S ^GRPH($J,$O(^GRPH($J,999),-1)+1)=$J("",6)_$$TR($P(%L1DG("HELP"),"++"))
  X %XCL
  I '$$HZGTOUCH^%L2MOUSE W $C(27,91,63,50,53,108) R R#1 W $C(27,91,63,50,53,104)
  I $$HZGTOUCH^%L2MOUSE D
  .S MTXT("B")=%CV("MB")
  .S MTXT(1,1)="d`ivi"
  .S MTXT(1,1,"TO")="END"
  .I $$KB^%L2MOUSE S MTXT(1,1,"I")="ESC"
  .S Y0=4,Y2=5,X0=73,X2=79
  .S COLX=$O(MTXT(1,20),-1),COLY=1,SH=1
  .S STEPX=6,STEPY=2,%PREV=""
  .D TV^P1RBUA S %S=""
  ;
  S %GET=" 99 - qitcdl " D N^%L1GET I %S=99 D
  .S %DEV="USTR" D OPEN^%L1LPT Q:%EROP
  .U USTR D ^%L1TS
  .N %AT,ST S %AT=$$^%L1HEAD("") I $L(%AT) S ST=%L1OUT("MDP","B")_$$CENTRB^%L1FRM($TR($TR(%AT,"#_",""),TS0,TSS),%L1OUT("MDP","GWPC"))_%L1OUT("MDP","N") W $TR(ST,TS0,TSS),!!
  .W ! F J=1:1 Q:'$D(^GRPH($J,J))  W $TR(^(J),TS0,TSS),!
  .D CLOSE^%L1LPT
END  K %L1DG Q  ; --- ,TOT Q
TR(LN) ;
  N N S N="" F  S N=$O(%CV(N)) Q:N=""  S LN=$$RPL^%L1FRM(LN,%CV(N),"")
  I 'TYP,J>1,J<23 S LN=$TR(LN,$C(117,113,109,97,111,113,112,115),$C(180,196,109,219,223,220,205,220))
  Q LN
