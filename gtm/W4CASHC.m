W4CASHC ; [ 06.03.26 04:44 ] [ 27.01.26 10:52 ] [ 21.01.26 13:15 ] 
 N (JB,%ARG,%REM,DT,POS,SEC)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $$HFKD=3,'$$VIEW S RES=$$LEVELS^W4CASHC(+$H,$P($H,",",2))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
  ;
 I $G(%ARG("FIRST")) D KILL^%W1PRM("VIRTKB")
 D ^%W1ARG
 ;
 I '$$VIEW D
 .S DT=+$H
 .S POS=$$MYDVN
 .S SEC=$$INDH
 ;
 I $$VIEW,$$CSHPOS^W4PRM D
 .N A S A=$G(@$$GL@(POS,SEC))
 .S DT=$E(SEC,1,5)
 ;
 D
  .W "<br>"
  .W "<table style=""font-size:"_$$^W3FSZ(16)_""" width=""35%"" border=""0"" >",!
  . W "<tr>"
  .  I '$$CSHPOS^W4PRM W "<td>"_$$^%W1DICT("DATE")_" : "_$$RKV($ZD(DT,"DD.MM.YY"))_"</td>"
  .  W "<td>"_$$^%W1DICT("POSNUMBER")_" : "_$$RKV(POS)_"</td>"
  .  N TIME S TIME="" I SEC?10N D
  ..  S TIME=$ZD($E(SEC,1,5),"DD.MM.YY")
  ..  S TIME=TIME_" "_$$T^%L1TIME($E(SEC,6,10))
  .  I SEC?5N S TIME=$$T^%L1TIME(SEC)
  .  W "<td>"_$$^%W1DICT("TIME")_" : "_TIME_"</td>"
  . W "</tr>",! 
  .W "</table>",!
 ;
 I '$$VIEW,$$HFKMZM1 D VVMZM W "</div>",! Q
 ;
 I '$$VIEW D
 .W "<br>",!
 .
 .W "<input type=""button"" id=""virtkbtn"" class=""btnrnd"" "
 .I $G(%ARG("FIRST")) D
 ..W " value="""_$$^%W1DICT("SHOWVIRTKB")_""" "
 .W " "_$$^W4TOUCH_"=""VirtKB()"" style=""color:blue"" />",!
 .W "<br><span id=""virtmsg"" style=""color:brown;"_$$FONTFM^W3CSS_"""></span>"
  ;
 W "<br><br>",!
  S K=1
  S WORD="WHOCOUNT"
  I $$HFKD,$$HFKD'=3 S WORD="WHOINVEST"
  I $$HFKD,$$HFKD=3 S WORD="WHOCOLLECT"
  ;
  D INPABC(K,WORD,"WHO",16)
  ;
  S K=K+1
  W $$NBSP^%L1FRM(5)
  ;
  D INPABC(K,"COMMENT","COMMENT",16)
  W "<br><br>",!
 D
 .I '$$CSHPOS^W4PRM D COUNT Q  ; -- SFIRA SHEL COL HAKUPOT YAHAD
 .
 .I $$CSHPOS^W4PRM D  Q  ; -- SFIRA SHEL COL KUPA BRNIFRAD
 ..W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""20"" >",!
 .. W "<tr>",!
 ..  W "<td width=""25%"">" D ^W4CSHPOS W "</td>"
 ..  W "<td width=""50%"">" D COUNT W "</td>"
 ..  W "<td width=""25%"">"  D TAKEADD W "</td>"
 .. W "</tr>",!
 ..W "</table>",!
 ;
BUTSBM ;
 W "<br><br>",!
 ;
 I '$$VIEW D ^W4SBMBCK
 ;
 I $$VIEW D
 .D ^W4BTN("CSRPRINT","Print2CSR('"_DT_"','"_POS_"','"_SEC_"')","blue")
 .W $$NBSP^%L1FRM(7)
 .D ^W4BTN("BACK","Back()","red")
 ;
 W "</div>",!
 Q
 ;
 ;
INPABC(K,TX,ID,FSZ)
  I $G(FSZ)<11 S FSZ=16
  W "<span style=""font-size:"_$$^W3FSZ(+FSZ)_""">"_$$^%W1DICT(TX)_"</span>"
  W $$NBSP^%L1FRM(3)
  ;
  I '$$VIEW D
  .W "<input type=""text"" id="""_ID_""" size="""_$$LN(K)_""" style=""font-size:"_$$^W3FSZ(FSZ)_""" "
  . W " tabindex="""_K_""" "
  . W " onFocus=""ShowVirtKB(this,'MTB','H','"_$$LN(K)_"','"_K_"')"" "
  .W ">",!
  ; 
  I $$VIEW D
  .W $$RKV($$H2U^%L1FRM($$VL(K)))
 Q
 ;
 ;
INP(ID,K) ;
 N ST
 ;
 I '$$VIEW D
 .S ST="<input type=""text"" id="""_ID_""" onKeyUp=""OnKeyUp('"_ID_"')"" "
 .S ST=ST_"onFocus="""_$$THIS(ID)_".select();ShowVirtKB("_$$THIS(ID)_",'MTB','"_$$TYP(K)_"','"_$$LN(K)_"','"_K_"')"" "
 .S ST=ST_" tabindex="""_K_""" "
 .S ST=ST_" value="""" "
 .S ST=ST_"style=""font-size:"_$$^W3FSZ(18)_""" size="""_$$LN(K)_""" >"
 ;
 I $$VIEW D
 .S ST=$$RKV($$VL(K))
 ;
 Q ST
 ;
 ;
INP1(K) ;
 N ST,I,ID
 S ID=$P($T(TB+K),";",2)
 ;
 I '$$VIEW D
 .S ST="<input type=""text"" id="""_ID_""" onKeyUp=""OnKeyUp('"_ID_"')"" "
 .S ST=ST_"onFocus=""this.style.backgroundColor='lightyellow';this.select();ShowVirtKB(this,'TB','"_$$TYP1(K)_"','"_$$LN1(K)_"','"_K_"')"" "
 .S ST=ST_" onBlur =""this.style.backgroundColor='white';this.setSelectionRange(0,0)"" "
 .S ST=ST_" size="""_$$LN1(K)_""" "
 .S ST=ST_" tabindex="""_(12+K)_""" "
 .S ST=ST_"style=""font-size:"_$$^W3FSZ(18)_""" size="""_$$LN1(K)_""" >"
 ;
 I $$VIEW D
 .S ST=$$RKV($$VL1(K))
 ;
 Q ST
 ;
 ;
 ;
COUNT ;
  S TOTAL=0
  N PRMZV S PRMZV=0
  D
  .N DT,TIM,A,STR
  .S DT=+$H
  .I '$$VIEW S TIM=$O(@$$^W4GL("W4CSHLVL")@(DT,""),-1)
  .I '$$VIEW,$$DIF^%L1TIME($H,DT_","_TIM)>5 Q
  .I $$VIEW S TIM=$O(@$$^W4GL("W4CSHLVL")@(DT,$G(%ARG("SEC"))),-1)
  .I $G(TIM)="" S TIM=$P($H,",",2)
  .S PRMZV=1
  .S A=$G(@$$^W4GL("W4CSHLVL")@(DT,+TIM))
  .S STR="SUMC\SUMS\STACK\DRAWER\PRINCIPAL\MM010\MM050\MM01\MM02\MM05\MM10\MS20\MS50\MS100"
  .D PRS^%L1FRM(A,STR,"\")
  ;
  W "<table id=""TblCashC"" align=""center"" cellspacing=""10"" >"
   S K=K+1
   I $$HFKD'=2,$$HFKD'=3 D
   .W "<tr>"
   . W "<td "_$$STYLE1_" >"_$$^%W1DICT("S200")_"</td>"
   . W "<td>"_$$INP("S200",K)_"</td>"
   . W "<td>"_$$SUM("S200S",K)_"</td>"
   .W "</tr>",!
   ;
   W "<tr>"
    W "<td "_$$STYLE1_">"_$$^%W1DICT("S100")_"</td>"
    S K=K+1
    W "<td>"_$$INP("S100",K)_"</td>"
    W "<td>"_$$SUM("S100S",K)_"</td>"
    I $$HFKD=3,PRMZV D 
    . W "<td "_$$CLMAX("S100")_" >"_MS100_"</td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td "_$$STYLE1_">"_$$^%W1DICT("S50")_"</td>"
    S K=K+1
    W "<td>"_$$INP("S50",K)_"</td>"
    W "<td>"_$$SUM("S50S",K)_"</td>"
    I $$HFKD=3,PRMZV D 
    . W "<td "_$$CLMAX("S50")_">"_MS50_"</td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td "_$$STYLE1_">"_$$^%W1DICT("S20")_"</td>"
    S K=K+1
    W "<td>"_$$INP("S20",K)_"</td>"
    W "<td>"_$$SUM("S20S",K)_"</td>"
    I $$HFKD=3,PRMZV D 
    . W "<td "_$$CLMAX("S20")_" >"_MS20_"</td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td "_$$STYLE1_">"_$$^%W1DICT("M10")_"</td>"
    S K=K+1
    W "<td>"_$$INP("M10",K)_"</td>"
    W "<td>"_$$SUM("M10S",K)_"</td>"
    I $$HFKD=3,PRMZV D 
    . W "<td "_$$CLMAX("M10")_" >"_MM10_"</td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td "_$$STYLE1_">"_$$^%W1DICT("M05")_"</td>"
    S K=K+1
    W "<td>"_$$INP("M05",K)_"</td>"
    W "<td>"_$$SUM("M05S",K)_"</td>"
    I $$HFKD=3,PRMZV D 
    . W "<td "_$$CLMAX("M05")_">"_MM05_"</td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td "_$$STYLE1_">"_$$^%W1DICT("M02")_"</td>"
    S K=K+1
    W "<td>"_$$INP("M02",K)_"</td>"
    W "<td>"_$$SUM("M02S",K)_"</td>"
    I $$HFKD=3,PRMZV D 
    . W "<td "_$$CLMAX("M02")_">"_MM02_"</td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td "_$$STYLE1_" >"_$$^%W1DICT("M01")_"</td>"
    S K=K+1
    W "<td>"_$$INP("M01",K)_"</td>"
    W "<td>"_$$SUM("M01S",K)_"</td>"
    I $$HFKD=3,PRMZV D 
    . W "<td "_$$CLMAX("M01")_">"_MM01_"</td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td "_$$STYLE1_" >"_$$^%W1DICT("M050")_"</td>"
    S K=K+1
    W "<td>"_$$INP("M050",K)_"</td>"
    W "<td>"_$$SUM("M050S",K)_"</td>"
    I $$HFKD=3,PRMZV D 
    . W "<td "_$$CLMAX("M050")_">"_MM050_"</td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td "_$$STYLE1_" >"_$$^%W1DICT("M010")_"</td>"
    S K=K+1
    W "<td>"_$$INP("M010",K)_"</td>"
    W "<td>"_$$SUM("M010S",K)_"</td>"
    I $$HFKD=3,PRMZV D 
    . W "<td "_$$CLMAX("M010")_">"_MM010_"</td>"
   W "</tr>",!
   ;
   W "<tr style=""font-size:"_$$^W3FSZ(16)_";background-color:yellow;font-weight:bold"">"
    W "<td colspan=""2"">"_$$^%W1DICT("TOTAL")_"</td>"
    W "<td style=""font-size:"_$$^W3FSZ(18)_""">"
     I '$$VIEW W $$SUM("TOTAL") S %ARG("COUNT")=$$SUM("TOTAL")
     I $$VIEW W $J(TOTAL,2,2) S %ARG("COUNT")=TOTAL
    W "</td>"
   W "</tr>",!
   ;
 W "</table>",!
 Q
 ;
 ;
SUM(ID,K) ;
 N ST
 I '$$VIEW D
 .S ST="<input type=""text"" id="""_ID_""" "
 .S ST=ST_"style=""font-size:"_$$^W3FSZ(18)_""" "
 .I $G(K) S ST=ST_" value="""_+$$VL(K)_""" "
 .S ST=ST_" size=""6"" readonly=""readonly"" >"
 ;
 ;;S ^AA("W4CASHC","ID")=ID
 ;;S ^AA("W4CASHC","ID","K")=$G(K)
 I $$VIEW D
 .N VL,SUM S VL=$$VL(K) 
 .N FLD S FLD=$E(ID,2,20)
 .S SUM=FLD*VL 
 .I $E(FLD)="0"&($E(FLD,3)=0) S SUM=SUM*.01
 .S TOTAL=TOTAL+SUM
 .S ST=$$RKV($J(SUM,2,2))
 ;
 Q ST
 ;
 ;
STYLE1(STAM) ;
 Q " style=""font-size:"_$$^W3FSZ(14)_""" "
 ;
STYLE2(STAM) ;
 Q " style=""background-color:yellow;font-weight:bold;font-size:"_$$^W3FSZ(16)_""" "
 ;
VIRTKB(STAM) ;
 I $$GETP^%W1PRM("VIRTKB") Q 1
 Q 0
 ;
SWITCHVIRTKB(STAM) ;
 N VKB S VKB=$$GETP^%W1PRM("VIRTKB")
 S VKB=1-VKB
 D PUT^%W1PRM("VIRTKB",VKB)
 I VKB=1 Q "HIDEVIRTKB"
 Q "SHOWVIRTKB"
 ;
 ;
SBM(PRM) ;
 N (JB,%ARG,PRM)
 S HFKD=$P(PRM,"~")
 S PRM=$P(PRM,"~",2,200)
 D PRS(PRM,"^")
 ;
 S WHO=$$INVH^%L1FRM($$CNWEB^%L1FRM(WHO))
 I WHO="",'$$HFKMZM1 Q "NOWHOCOUNT"
 S CMNT=$$INVH^%L1FRM($$CNWEB^%L1FRM(CMNT))
 S ST=WHO_"\"_CMNT
 ;
 I '$$HFKMZM1 D
 .;            3        4        5       6       7       8      9       10
 .S ST=ST_"\"_S200_"\"_S100_"\"_S50_"\"_S20_"\"_M10_"\"_M05_"\"_M02_"\"_M01
 .;            11        12        13        14      15       16        18     19
 .S ST=ST_"\"_SOLD_"\"_CASH0_"\"_TAKED_"\"_ADDED_"\"_HZ1_"\"_HZ2_"\\"_M050_"\"_M010
 .N ITRA S ITRA=$$SUM^W4CASH(ST)-TAKED+ADDED
 .S $P(ST,"\",17)=ITRA
 ;
 I $$HFKMZM1 D
 .N SUM S SUM=$P(PRM,"^",3)
 .I SUM["+"!(SUM["-")!(SUM["*") X "S SUM="_SUM
 .S $P(ST,"\",17)=SUM
 ;
 I '$$SUM^W4CASH(ST) Q "HFKSUMZERO"
 ;
 ;;S ^AA("W4CASHC","SBM","GL")=$$GL
 ;
 S RES=0
 ;
 I $$HFKD=2 D  ; -- RCNFG OF SMAST CASH
 .D RCNFG(ST,2)
 ;
 I $$HFKD=3 D  ; -- 
 .D ARMCOLLECT(ST)
 .;;D RCNFG(ST,3)
 ;
 I RES=0!(RES=200) D
 .I $$HFKD S @$$GL@(+$H,$$MYDVN,$P($H,",",2))=ST Q
 .I '$$CSHPOS^W4PRM S @$$GL@(+$H,$$MYDVN,$P($H,",",2))=ST Q
 .I $$CSHPOS^W4PRM D  Q
 ..S @$$GL@($$MYDVN,$$INDH)=ST
 ;
 Q RES
 ;
 ;
IND(LB,K) ;
 Q $P($T(@LB+K),";",2)
 ;
INDH(STAM) ;
 Q +$H_$TR($J($P($H,",",2),5)," ",0)
 ;
TYP(K) ;
 Q $P($T(MTB+K),";",3)
 ;
LN(K) ;
 Q $P($T(MTB+K),";",4)
 ;
IK(K) ;
 N A,IND S A=$T(MTB+K)
 I $P(A,";",6) Q $P(A,";",6)
 Q K
 ;
VL(K) ;
 I $$HFKD!'$$CSHPOS^W4PRM Q $P($G(@$$GL@(DT,POS,+SEC)),"\",$$IK(K))
 Q $P($G(@$$GL@(POS,SEC)),"\",$$IK(K))
 ;
MTB ;
 ;WHO;H;15;
 ;COMMENT;H;45;
 ;S200;N;3;
 ;S100;N;3;;4
 ;S50;N;3;;5
 ;S20;N;3;;6
 ;M10;N;3;;7
 ;M05;N;3;;8
 ;M02;N;3;;9
 ;M01;N;3;;10
 ;M050;N;3;;18
 ;M010;N;4;;19
 ;;
 Q  ; 
 ;
IND1(K) ;
 Q $P($T(TB+K),";",2)
 ;
TYP1(K) ;
 Q $P($T(TB+K),";",3)
 ;
LN1(K) ;
 Q $P($T(TB+K),";",4)
 ;
VL1(K) ;
 N I S I=$P($T(TB+K),";",5) I I="" Q 0
 Q $J($P($G(@$$GL^W4CASH@(POS,SEC)),"\",I),2,2)
 ;
TB ;
 ;TAKED;N;7;13;
 ;ADDED;N;7;14;
 ;;
 Q  ; 
 ;
GETPREV(PRM) ;
 N K,ACT,LB
 S K=$P(PRM,";")
 S ACT=$P(PRM,";",2)
 S LB=$P(PRM,";",3)
 I ACT="UP",K'>1 Q ""
 I ACT="UP" Q $$IND(LB,K-1)
 I $$IND(LB,K+1)="" Q ""
 Q $$IND(LB,K+1)
 ;
VIEW(STAM) ;
 Q '$G(%ARG("NEW"))
 ;
RKV(VL,FSZ) ;
 I '$G(FSZ) S FSZ=16
 Q "<span style=""font-size:"_$$^W3FSZ(FSZ)_";color:green"">"_VL_"</span>"
 ;
 ;
PRINT(PRM)
 N (JB,%ARG,PRM)
 D ^%L1TS
 S DT=$P(PRM,"^")
 S POS=$P(PRM,"^",2)
 S SEC=$P(PRM,"^",3)
 ;
 I $$CSHPOS^W4PRM S A=$G(@$$GL@(POS,SEC))
 I $$HFKD!'$$CSHPOS^W4PRM S A=$G(@$$GL@(DT,POS,SEC))
 D PRS(A,"\")
 ;
 D ^W4MDPPC ; --> PRINT,MDP
 ;
 S ST=$G(%MDP("B"))_$TR(" onefn zxitq g""ec",TS0,TSS)_$G(%MDP("N"))
 D PCST1(PRINT,ST)
 D PCSP
 ;
 D FMT($ZD(DT,"DD.MM.YY"),"jix`z")
 D FMT(POS,"dcnr")
 D FMT($$T^%L1TIME(SEC),"dwtd onf")
 D FMT(WHO,"xteqd my","H")
 D FMT(CMNT,"dxrd","H")
 D PCSP
 D PCKAV
 D PCSP
 ;
 I $$CSHPOS^W4PRM D
 .D FMT("","onefna zexikn")
 .D PCSP
 .D FMT(HZ1,"dpnfdn")
 .D FMT(HZ2,"dpnfd cr")
 .D PCSP
 .D FMT($J(CASH0,2,2),"zexikn iptl onefn")
 .D FMT($J(SOLD,2,2),"onefna xknp")
 .D PCSP
 .D FMT($G(%MDP("B"))_$J(CASH0+SOLD,2,2)_$G(%MDP("N")),"onefn k""dq")
 .D PCKAV
 .D PCSP
 ;
 D FMT("","dxitq")
 D PCSP
 S SUM=0
 S TX=$J(200*S200,2,2)_" = 200 * "_$J(+S200,3)
 S SUM=SUM+(200*S200)
 D FMT(TX,"g""y 200 zexhy")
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
 S SUM=SUM+(.1*M010)
 D FMT(TX,"g""y 0.1 zerahn")
 ;
 D PCSP
 D PCKAV
 D FMT($G(%MDP("B"))_$J(SUM,10,2)_$G(%MDP("N")),"k""dq","B")
 D PCSP
 ;
 I $$CSHPOS^W4PRM D
 .D FMT($J(CASH0+SOLD-SUM,2,2),"yxtd")
 .D PCSP
 .D FMT($J(TAKED,2,2),"dcwtdl gwlp")
 .D FMT($J(ADDED,2,2),"dxibnl sqep")
 .D PCSP
 .D FMT($G(%MDP("B"))_$J(SUM+TAKED-ADDED,2,2)_$G(%MDP("N")),"dxibna x`yp")
 .D PCSP
 ;
 D CUT
 ;
 Q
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
TAKEADD ; 
 N K S K=0
 W "<table dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(14)_""" cellpadding=""10"">",! 
  W "<tr>"
   W "<td>"_$$^%W1DICT("DIFFERENCE")_"</td>"
   W "<td id=""dif"" "_$$STYLE2_" >"_$J($G(%ARG("CASH0"))+$G(%ARG("SOLD"))-$G(%ARG("COUNT")),2,2)_"</td>"
  W "</tr>",!
  W "<tr><td>&nbsp;</td></tr>",!
  W "<tr>"
    W "<td "_$$STYLE1_">"_$$^%W1DICT("CASHTAKED")_"</td>"
    S %ARG("TAKED")=$$VL1(1)
    W "<td >"_$$INP1(1)_"</td>"
  W "</tr>",!
  W "<tr>"
    S K=K+1
    W "<td "_$$STYLE1_">"_$$^%W1DICT("CASHADDED")_"</td>"
    S %ARG("ADDED")=$$VL1(2)
    W "<td>"_$$INP1(2)_"</td>"
  W "</tr>",!
  ;
  W "<tr><td>&nbsp;</td></tr>",!
  ;
  W "<tr>"
   W "<td>"_$$^%W1DICT("STAYINCSR")_"</td>"
   W "<td id=""STAYCSR"" "_$$STYLE2_" >"
     W $J($G(%ARG("COUNT"))-$G(%ARG("TAKED"))+$G(%ARG("ADDED")),2,2)_"</td>"
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q 
 ;
PRS(PRM,DLM) ; 
 D PRS^%L1FRM(PRM,"WHO"_DLM_"CMNT"_DLM_"S200"_DLM_"S100"_DLM_"S50"_DLM_"S20"_DLM_"M10"_DLM_"M05"_DLM_"M02"_DLM_"M01"_DLM_"SOLD"_DLM_"CASH0"_DLM_"TAKED"_DLM_"ADDED"_DLM_"HZ1"_DLM_"HZ2"_DLM_"ITRA"_DLM_"M050"_DLM_"M010",DLM)
 Q
 ;
MYDVN(STAM) ; 
 I $G(%ARG("POS")) Q %ARG("POS")
 Q $$^W4MYDVN 
 ;
HFKD(STAM) ; 
 Q $$HFKD^W4CASH
 ;
GL(STAM) ; 
 Q $$GL^W4CASH 
 ;
THIS(ID) ; 
 Q "this" 
 ;
NZ() ; 
 Q $G(@$$^W4GL("Z"))+1
 ;
VVMZM ; 
 W "<div dir=""LTR"" align=""center"" >",!
 S %ARG("HEAD")="TYPESUM"
 S %ARG("CALC")=1
 D ^W4KB 
 W "</div>",!
 Q 
 ;
 ;
RCNFG(ST,HFKD) ; 
 N (JB,ST,HFKD,RES,RESP)
 N SID S SID=$G(@$$^W4PRM@("MZSM","SID"))
 N URL I $G(HFKD)=2 S URL="https://posapi.damkasys.co.il/api/v1/coc/proxy"
 S URL=URL_"?showPanel=1&secretKey="_SID
 N Type S Type="application/json"
 N Timeout S Timeout=35
 ;
 I $G(HFKD)=2 S FLTO="/tmp/flrcnfg"_+$H_"_"_$$^W4MYDVN_"_"_$P($H,",",2)
 C FLTO:(DELETE)
 O FLTO:(REWIND:WRITE:NEWVERSION)
 ;
 N M,I
 S M(10000)=$P(ST,"\",4)
 S M(5000)=$P(ST,"\",5)
 S M(2000)=$P(ST,"\",6)
 S M(1000)=$P(ST,"\",7)
 S M(500)=$P(ST,"\",8)
 S M(200)=$P(ST,"\",9)
 S M(100)=$P(ST,"\",10)
 S M(50)=$P(ST,"\",18)
 S M(10)=$P(ST,"\",19)
 ;
 N TOTAL S TOTAL=0
 ;
 U FLTO
    W "{",!
     W """req"":""reconfigure"",",! 
      W """params"":[",!
       W "{",!
        W """key"":""set_floats"",",!
        W """value"":[",!
          F I=10,50,100,200,500,1000,2000,5000,10000 D
           .D NMVL(I,+$G(M(I)))
           .S TOTAL=TOTAL+($G(M(I))*I)
           .I I'=10000!$G(TOTAL) W ","
           ;
           I $G(TOTAL) D
           .D NMVL("""principal""",TOTAL)
         W "]",!  ;; -- VALUE
        W "}]",!  ;; -- PARAMS
     W "}",!;; -- RECONFIGURE
     ;
  C FLTO
  S RES=$$^W1CURL(URL,FLTO,.RESP,Timeout,Type)
 Q 
 ;
 ;
NMVL(NM,VL) ;
 W !,"{",!
  W """name"":"_NM_",",!
  W """value"":"_VL,!
 W "}",!
 Q 
 ;
 ;
NMVL1(NM,VL) ;
  W """"_NM_":"_VL_"""" 
 Q 
 ;
 ;
ARMCOLLECT(ST) ; 
 N (JB,ST,RESP,RES)
 N SID S SID=$G(@$$^W4PRM@("MZSM","SID"))
 N URL ;;S URL="https://posapi.damkasys.co.il/api/v1/coc/payment"
 S URL="https://posapi.damkasys.co.il/api/v1/coc/proxy"
 S URL=URL_"?showPanel=1&secretKey="_SID
 N Type S Type="application/json"
 N Timeout S Timeout=35
 ;
 S FLTO="/tmp/flarm"_+$H_"_"_$$^W4MYDVN_"_"_$P($H,",",2)
 C FLTO:(DELETE)
 O FLTO:(REWIND:WRITE:NEWVERSION)
 ;
 N M,I,LAST
 ;
 S M(10000)=$P(ST,"\",4)
 S M(5000)=$P(ST,"\",5)
 S M(2000)=$P(ST,"\",6)
 S M(1000)=$P(ST,"\",7)
 S M(500)=$P(ST,"\",8)
 S M(200)=$P(ST,"\",9)
 S M(100)=$P(ST,"\",10)
 S M(50)=$P(ST,"\",18)
 S M(10)=$P(ST,"\",19)
 ;
 U FLTO
 W "{",!
    W """req"": ""collect"",",! 
    W """method"": 9,",! 
    ;
    S I="",LAST=0 F  S I=$O(M(I)) Q:I=""  I M(I) S LAST=I
    ;
    W """values"":[",!
     F I=10,50,100,200,500,1000,2000,5000,10000 D
     .I $G(M(I)) D
     ..D NMVL1(I,+$G(M(I)))
     ..I I<LAST W ","
     ;
    W "]",!
   W "}",!
 ;
 C FLTO
 S RES=$$^W1CURL(URL,FLTO,.RESP,Timeout,Type)
 Q 
 ;
 ;
HFKMZM1() ; 
 I $$HFKD=2 Q 0 
 I $$HFKD=3 Q 0 
 Q $$HFKMZM1^W4PRM 
 ;
 ;
OPENDOOR() ; 
 N (JB,RESP)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N SID S SID=$G(@$$^W4PRM@("MZSM","SID"))
 N URL
 S URL="https://posapi.damkasys.co.il/api/v1/coc/proxy"
 S URL=URL_"?showPanel=1&secretKey="_SID
 ;
 N Type S Type="application/json"
 N Timeout S Timeout=35
 ;
 S FLTO="/tmp/flarm"_+$H_"_"_$$^W4MYDVN_"_"_$P($H,",",2)
 C FLTO:(DELETE)
 O FLTO:(REWIND:WRITE:NEWVERSION)
 ;
 U FLTO
 W "{",!
    W """req"": ""open-door"",",! 
    W """code"": 1111",! 
   W "}",!
 C FLTO
 ;
 S RES=$$^W1CURL(URL,FLTO,.RESP,Timeout,Type)
 Q RES
 ;
 ;
LEVELS(DT,TIM) ; 
 N (JB,DT,TIM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(DT),'$G(TIM) S TIM=$P($H,",",2)
 I '$G(DT) S DT=+$H
 I $G(TIM)="" S TIM=$P($H,",",2)
 N SID S SID=$G(@$$^W4PRM@("MZSM","SID"))
 N URL
 S URL="https://posapi.damkasys.co.il/api/v1/coc/proxy"
 S URL=URL_"?showPanel=1&secretKey="_SID
 ;
 N Type S Type="application/json"
 N Timeout S Timeout=35
 ;
 S FLTO="/tmp/fllvl"_DT_"_"_$$^W4MYDVN_"_"_TIM
 C FLTO:(DELETE)
 O FLTO:(REWIND:WRITE:NEWVERSION)
 ;
 U FLTO
 W "{",!
    W """req"": ""levels""",! 
   W "}",!
 C FLTO
 ;
 S RES=$$^W1CURL(URL,FLTO,.RESP,Timeout,Type)
 ;
 N GL S GL=$$^W4GL("W4CSHLVL")
 N DLM S DLM=$C(13,9)
 ;
 N I F I=1:1:$L(RESP,DLM) D
 .N ST S ST=$P(RESP,DLM,I)
 .S @GL@(DT,TIM,I)=ST
 ;
LEVELS1 ;
 S STTOT="",NAME=""
 F I=1:1 Q:'$D(@GL@(DT,TIM,I))  D
 .S ST=$G(^(I))
 .S ST=$TR(ST," ","")
 .I ST["""name"":" S NAME=$TR($P(ST,"""name"":",2)," ","")
 .D SETTOT(ST,"total-coins-value",1)
 .D SETTOT(ST,"total-notes-value",2)
 .D SETTOT(ST,"stackLevel",3)
 .D SETTOT(ST,"drawerLevel",4)
 .
 .
 .I ST["principal",NAME["totals" D
 ..D SETTOT(ST,"principal",5)
 .
 .I ST["principal",NAME'["totals" D
 ..N JJ S JJ=15
 ..F II="0.10","0.50","1.00","2.00","5.00","10.00","20.00","50.00","100.00" D
 ...S JJ=JJ+1
 ...I NAME[II D
 ....D SETTOT(ST,"principal",JJ)
 .
 .S JJ=5
 .F II="0.10","0.50","1.00","2.00","5.00","10.00","20.00","50.00","100.00" D
 ..S JJ=JJ+1
 ..I ST[("""name"":"""_II) D
 ...S ST1=$G(@GL@(DT,TIM,I+1))
 ...S ST1=$TR(ST1," ","")
 ...D SETTOT(ST1,"value",JJ)
 ;
 S @GL@(DT,TIM)=STTOT
 ;
 N DT1 S DT1=DT
 I TIM<(6*3600) S DT1=DT-1
 S SUMMZ=""
 I DT1=$$^W4DZ S SUMMZ=$$SUMMZ(DT1)
 S $P(@GL@(DT,TIM),"\",25)=SUMMZ
 Q RES
 ;
 ;
SETTOT(ST,NMRKV,NOM) ;
 N VL
 S NMRKV=""""_NMRKV_""":" 
 I ST[NMRKV D
 .S VL=$P(ST,NMRKV,2)
 .I $E(VL)="""" S VL=$P(VL,"""",2)
 .S $P(STTOT,"\",NOM)=+VL
 Q 
 ;
SUMMZ(DT) ; 
 S SUMMZ=0
 N N S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  D
 .S SUMMZ=SUMMZ+$$MZM^W4HZMST(N) 
 Q SUMMZ
 ;
CLMAX(ID) ; 
 Q " class=""max"" id=""max_"_ID_""" " 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
