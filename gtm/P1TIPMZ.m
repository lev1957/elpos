P1TIPMZ ; [ 08.03.09 09:36 ] [ 17.04.08 07:59 ] [ 25.02.08 17:17 ]
  N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
BG K  D ^%L1C,^P1IN X %chista
  S %SAY=" onefna mitih zclwd " X %XMSGV
  S LDZ=$$^P1FZ(P1DZ)
  S LASTZ=P1DZ_"^"_LDZ
  S MAC="^TIPMZ"
  I '$D(^TIPMZ(LASTZ)) S ^TIPMZ(LASTZ)=""
  S %L1("EU")=1
  S %L1("BE")=4
  S %L1("REV")=1
  S %L1("T1")=" onefna mitih :  jix`z  "
  S %L1("TXT1")="%NXS<>12,2\/$$^%L1DC($E(%NXN,1,5),1)<>12"
  S %L1("DO")="D VIEW^P1TIPMZ I INDEX=LASTZ S %L1OLD(""DO"")=""Q"""
  S %L1("DO","LASTZ")=LASTZ
  D ^%L1NU I FLAG="" G BG
END K ^TEMP($P),^VRM($J) Q
 ;
DAT1 ;
 S D2=D1,P1TIPMZ=""
 D TV^P1MLZ
 S SUMPD=$J(SUMT2,2,2),SUMSR=$J(SUMS2,2,2),SUMTPN=$J(SUMTP,2,2)
 S SH=0,TIPMZ=0 D SUM
 Q
VIEW I $P(INDEX,"^")<$P(LASTZ,"^")!($P(INDEX,"^",2)<$P(LASTZ,"^",2)) D VW Q
 D VCR
 Q
VCR S %SCRN="P1TIPMZ" K ^TEMP($P) D ^P1IN
  S D1=P1DZ,DAT1=$$^%L1DC(D1,1) D DAT1
  I $G(^P1PRM("TIPMZM")) D
  .N I F I=1:1 Q:'$D(^TEMP($P,I))  D
  ..S ^(I)=^(I)_"\@@"
  S ^SCR(%SCRN,"G","MAX")=$O(^TEMP($P,99999),-1)
  D ^%L1SC G:%BS!$G(^P1PRM("TIPMZM")) EVCR
  D IS2^%L1GET G:'YES EVCR
  ;;K ^TIPMZ(LASTZ)
  D ^%S2GLSV("^TIPMZ("""_LASTZ_""")",$$^P1FGIB,"K")
  K ^TIPMZ(LASTZ) F I=1:1 Q:'$D(^TEMP($P,I))  D
  .S MLZ=$P(^(I),"\"),TIPMZ=$P(^(I),"\",6)
  .S ^TIPMZ(LASTZ,MLZ)=TIPMZ
  .S ^TIPMZ(LASTZ)=$G(^TIPMZ(LASTZ))+TIPMZ
  D ^%S2GLSV("^TIPMZ("""_LASTZ_""")",$$^P1FGIB)
EVCR I $G(^PLUK(%L3MYDVN,"LP")) D
 .N %MDP D MDP^P1PC Q:'$G(PRINT)  Q:$D(%MDP)<10
 .S %GET="99 - mixvlnl miyelz qitcdl " D N^%L1GET S:%TO="F9" %S=99 Q:%S'=99
ME .S %GET="xvlnn++23,70,HH,,,C#++5.,E,I++++++^NAME\\\\VP" D ^%L1GET Q:%TO="END"  S ME=%S
 .S %GET="xvln cr++23,30,HH#++5.,E,I++++++^NAME\\\\VP" D ^%L1GET G:%TO="END" ME S AD=%S
 .I AD<ME G ME
 .I AD="" S AD=99999
 .N N S N="" F  S N=$O(^TIPMZ(LASTZ,N)) Q:N=""  D
 ..I N<ME!(N>AD) Q
 ..D TIPMLZ($P(LASTZ,"^"),N,$$^P1NAME(N),$G(^TIPMZ(LASTZ,N)))
 K ^TEMP($P) Q
 ;
VW S %SCRN="P1TIPMZ1" K ^TEMP($P) D ^P1IN
 S DAT1=$$^%L1DC($P(INDEX,"^"),1)
 S N="",I=0 F  S N=$O(^TIPMZ(INDEX,N)) Q:N=""  D
 .S I=I+1,^TEMP($P,I)=N_"\"_$$^P1NAME(N)_"\"_+^TIPMZ(INDEX,N)_$S($G(^P1PRM("TIPMZM")):"\@@",1:"")
 S %SC("VIEW")=1 D A^%L1SC
 Q
TIPMZ I $G(^P1PRM("TIPMZM")),%OLDTO="F9" D  S %SC("ST")=1 Q
 .N P1TIPMZ S P1TIPMZ=MSP
 .D ^%L1CALL("^P1TIPMZM",%SCRN,"P1TIPMZ")
 S TIPS=TIPN+TIPMZ
 D SUM D P1^%L1SCSAY("SUMTPM,SUMTP")
 Q
SUM ;
 N I S SUMTPM=0 F I=1:1 Q:'$D(^TEMP($P,I))  D
 .I I'=SH S SUMTPM=SUMTPM+$P(^(I),"\",6)
 S SUMTPM=SUMTPM+TIPMZ,SUMTP=SUMTPM+SUMTPN
 D P1^%L1SCSAY("SUMTPM,SUMTPN")
 Q
TIPMLZ(DAT,MLZ,NAME,TIP) ;
 Q:'$G(PRINT)  Q:'$D(%MDP)
 Q:$G(%MDP("CUT"))=""  Q:$D(P1X("SCR"))  Q:'TIP
 N SM1 S SM1=1
 S %TIM=$ZD($H,"24:60") S STZ=$J("",10)_%TIM_" "_$$^%L1DC($H,1)_" : dwtd onf" D STZ S STZ="" D STZ
 S STZ=$G(%MDP("B"))_$J("",4)_$$^%L1DC(DAT,1)_" jix`z"_$G(%MDP("N")) D STZ
 S STZ="" D STZ
 S STZ=$G(%MDP("B"))_$$HBR^%L1FRM(NAME,12)_" "_$J(MLZ,5)_$G(%MDP("N")) D STZ
 S STZ="" D STZ
 S STZ=$G(%MDP("B"))_$J(TIP,12,2)_" : "_$G(^P1PRM("TIPPS"),"tih")_$G(%MDP("N")) D STZ
 S STZ="" D STZ
 S STZ="" D STZ S STZ=$G(%MDP("B"))_"   ________  dnizg"_$G(%MDP("N")) D STZ
 D ^P1CUT(PRINT,%MDP("CUT"))
 Q
STZ D STZ^P1PCMLZ Q
