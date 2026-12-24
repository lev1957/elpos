W4CSHLV2 ; [ 17.06.26 10:53 ] [ 15.01.26 00:58 ] [ 14.01.26 17:18 ] 
 N (JB,%ARG,%REM,DT,TIM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 D ^%W1ARG
 I '$G(DT) S DT=+$H
 I '$G(TIM) D
 .S TIM=$O(@$$GL@(DT,""),-1)
 ;
 N A S A=$G(@$$GL@(DT,TIM))
 ;
 D ^W4BCK
 D
  .W "<p></p>",!
  .W "<table style=""font-size:"_$$^W3FSZ(16)_""" width=""35%"" border=""0"" >",!
  . W "<tr>"
  .  W "<td>"_$$^%W1DICT("DATE")_" : "_$$RKV($ZD(DT,"DD.MM.YY"))_"</td>"
  .  S TIME=$$T^%L1TIME(TIM)
  .  W "<td>"_$$^%W1DICT("TIME")_" : "_TIME_"</td>"
  . W "</tr>",! 
  .W "</table>",!
 ;
 D TBL
 ;
BUTSBM ;
 W "<br><br>",!
 D ^W4BTN("CSRPRINT","Print2CSR('"_DT_"','"_TIM_"')","blue")
 W $$NBSP^%L1FRM(7)
 D ^W4BCK
 W "</div>",!
 Q
 ;
 ;
TBL ;
  S TOTAL=0
  W "<table id=""TblCash"" align=""center"" cellspacing=""10"" >"
   ;
   W "<tr>",!
    W "<th></th>"
    W "<th>"_$$^%W1DICT("QUANT")_"</th>"
    W "<th>"_$$^%W1DICT("SUM")_"</th>"
    W "<th>"_$$^%W1DICT("FOND")_"</th>"
    W "<th>"_$$^%W1DICT("DIF")_"</th>"
   W "</tr>",!
   ;
   F II=100,50,20 D 
   .W "<tr>"
   . W "<td "_$$STYLE1_">"_$$^%W1DICT("S"_II)_"</td>"
   . W "<td class=""green"">"_$$QN("S"_II)_"</td>"
   . S SUM=$$SUM("S"_II)
   . S TOTAL=TOTAL+SUM
   . W "<td class=""green"">"_SUM_"</td>"
   . W "<td "_$$STYLE1_">"_$$QN("P"_II)_"</td>"
   . W "<td>"_$$DIF("S"_II,"P"_II)_"</td>"
   .W "</tr>",!
   ;
   ;
   F II="10","05","02","01","050","010" D 
   .W "<tr>"
   . W "<td "_$$STYLE1_">"_$$^%W1DICT("M"_II)_"</td>"
   . W "<td class=""green"">"_$$QN("M"_II)_"</td>"
   . S SUM=$$SUM("M"_II)
   . S TOTAL=TOTAL+SUM
   . W "<td class=""green"">"_SUM_"</td>"
   . W "<td "_$$STYLE1_">"_$$QN("P"_II)_"</td>"
   . W "<td>"_$$DIF("M"_II,"P"_II)_"</td>"
   .W "</tr>",!
   ;
   W "<tr style=""font-size:"_$$^W3FSZ(16)_";background-color:yellow;font-weight:bold"">"
    W "<td colspan=""2"">"_$$^%W1DICT("TOTAL")_"</td>"
    W "<td style=""font-size:"_$$^W3FSZ(18)_""">"
     W $J(TOTAL,2,2)
    W "</td>"
   W "</tr>",!
   ;
 W "</table>",!
 Q
 ;
 ;
STYLE1(STAM) ;
 Q " style=""font-size:"_$$^W3FSZ(14)_""" "
 ;
STYLE2(STAM) ;
 Q " style=""background-color:yellow;font-weight:bold;font-size:"_$$^W3FSZ(16)_""" "
 ;
 ;
RKV(VL,FSZ) ;
 I '$G(FSZ) S FSZ=16
 Q "<span style=""font-size:"_$$^W3FSZ(FSZ)_";color:green"">"_VL_"</span>"
 ;
 ;
QN(VL) ;
 N A S A=$G(@$$GL@(DT,TIM))
 N STR S STR=$$STR^W4CSHLV1
 N OK S OK=0
 N I F I=1:1:$L(STR,"\") I VL=$P(STR,"\",I) S OK=I Q
 I OK Q $P(A,"\",OK)
 Q 0
 ;
SUM(VL) ;
 N QN S QN=$$QN(VL)
 N AL S AL=$E(VL,2,20) I $E(AL)=0,$L(AL)=3 S AL=AL*.01
 Q $J(QN*AL,2,2)
 ;
DIF(INDQN,INDP)
 N QN1,QN2
 S QN1=$$QN(INDQN)
 S QN2=$$QN(INDP)
 N DIF S DIF=QN1-QN2
 I DIF<0 Q "<span dir=""LTR"" style=""color:red;font-size:"_$$^W3FSZ(14)_"""> "_DIF_"</span>" 
 I DIF>0 Q "<span dir=""LTR"" style=""color:green;font-size:"_$$^W3FSZ(14)_"""> +"_DIF_"</span>" 
 Q ""
 ;
PRINT(PRM)
 N (JB,%ARG,PRM)
 D ^%L1TS
 ;;S ^AA("W4CSHLV2-PRINT","PRM")=PRM
 S DT=$P(PRM,"^")
 S TIM=$P(PRM,"^",2)
 ;
 D ^W4MDPPC ; --> PRINT,MDP
 ;
 ;;S ^AA("W4CSHLV2-PRINT","PRINT")=PRINT
 S ST=$G(%MDP("B"))_$TR("nmc nfub, nzuni",TS0,TSS)_$G(%MDP("N"))
 D PCST1(PRINT,ST)
 D PCSP
 ;
 D FMT($ZD(DT,"DD.MM.YY"),"jix`z")
 D FMT($$T^%L1TIME(TIM),"dwtd onf")
 D PCSP
 D PCKAV
 D PCSP
 ;
 S A=$G(@$$GL@(DT,TIM))
 D PRS^W4CSHLV1(A)
 ;
 S SUM=0
 ;;S TX=$J(200*S200,2,2)_" = 200 * "_$J(+S200,3)
 ;;S SUM=SUM+(200*S200)
 ;;D FMT(TX,"g""y 200 zexhy")
 S TX=$J(100*S100,2,2)_" = 100 * "_$J(+S100,3)
 S SUM=SUM+(100*S100)
 D FMT(TX,"g""y 100 zexhy")
 S TX=$J(50*S50,2,2)_" =  50 * "_$J(+S50,3)
 S SUM=SUM+(50*S50)
 D FMT(TX,"g""y 50 zexhy")
 S TX=$J(20*S20,2,2)_" =  20 * "_$J(+S20,3)
 S SUM=SUM+(20*S20)
 D FMT(TX,"g""y 20 zexhy")
 S TX=$J(10*M10,2,2)_" =  10 * "_$J(+M10,3)
 S SUM=SUM+(10*M10)
 D FMT(TX,"g""y 10 zerahn")
 ;
 S TX=$J(5*M05,2,2)_" =   5 * "_$J(+M05,3)
 S SUM=SUM+(5*M05)
 D FMT(TX,"g""y 5 zerahn")
 S TX=$J(2*M02,2,2)_" =   2 * "_$J(+M02,3)
 S SUM=SUM+(2*M02)
 D FMT(TX,"g""y 2 zerahn")
 ;
 S TX=$J(1*M01,2,2)_" =   1 * "_$J(+M01,3)
 S SUM=SUM+M01
 D FMT(TX,"g""y 1 zerahn")
 ;
 S TX=$J(0.5*M050,2,2)_" =   0.5 * "_$J(+M050,3)
 S SUM=SUM+(.5*M050)
 D FMT(TX,"g""y 0.5 zerahn")
 ;
 S TX=$J(0.1*M010,2,2)_" =   0.1 * "_$J(+M010,3)
 S SUM=SUM+(0.1*M010)
 D FMT(TX,"g""y 0.1 zerahn")
 ;
 D PCSP
 D PCKAV
 D FMT($G(%MDP("B"))_$J(SUM,10,2)_$G(%MDP("N")),"k""dq","B")
 D PCSP
 ;
 D CUT
 ;
 Q
 ;
 ; 
FMT(TX1,TX2,PR) ;
 N ST,WD1
 S WD1=$$WD1
 I $G(PR)["B" S WD1=WD1-$L(TX1)
 ;
 I $G(PR)["H" D  Q
 .S ST=$$HBR^%L1FRM($TR(TX1,TS0,TSS),WD1)_" : "_$J(TX2,$$WD2) D PCST
 ;
 S ST=$J(TX1,WD1)_" : "_$J(TX2,$$WD2) D PCST
 Q
 ;
PCSP N ST
 S ST="" D PCST
 Q
 ;
PCKAV ; 
 S ST=$TR($J("",$$WD1+$$WD2+3)," ","-")
 D PCST
 Q
 ;
PCST ;
 S ST=$J("",$$SM)_$TR(ST,TS0,TSS)
 D PCST1(PRINT,ST)
 Q
PCST1(PRINT,ST) ;
 S @$$^W4PC@(PRINT,$ZP(@$$^W4PC@(PRINT,""))+1)=$E(ST,1,255)
 Q
 ;
CUT ;
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
WD1(STAM) ;
 Q 20
 ;
WD2(STAM) ;
 Q 15
 ;
SM(STAM) ;
 Q 0
 ;
GL(STAM) ; 
 Q $$GL^W4CSHLV1
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
