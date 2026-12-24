%L1ER ; [ 20.06.07 08:29 ] [ 20.11.05 14:37 ] [ 04.01.04 11:42 ]
 K (%UPRCOD,%XMSG,%XMSGV,%XMSGN) D ^%L1C,^%L1TS
 U 0 N $ZT S $ZT="G ER^%L1ER" K %CLEAR
Z X %chista S %SAY=" ERRORS MONITOR " X %XMSGV
 S %GET=":jix`z++3,70,HH#"_$$^%L1DC($H,1)_"++8,D,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 S HH=$$^%L1DC(%L1DAT,4) G:'HH Z
 K ^er1($P) N N,I
 S N="",I=0,N0="" F  S N0=$O(^er(HH,N0)) Q:N0=""  D
 .F  S N=$O(^er(HH,N0,N)) Q:N=""  S I=I+1,^er1($P,I)=^(N)_"~"_$R
 K %L1
M S MAC="^er1($P)"
 S %L1("EU")=2,%L1("BE")=6
 S %L1("T2")=" S %SAY="" [""_$$FUNC^%UCASE($ZG)_""]   ""_%L1DAT1_"" "" X %XMSGV"
 S %L1("TXT1")="$P(%NXS,""~"",1,2)_$J("""",15-$L($P(%NXS,""~"",1,2)))\/$E($P(%NXS,""~"",3),1,50)_$J("""",50-$L($P(%NXS,""~"",3)))<>50"
 S %L1("PLACE")="D PLACE^%L1ER"
 X %chista S %L1("NOHB")=""
 D ^%L1NU I FLAG'="" K ^er1($P) G %L1ER
 S %L1("IND")=INDEX
 S INDEX=@MAC
 S MAC=$P(INDEX,"~",4) I $L(MAC,",")<2,$P(INDEX,"~",5)["^er(" S MAC=$P(INDEX,"~",5)
 I $L(MAC)<2 D POISK(INDEX) G M
 S (MAC0,MAC)=$E(MAC,1,$L(MAC)-1)_",""S"")"
 I $D(@MAC)<10 D POISK(INDEX) G M
 ;
M1 D  I FLAG'="" G M
 .N %L1
M2 .S MAC=MAC0 S %L1("EU")=5,%L1("BE")=6
 .S %L1("T2")="D KOT^%L1ER"
 .S %L1("TXT1")="$P(%NXS,""~"")_$J("""",15-$L($P(%NXS,""~"")))"
 .S %L1("US")="%NXS'[""Indirection"""
 .X %chista S %L1("NOHB")=""
 .D ^%L1NU I FLAG'="" Q
 .S %L1("IND")=INDEX
 .S INDEX=@MAC D POISK(INDEX)
 .G M2
 Q
POISK(INDEX) ;
 N %NAM,U,%I,%L1ER,%FLI,%TIP,L,R
 S INDEX=$P($TR($P(INDEX,"~")," ",""),"(")
 S %NAM=$P($P(INDEX,"^",2),":"),U=+$P($P(INDEX,"^"),"+",2)
 Q:%NAM?.P
 I $D(%JSP) D ED^%W1JSP(%NAM) Q
 D
 .N MET S MET=$P($P(INDEX,"^"),"+")
 .K ^S000($P) D RED1^%L1ED(%NAM)
 .I $L(MET) F %I=1:1 Q:'$D(^S000($P,%I))  I $P($P(^S000($P,%I)," "),"(")=MET S U=U+%I Q
 .K ^S000($P)
 ;
 S %L1ER="",%FLI=1,%TIP="R" K L,R D ^%L1ED K %L1ER
 Q
ER W #,"$ZS=",$ZS H 2 G %L1ER
PLACE ;
 S INDEX=$G(%IND(%K+%I-%COLI)),%NXS=$G(@%L1("MAC")@(INDEX))
 S %SAY=$$FUNC^%UCASE($P(%NXS,"~",4,5)) X %XMSGN
 Q
KOT S %SAY=" ["_$$FUNC^%UCASE($ZG)_"]   "_%L1DAT1_" " X %XMSGV
 S %SAY=$$FUNC^%UCASE($P(@($P(MAC0,",",1,$L(MAC0,",")-1)_")"),"~",2,3))_"++3,60,HH,I" X %XMSG
 Q
