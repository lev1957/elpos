W4TELREP(DOCH,DISP) ; [ 25.11.26 15:01 ] [ 18.11.26 10:53 ] [ 14.04.26 02:42 ] 
 N (JB,%ARG,%REM,DOCH,DISP,NOBACKBUT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 K @$$^W4MAIN("VRMSUM")
 ;
 S VZ=$$GETP^%W1PRM("VZ")
 ;
 S DAT1=$$GETDAT("MEDATE")
 S DAT2=$$GETDAT("ADDATE")
 ;
 I $G(%ARG("PRINT")) S DISP=0
 I '$D(DISP) S DISP=1
 I $$^W4SMALL S DISP=1
 ;
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 D PUT^%W1PRM("TELREP",DOCH)
 ;
 S CODREP=$G(%ARG("CODREP"))
 ;
 I $$CSR,DOCH["MLZ"!(DOCH["MSH"),DOCH[1,$G(DISP),$G(%ARG("DOP"))="" D DIVDOP(DOCH) Q 1
 I $$CSR,DOCH="TBL"!(DOCH="POS")!(DOCH="ULM"),$G(DISP),$G(%ARG("DOP"))="" D DIVDOP(DOCH) Q 1
 ;
 D PUT^%W3DEB("W4TELREP","DOCH=DOCH & DISP=DISP & DAT1=DAT1&DAT2=DAT2&CODREP=CODREP")
 D ^W4IN
 ;
 K @$$^W4MAIN("VRMS")
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("TEMP")
 K @$$^W4MAIN("TMPS111")
 ;
 S P1TOT=DAT1_"-"_DAT2
 ;
 ;--------------------------- PRINT REPORT HEADER
 D KOT
 I DOCH="ZRS"!(DOCH="GAPZ") G P10
 ;
 S P1X=""
 I DOCH="TBL" S P1X="SHUL,"_$$DOP("TBL")
 I DOCH="POS" S P1X="PART,"_$$DOP("POS")
 I DOCH="ULM" S P1X="ULAM,"_$$DOP("ULM")
 ;
 D SUM(P1TOT)
 ;
P10 ;
 D DJ ; ------------- HAHANAT KVAZIM LE DOCH
 I $G(DISP),$G(DOCH)'="MNS",$G(DOCH)'="GAPZ" D VIEW
 L  Q 1
 ;
 ;
DJ ;-------------------- DOCH JOMI
 I DOCH="MNY"!(DOCH="TBL")!(DOCH="POS")!(DOCH="ULM") D  Q
 .D DMANY(P1TOT,P1X)
 ;
 I DOCH="MNS" D  G DJE
 .S PCPROG="W4GAPREP" D PC
 ;
 I DOCH="DLVGAP" D  G DJE
 .N SND S SND=0
 .I $G(%ARG("REPFORM")) S SND=.5
 .D ^W4GAP(JB,DT1,DT2,SND)
 .N S1PC,SM1,GWPC S SM1=0,GWPC=40
 .I $G(DISP)=0 D S1PC
 ;
 I DOCH="GAPZ" D  G DJE
 .D ^W4GAPZ(DT1,DT2)
 .N S1PC,SM1,GWPC S SM1=0,GWPC=40
 .I $G(DISP)=0 D S1PC
 ;
 D TMPS111
 K @TMPS111
 ;
 I DOCH["MLZ" D
 .S PRMSD=1
 .S PCPROG="W4TELMLZ" D PC
 ;
 I DOCH["MSHD" D ^W4HZHC2 G DJE
 ;
 I DOCH["MSH" D
 .S PRMSD=0
 .S PCPROG="W4TELMLZ" D PC
 ;
 I DOCH="DCLK" D ^W4DCLKS(DT1,DT2,'$G(DISP)) K @$$^W4MAIN("TMPS111") D PC G DJE 
 ;
 I DOCH="LKH" D
 .S PCPROG="W4DLK" D PC
 ;
 I DOCH="PAR"!(DOCH="DEP")!(DOCH="KVZ") D
 .D PARZ(DT1,DT2)
 ;
 I DOCH="BIT"!(DOCH="BITD") D DBIT(DT1,DT2)
 ;
 I DOCH="HNH"!(DOCH="HNHD") D DHNH(DT1,DT2)
 ;
 I DOCH="CIB" D ^W4DCIBZ
 ;
 I DOCH="TLM" D
 .D ^W4DTLM(P1DZ)
 ;
 I DOCH="TNB" D DCMPN($$^W4TBLKH,"qia oz",DT1,DT2)
 I DOCH="CPN" D DCMPN($$^W4CPNLKH,"oetpetew",DT1,DT2)
 I DOCH="ZRS" D ZRS(DT1,DT2)
 ;
DJE ;
 K @$$^W4MAIN("TEMP"),@$$^W4MAIN("VRM")
 Q:$G(DISP)
 ;;I $L($G(PRINT)) D ^W4CUT(PRINT,$G(%MDP("CUT"))) Q
 Q
 ;
 ;
PC ;
 I $L($G(PCPROG)) D @("^"_PCPROG)
 Q
 ;
 ;
PARZ(DT1,DT2) ;
 N (JB,%ARG,%REM,DT1,DT2,DOCH,DISP,P1TOT,VZ,P1X)
 I '$G(DT2) S DT2=DT1
 K @$$^W4MAIN("TEMP"),@$$^W4MAIN("TEMP1"),@$$^W4MAIN("VRM")
 N DAT,DAT01,DAT02,DAT1,DAT2,MEDAT,ADDAT
 S MEDAT=$$^%L1DC(DT1,1)
 S ADDAT=$$^%L1DC(DT2,1)
 S GLB=$$^W4GL("PLUTOT")
 ;
 S %ARG("MEDAT")=MEDAT
 S %ARG("ADDAT")=ADDAT
 S %ARG("SET")=$G(%ARG("SET"))
 ;
 D TV^W4DP1
 I $G(DOCH)="KVZ" D ^W4SGKVZ(P1TOT,DISP) G EPARZ
 I $G(DOCH)="DEP" D ^W4SGDEP(P1TOT,DISP) G EPARZ
 ;
 S PCPROG="W4PARZ" D PC
EPARZ ;
 K @$$^W4MAIN("TEMP"),@$$^W4MAIN("TEMP1"),@$$^W4MAIN("VRM")
 Q
 ;
 ;
VIEW ;
 W "<div align=""center"" >",!
 ;
 I $G(DOCH)="DLVGAP",$G(%ARG("MEDATE"))=$G(%ARG("ADDATE")) D
 .W "<table dir="""_$$^%W1DIR_""" ><tr>",!
 .W "<td>"
 .W $$^%W1DICT("REPORTFORM")
 .W "<input type=""radio"" name=""repform"" "
 .I '$G(%ARG("REPFORM")) W "checked=""checked"" "
 .W "onClick=""ClickForm()"" "
 .W "/>",! 
 .W "</td>"
 .W "<td>"
 .W $$^%W1DICT("FILEFORM")
 .W "<input type=""radio"" name=""repform"" "
 .I $G(%ARG("REPFORM")) W "checked=""checked"" "
 .W "onClick=""ClickForm()"" "
 .W "/>",! 
 .W "</td>"
 .W "</tr></table>",!
 D BACKBUT
 W "<table dir="""_$$^%W1DIR_""" "
 D
 .I $G(DOCH)="DLVGAP" D  Q
 .. W "border=""1"" "
 .. W "cellspacing=""0"" "
 .. W "cellpadding=""5"" "
 . W "border=""0"" "
 W " style=""font-size:"_$$^W3FSZ(11)_""" "
 W ">",!
  N COL S COL=0
  N I F I=1:1 Q:'$D(@$$^W4MAIN("TMPS111")@(I))  D
  .W "<tr "
  .I $L($G(^(I,"COLOR"))) D
  ..W "style=""color:"_^("COLOR")_""" "
  .W ">"
  .D ^W4S1VW(I)
  .W "</tr>"
 W "</table>",!
 ;
 D BACKBUT
 W "</div>",!
 Q
 ;
 ;
REPORT(STAM) ;
 N SUGREP S SUGREP=$$GET^W4TMPANS("TELMENU","KINDOFREPORT")
 Q SUGREP
 ;
 ;
DISP(STAM) ;
 N REP S REP=$$GET^%W1PRM("REPORT")
 S REP=$P(REP,"::")
 I '$L(REP) Q ""
 Q +$$GET^W4TMPANS("TELMENU","KINDOFSHOW")
 ;
 ;
TBL ;
 D NOZERO^W4SCASK Q:$D(%SC("ER"))
 I '$D(@$$^W4GL("LKH")@(VL)) D
 .S %SC("ER")=1
 .S %SC("ER","MSG")="TABLENOTEXIST"
 Q
 ;
BACKBUT ;
 I $$CSR Q
 I $D(NOBACKBUT) Q
 W "<br><br>",!
 W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" "
 W " onClick=""Back()"" "
 W " style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(12)_""" "
 W " />"
 W "<br><br>",!
 Q
 ;
 ;
DCMPN(LKCMPN,HD,DT1,DT2) ;
 N DT,HZ,N,ST,STB
 ;
 F DT=DT1:1:DT2 D
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  I $D(@$$^W4ORD@(HZ,"CB","ASR")) D
 ..S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","ASR",N)) Q:N=""  D
 ...S A=$G(^(N)),LKHN=$P(A,"*") Q:LKHN'=LKCMPN
 ...D ^W4GTVCH(A,"ASR")
 ...S STB("Q")=$G(STB("Q"))+1
 ...S STB("S")=$G(STB("S"))+ASR
 ;
 S ST="" D W
 N ST0
 S (ST0,ST)="  "_$$^%L1DC(DT2,1)_" cr "_$$^%L1DC(DT1,1)_" -n "_HD_" zegewl g""ec" D W
 S ST=$TR($J("",$L(ST0))," ","-") D W
 S ST=" "_$J($G(STB("S")),7,2)_" k""dq "_$J($G(STB("Q")),5,0)_" zerepz 'qn" D W
 S ST="" D W
 I +$G(P1X)'=2,'$G(DISP) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
W D W1(ST,$G(DISP))
 K WCOLOR,PRKOT
 Q
 ;
W1(STZ,DISP) ;
 N (JB,%ARG,STZ,DISP,%MDP,PRINT,PRKOT,WCOLOR)
 I '$G(DISP),'$D(%MDP("B"))!'$D(%MDP("N"))!'$D(PRINT) D ^W4MDPPC
 ;
 N STZNP S STZNP=STZ
 I $D(%MDP("B")),$D(%MDP("N")) D
 .S STZNP=$$RPL^%L1FRM(STZ,%MDP("B"),"")
 .S STZNP=$$RPL^%L1FRM(STZNP,%MDP("N"),"")
 ;
 S STZNP=$$RPL^%L1FRM(STZNP,$C(27)_"W1","")
 S STZNP=$$RPL^%L1FRM(STZNP,$C(27)_"W0","")
 ;
 I $G(DISP) D  Q
 .N IND S IND=$O(@$$^W4MAIN("TMPS111")@(999999),-1)+1
 .S @$$^W4MAIN("TMPS111")@(IND)=$J("",20)_STZNP
 .I $G(PRKOT) S @$$^W4MAIN("TMPS111")@(IND,"KOT")=1
 .I $L($G(WCOLOR)) S @$$^W4MAIN("TMPS111")@(IND,"COLOR")=WCOLOR
 ;
 N TXT S TXT=STZ
S1 Q:'$G(PRINT)
 S:$D(TXT("R")) TXT=%MDP("R")_TXT_%MDP("RL")
 N SM S SM=6 S:$D(SM1) SM=SM1
 I '$D(TS0)!'$D(TSS) D ^%L1TS
 N ST S ST=$J("",SM)_$TR(TXT,TS0,TSS)
 I PRINT=54,$$^%L1T2P(ST) G ES1
 S @$$^W4PC@(PRINT,$ZP(@$$^W4PC@(PRINT,""))+1)=ST
ES1 K TXT,STZ
 Q
 ;
CLRVIP ;
 N GLDEV S GLDEV=$$^W4DEV
 N N,IP S N="" F  S N=$O(@GLDEV@(N)) Q:N=""  D
 .S IP=$G(^(N))
 .I $G(^(N,"H"))="VIP" D
 ..K @$$^W4PLUK@(N)
 ..K @GLDEV@(N)
 ..I IP K @$$^W4DEVI@(IP)
 Q
 ;
 ;
DBIT(DT1,DT2) ;
 N (JB,%ARG,%REM,DT1,DT2,P1TOT,DISP,DOCH)
 ;
 D CRVRM^W4MAILZB(DT1,DT2) ; --> VRM
 ;
 S ST=$ZD(DT2,"DD.MM.YY")_" cr "_$ZD(DT1,"DD.MM.YY")_" -n milehia g""ec" D W
 ;
 I DOCH="BITD" G DBITD
 ;
 D KAV
 S ST="  mekq :zenk: `vi:         daiq       ",PRKOT=1 D W K PRKOT
 D KAV
 ;
 K SKAM,SSUM,PRKOT
 S (SKAM,SSUM)=0
 S SIBA="" F  S SIBA=$O(@VRM@(SIBA)) Q:SIBA=""  D
 .S SIBA1="" F  S SIBA1=$O(@VRM@(SIBA,SIBA1)) Q:SIBA1=""  D
 ..S EXIT="" F  S EXIT=$O(@VRM@(SIBA,SIBA1,EXIT)) Q:EXIT=""  D
 ...S A=$G(^(EXIT))
 ...S KAM=-$P(A,"*") S SKAM=SKAM+KAM
 ...S SUM=-$P(A,"*",2) S SSUM=SSUM+SUM
 ...S ST=$J(SUM,6,1)_" :"_$J(KAM,3)_" : "
 ...S ST=ST_$S(EXIT:"ok",1:"`l")_" : "
 ...S ST=ST_$$HBR^%L1FRM(SIBA1,20) D W
 ...S SKAM(EXIT)=$G(SKAM(EXIT))+KAM
 ...S SSUM(EXIT)=$G(SSUM(EXIT))+SUM
 ;
 D KAV
  S ST=$J(+SSUM,6,1)_": "_$J(+SKAM,4)_" ::  k""dq " D W
 D KAV
  S ST=$J(+$G(SSUM(1)),6,1)_" :"_$J(+$G(SKAM(1)),3)_" :: `vi k""dq" D W
  S ST=$J(+$G(SSUM(0)),6,1)_" :"_$J(+$G(SKAM(0)),3)_" :: `vi `l k""dq" D W
 K @VRM,@VRM1
 Q
 ;
DBITD ;
 D KAV
 S ST="  mekq :zenk: `vi: dpnfd ",PRKOT=1 D W K PRKOT
 D KAV
 ;
 K SKAM,SSUM,PRKOT
 S (SKAM,SSUM)=0
 F DT=DT1:1:DT2 D
 .S FRST=1
 .S SIBA="" F  S SIBA=$O(@VRM1@(DT,SIBA)) Q:SIBA=""  D
 ..S SIBA1="" F  S SIBA1=$O(@VRM1@(DT,SIBA,SIBA1)) Q:SIBA1=""  D
 ...I FRST D
 ....S ST="" D W S ST="" D W
 ....S ST="---------- "_$ZD(DT,"DD.MM.YY")_" ----------",WCOLOR="green" D W
 ....S FRST=0
 ...S ST="" D W
 ...S ST=$$HBR^%L1FRM(SIBA1,26)_" ---",WCOLOR="brown" D W
 ...
 ...S EXIT="" F  S EXIT=$O(@VRM1@(DT,SIBA,SIBA1,EXIT)) Q:EXIT=""  D
 ....S HZM="" F  S HZM=$O(@VRM1@(DT,SIBA,SIBA1,EXIT,HZM)) Q:HZM=""  D
 .....S A=$G(^(HZM))
 .....S KAM=-$P(A,"*") D
 ......S SKAM=$G(SKAM)+KAM
 ......S SKAM(DT)=$G(SKAM(DT))+KAM
 ......S SKAM(EXIT)=$G(SKAM(EXIT))+KAM
 .....S SUM=-$P(A,"*",2) D
 ......S SSUM=$G(SSUM)+SUM
 ......S SSUM(DT)=$G(SSUM(DT))+SUM
 ......S SSUM(EXIT)=$G(SSUM(EXIT))+SUM
 .....S ST=$J(SUM,6,1)_" :"_$J(KAM,3)_" : "
 .....S ST=ST_$S(EXIT:"ok",1:"`l")_" : "
 .....S ST=ST_$J(HZM,7) D W
 .
 .I $D(SSUM(DT))!$D(SKAM(DT)) D
 ..D KAV
 ..S ST=$J($G(SSUM(DT)),7,1)_" :"_$J($G(SKAM(DT)),8,2)_" :: "_$ZD(DT,"DD.MM.YY")_" k""dq" D W
 ;
 D KAV
  S ST=$J(+SSUM,6,1)_": "_$J(+SKAM,4)_" ::  k""dq " D W
 D KAV
  S ST=$J(+$G(SSUM(1)),6,1)_" :"_$J(+$G(SKAM(1)),3)_" :: `vi k""dq" D W
  S ST=$J(+$G(SSUM(0)),6,1)_" :"_$J(+$G(SKAM(0)),3)_" :: `vi `l k""dq" D W
 K @VRM,@VRM1
 Q
 ;
KAV ;
 S ST=$TR($J("",38)," ","-")
 D W
 Q
 ;
DHNH(DT1,DT2) ;
 N (JB,%ARG,DT1,DT2,DOCH,DISP,DT1,DT2,P1TOT)
 ;
 S METRH=$$^%L1DC(DT1,1)
 S ADTRH=$$^%L1DC(DT2,1)
 ;
 D TRH^W4DHNHA ; --> VRM
 ;
 S VRM1=$$^W4MAIN("VRM1")
 S VRM2=$$^W4MAIN("VRM2") K @VRM2
 ;
 S ST=$ZD(DT2,"DD.MM.YY")_" cr "_$ZD(DT1,"DD.MM.YY")_" -n zegpd g""ec" D W
 ;
 I DOCH="HNHD" G DHNHD
 ;
 F DT=DT1:1:DT2 D
 .S SIBA="" F  S SIBA=$O(@VRM1@(DT,SIBA)) Q:SIBA=""  D
 ..S SIBA1="" F  S SIBA1=$O(@VRM1@(DT,SIBA,SIBA1)) Q:SIBA1=""  D
 ...S HZM="" F  S HZM=$O(@VRM1@(DT,SIBA,SIBA1,HZM)) Q:HZM=""  D
 ....S B=$G(^(HZM))
 ....S A=$G(@VRM2@(SIBA,SIBA1))
 ....S @VRM2@(SIBA,SIBA1)=$P(A,"*")+$P(B,"*")_"*"_($P(A,"*",2)+$P(B,"*",2))
 ;
 D KAV
 S ST=" oeaygl :hixtl zegpd:       daiq       " S PRKOT=1 D W K PRKOT
 D KAV
 ;
 K SHNH,SHNP
 S SIBA="" F  S SIBA=$O(@VRM2@(SIBA)) Q:SIBA=""  D
 .S SIBA1="" F  S SIBA1=$O(@VRM2@(SIBA,SIBA1)) Q:SIBA1=""  D
 ..S A=$G(^(SIBA1))
 ..S HNP=$P(A,"*") D
 ...S SHNP=$G(SHNP)+HNP
 ..S HNH=$P(A,"*",2) D
 ...S SHNH=$G(SHNH)+HNH
 ..S ST=$J(HNH,7,2)_" :"_$J(HNP,8,2)_" :"_$J(SIBA1,20) D W
 ;
 D KAV
 S ST=$J($G(SHNH),7,1)_" :"_$J($G(SHNP),8,2)_" : k""dq" D W
 K @VRM1,@VRM2
 Q
 ;
DHNHD ; 
 D KAV
 ;;S ST="------------- daiq ----------- " D W
 S ST=" oeaygl : hixtl zegpd:  dpnfd " S PRKOT=1 D W K PRKOT
 D KAV
 ;
 K SHNP,SHNH
 S (SHNP,SHNH)=0
 ;
 F DT=DT1:1:DT2 D
 .S FRST=1
 .S SIBA="" F  S SIBA=$O(@VRM1@(DT,SIBA)) Q:SIBA=""  D
 ..S SIBA1="" F  S SIBA1=$O(@VRM1@(DT,SIBA,SIBA1)) Q:SIBA1=""  D
 ...I FRST D
 ....S ST="" D W S ST="" D W
 ....S ST="---------- "_$ZD(DT,"DD.MM.YY")_" ----------" S WCOLOR="green" D W
 ....S FRST=0
 ...S ST="" D W
 ...S ST=$$HBR^%L1FRM(SIBA1,26)_" ---",WCOLOR="brown" D W
 ...S HZM="" F  S HZM=$O(@VRM1@(DT,SIBA,SIBA1,HZM)) Q:HZM=""  D
 ....S A=$G(^(HZM))
 ....S HNP=$P(A,"*") D
 .....S SHNP=$G(SHNP)+HNP,SHNP(DT)=$G(SHNP(DT))+HNP
 ....S HNH=$P(A,"*",2) D
 .....S SHNH=$G(SHNH)+HNH
 .....S SHNH(DT)=$G(SHNH(DT))+HNH
 ....S ST=$J(HNH,7,2)_" :"_$J(HNP,8,2)_" :"_$J(HZM,7) D W
 .
 .I $D(SHNH(DT))!$D(SHNP(DT)) D
 ..D KAV
 ..S ST=$J($G(SHNH(DT)),7,1)_" :"_$J($G(SHNP(DT)),8,2)_" : "_$ZD(DT,"DD.MM.YY")_" k""dq" D W
 ;
 D KAV
 S ST=$J(SHNH,7,1)_" :"_$J(SHNP,8,2)_" : k""dq" D W
 K @VRM1
 Q
 ;
RKZHNH ;
 D KAV N PRKOT
 S ST=" oeaygl :hixtl zegpd:      daiq      ",PRKOT=1 D W K PRKOT
 D KAV
 ;
 D RKZVRM1^W4MAILZH
 ;
 S (SHNP,SHNH)=0
 F DT=DT1:1:DT2 D 
 .S SIBA="" F  S SIBA=$O(@VRM1@(DT,SIBA)) Q:SIBA=""  D
 ..S SIBA1="" F  S SIBA1=$O(@VRM1@(DT,SIBA,SIBA1)) Q:SIBA1=""  D
 ...S A=$G(^(SIBA1))
 ...S ST="" D W
 ...S HNP=$P(A,"*") S SHNP=SHNP+HNP
 ...S HNH=$P(A,"*",2) S SHNH=SHNH+HNH
 ...S ST=$J(HNH,8,2)_"  "_$J(HNP,10,2)_" :"_$$HBR^%L1FRM(SIBA1,16) D W
 ;
 D KAV
  S ST=$J(SHNH,7,1)_" "_$J(SHNP,10,2)_" : k""dq" D W
  K @VRM1
 Q
 ;
 ;
KOT ;
 N SM1 I '$G(DISP) S SM1=0
 K PRINT S STZ="" D ^W4PCST(STZ,DISP)
 I $G(DISP)!'$D(%MDB("B"))!'$D(%MDP("N")) S (%MDP("B"),%MDP("N"))=""
 S STZ="" D ^W4PCST(STZ,DISP)
 N HD S HD=$G(@$$^W4GL("PL")@("ESEK",1.5))
 I HD="" S HD=$G(@$$^W4GL("PL")@("ESEK",1))
 S HD=$TR(HD,"#_","")
 ;
 I 'DISP D
 .D ^W4MDPPC
 .I $L(HD)<20 S HD=$G(%MDP("B"))_$$CENTRB^%L1FRM(HD)_$G(%MDP("N"))
 ;
 S STZ=HD D ^W4PCST(STZ,DISP)
 S STZ="" D ^W4PCST(STZ,DISP)
 S STZ=$J($TR(@$$^W4GL("PL")@("ESEK",2),"#_",""),32) D ^W4PCST(STZ,DISP)
 S STZ=$J($TR(@$$^W4GL("PL")@("ESEK",4)_" .n.r","#_",""),32) D ^W4PCST(STZ,DISP)
 S STZ="" D ^W4PCST(STZ,DISP)
 Q
 ;
SUM(P1TOT) ;
 D RNGDAT(P1TOT)
 ;
 D ^W4IN
 ;
 D PUT^%W1PRM("W4SUM",0)
 D PUT^%W1PRM("P1TOT",P1TOT)
 ;
 J ^W4SUMDAT(DAT1,DAT2,JB,P1X)
 ;
 F J=1:1:1000 Q:$$GETP^%W1PRM("W4SUM")  H 1 W "."
 Q
 ;
 ;
DMANY(P1TOT,P1X) ;
 N (JB,%ARG,%REM,DISP,P1TOT,P1X)
 ;;K @$$^W4MAIN("VRMSUM")
 I '$D(DISP) S DISP=1
 ;
 I $G(P1X)["SHUL," S P1X("SHUL")=+$P(P1X,",",2),P1X=7
 I $G(P1X)["PART," S P1X("PART")=+$P(P1X,",",2),P1X=8
 I $G(P1X)["ULAM," S P1X("ULAM")=+$P(P1X,",",2),P1X=9
 ;
 D ^W4DMANYC
 ;
 Q
 ;
 ;
RNGDAT(P1TOT) ;
 S DAT1=$P(P1TOT,"-")
 S DAT2=$P(P1TOT,"-",2)
 I DAT2="" S DAT2=DAT1
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 S DAT1=$ZD(DT1,"DD.MM.YY")
 S DAT2=$ZD(DT2,"DD.MM.YY")
 S RNGDAT=$S(DAT1'=DAT2:DAT1_" - "_DAT2,1:DAT1)
 Q
 ;
 ;
INIT ;
 I '$G(JB) S JB=1
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 ;
 I +$$GETP^%W1PRM("MSD")=0 D
 .S %ARG("MSD")=1,MSD=1
 .D PUT^%W1PRM("MSD",1)
 ;
 D PUT^%W1PRM("VP","TELMENU")
 D PUT^%W1PRM("SMALL",1)
 I $G(%ARG("NOSMALL")) D PUT^%W1PRM("NOSMALL",1)
 I $$GETP^%W1PRM("NOSMALL") D PUT^%W1PRM("SMALL",0)
 D ^W4BGBODY
 D CLEAR
 I $G(%ARG("SIMUL"))'="" D PUT^%W1PRM("SIMUL",%ARG("SIMUL"))
 Q
 ;
 ;
CLEAR ;
 D CLEAR^W4SCASK
 K @$$^W4MAIN("TMPS111")
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRM1")
 K @$$^W4MAIN("VRM2")
 K @$$^W4MAIN("VRMASK")
 K @$$^W4MAIN("TMPZ")
 K @$$^W4MAIN("TMPMLZ")
 K @$$^W4MAIN("TMPPOS")
 K @$$^W4MAIN("TMPATAR")
 Q
 ;
CREATE ; 
 N (JB,%ARG)
 S VP="TELMENU" 
 S DAT1=$$GETDAT("MEDATE")
 S DAT2=$$GETDAT("ADDATE")
 ;
 S DOCH=$$GETP^%W1PRM("TELREP") Q:DOCH=""
 ;
 I '$$CSR D CREATE^W4ASK(VP,DOCH) 
 ;
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 N VRM S VRM=$$^W4MAIN("VRM") K @VRM
 D GLBL^W4TELMLZ
 ;
 F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .N VT S VT="" F  S VT=$O(@GLBL@(VT)) Q:VT=""  D
 ..S MLZ="" F  S MLZ=$O(@GLBL@(VT,1,MLZ)) Q:MLZ=""  I $G(^(MLZ)) D
 ...I DOCH["MLZ",$L(MLZ)<5 Q
 ...I DOCH["MSH",$L(MLZ)=5 Q
 ...S @VRM@(MLZ)=""
 ;
 N N,MLZ,NM S N=""
 S MLZ=""
 K @$$^W4MAIN("TMPMLZ")
 N N S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S NM=""
 .I DOCH["MLZ" S NM=$$^W4NAME(N)
 .I DOCH["MSH" S NM=$G(@$$^W4GL("P1SL")@(N))
 .Q:NM=""
 .S IND=$$ENG^%L1FRM($$INV^%L1FRM(NM),10)_"_"_$J(N,5)
 .S @$$^W4MAIN("TMPMLZ")@(IND)=NM
 ;
 K @VRM
 Q
 ;
 ;
SHOW(N,DOCH)
 S N=$$DOP^W4NAME(N)
 I '$$GET1^W4LEVPR(N,"PAIL") Q 0
 I DOCH["MLZ",'$$OVTIP^W4HZGMLZ(N),'$$MNL^W4SETSUG(N) Q 0
 I DOCH["MSH",'$$MKBL^W4SETSUG(N) Q 0
 Q 1
 ;
GETDAT(DATID) ;
 I $$CSR Q $G(%ARG(DATID))
 I $G(%ARG("VZ"))="ASK"!($$GETP^%W1PRM("VZ")="ASK") Q $$GET^W4TMPANS("TELMENU",DATID)
 Q $G(@$$^W4MAIN("VRMASK")@(DATID))
 ;
P1X(P1X) ;
 I P1X["SHUL," S P1X=7,P1X("SHUL")=+$P(P1X,",",2)
 Q
 ;
CSR(STAM) ; 
 I $G(%ARG("CODREP"))'="" Q 1
 Q 0
 ;
 ;
DOP(DOCH) 
 N PRM S PRM=""
 I $$CSR,$G(%ARG("DOP")) Q $G(%ARG("DOP"))
 ;
 I DOCH="TBL" D
 .S PRM=$$GET^W4TMPANS("TELMENU","CHOICETABLE")
 ;
 I DOCH="POS" D
 .S PRM=$$GET^W4TMPANS("TELMENU","CHOICEPOSITION")
 ;
 I DOCH="ULM" D
 .S PRM=$$GET^W4TMPANS("TELMENU","CHOICEATAR")
 ;
 I DOCH["MLZ" D
 .S PRM=$$GET^W4TMPANS("TELMENU","CHOICEWAITER")
 ;
 I DOCH["MSH" D
 .S PRM=$$GET^W4TMPANS("TELMENU","CHOICEMESSENGER")
 ;
 Q PRM 
 ;
 ;
PRINT(PRM) ; 
 N (JB,%ARG,%REM,PRM) 
 S DOCH=$P(PRM,";") 
 S %ARG("CODREP")=DOCH
 S %ARG("MEDATE")=$P(PRM,";",2) 
 S %ARG("ADDATE")=$P(PRM,";",3) 
 S %ARG("DOP")=$P(PRM,";",4) 
 S %ARG("PRINT")=1 
 Q $$W4TELREP(DOCH,0) 
 ;
PRINT1(PRM)
 S RES=$$PRINT(PRM)
 Q
 ;
DIVDOP(DOCH) ; 
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style=""font-size:"_$$^W3FSZ(12)_""" >",!
 W "<br>",!
 I DOCH["MLZ" W $$^%W1DICT("CHOICEWAITER")
 I DOCH["MSH" W $$^%W1DICT("CHOICEMESSENGER")
 I DOCH["TBL" W $$^%W1DICT("CHOICETABLE")
 I DOCH["POS" W $$^%W1DICT("CHOICEPOSITION")
 I DOCH["ULM" W $$^%W1DICT("CHOICEATAR")
 W " "
 D DOP^W4CSRREP(DOCH)
 W " &nbsp;&nbsp;"
 W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" style=""color:green"" onClick=""ClickDop()"" />"
 W "</div>",!
 Q
 ;
 ;
ZRS(DT1,DT2) ; 
 N (JB,%ARG,DT1,DT2,DISP)
 S GLOB=$$^W4GL("Z1")_"(DAT)"
 S (TOT,TOTH)=0
 I '$G(DISP) D ^W4MDPPC
 ;
 S ST="" D W
 S ST=$ZD(DT2,"DD.MM.YY")_" cr "_$ZD(DT1,"DD.MM.YY")_" -n m- Z fekix  " D W
 S ST="" D W
 D KAV
 S ST="  dtwd  :  oeict :   jix`z  :  Z  ",PRKOT=1 D W K PRKOT
 D KAV
 ;
 F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .S N1="" F  S N1=$O(@GLOB@(N1)) Q:N1=""  K Z D  ; -- N1 - NP OF ^Z1
 ..S NZ=N1
 ..S TIME=$G(^(N1))
 ..S TRH=$P(TIME,"\")
 ..I TRH="" S TRH=$ZD(DT,"DD.MM.YY")
 ..S SHAA=$P(TIME,"\",2)
 ..I SHAA["^" S SHAA=$P(SHAA,"^")
 ..S N2="" F  S N2=$O(@GLOB@(N1,N2)) Q:N2=""  D  ; -- N2 - SUG TS
 ...I N2'="MTB" S Z(N2)=$G(^(N2,1))
 ...I N2="MTB" D
 ....S N3="" F  S N3=$O(@GLOB@(N1,N2,N3)) Q:N3=""  S Z("MTB",N3)=$G(^(N3))
 ..
 ..S Z("V")=0 F J=1:1:9 D
 ...;;I J=$$GFC^W4VT,$$PAPJ^W4PRM Q
 ...S Z("V")=Z("V")+$G(@("Z(""V"_J_""")"))
 ..
 ..S Z("A")=$G(Z("F"))+$G(Z("G"))+$G(Z("V"))+$G(Z("MP"))+$G(Z("GFC"))
 ..
 ..I '$$^W4TIPPD(DT) D
 ...S Z("A")=Z("A")-$G(Z("T"))
 ..
 ..S TOT=TOT+Z("A")
 ..S TOTH=TOTH+$G(Z("H"))
 ..S ST=$J($G(Z("H")),8,2)_" : "_$J(Z("A"),8,2)_" : "_$ZD(DT,"DD.MM.YY")_" : "_$J(NZ,5) D W
 ;
 D KAV
 ;
 I $G(DISP) D
 .S ST=$J(TOTH,9,2)_" : "_$J(TOT,9,2)_" : k""dq :       " D W
 .S ST=$J(TOTH+TOT,9,2)_" :       : zexikn k""dq :      " D W
 .S %ARG("MIN2DV",2)=""
 .S %ARG("COLOR",2)="GRED"
 .S %ARG("COLOR",3)="GREY"
 ;
 I '$G(DISP) D
 .S ST=$J(TOTH,8,2)_" : "_$J(TOT,8,2)_" : k""dq   " D W
 .S ST=$J(TOTH+TOT,8,2)_" : zexikn k""dq   " D W
 .D ^W4CUT(PRINT,$G(%MDP("CUT")))
 ;
 Q
 ;
 ;
S1PC ; 
 N TMPS111 D TMPS111
 N PRINT,TXT,%MDP
 D ^W4MDPPC Q:$G(PRINT)=""
 I '$D(SM1) S SM1=1
 I '$D(GWPC) S GWPC=39
 ;
 N N S N="" F  S N=$O(@TMPS111@(N)) Q:N=""  I N S TXT=$G(^(N)) D
 .D
 ..I TXT[":" D  Q
 ...N L,VL S VL=$P(TXT,":"),L=$L(VL) I L<8 S L=8
 ...N TX S TX=$P(TXT,":",2,20)
 ...D DLG^%L1FRM(TX,GWPC-L-3)
 ...S TXT=$J(VL,L)_" : "_%CHAST(1,1) D S1^W4PCST
 ...N J F J=2:1 Q:'$D(%CHAST(1,J))  D
 ....S TXT=$J("",L)_"   "_%CHAST(1,J) D S1^W4PCST
 ..
 ..S TXT=$$HBR^%L1FRM(TXT,GWPC)
 ..D S1^W4PCST
 .
 .I '$D(S1PC("NOSPACE")) S TXT="" D S1^W4PCST
 ;
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
 ;
TMPS111 ; 
 S TMPS111=$$^W4MAIN("TMPS111")
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
