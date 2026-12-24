W4DEPREP ; [ 12.02.25 15:55 ] [ 03.08.22 15:38 ] [ 07.06.22 08:50 ] 
 N (JB,%ARG)
 D ^%W1ARG
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 I '$G(%ARG("TOTYR")) D TBMAM
 W "<span style=""font-size:"_$$^W3FSZ(16)_""" >"_$$^%W1DICT("DEPREPORTPERMONTH2YEAR",$G(%ARG("YY")))_"</span>",!
 D TMPREP K @TMPREP S DLM=","
 S @TMPREP@("HD0",1)="  "_$$TV^%W1DICT($$^%W1LNG,"DEPREPORTPERMONTH2YEAR",$G(%ARG("YY")))_"  "
 I $G(DAYS),DAYS'=1111111 W "<br>" D HDDAYS(DAYS)
 ;
 W "<br><br>",!
 S WD=80
 I $$PRINT S WD=100
 ;
 W "<table id=""TblDep"" width="""_WD_"%"" cellpadding=""3px"" border=""1"" cellspacing=""0"" >",!
  W "<tr>"
   I '$$PRINT,$$^W4TABLET'=1 W "<th>"_$$^%W1DICT("GRAPHS")_"</th>"
   W "<th>"_$$^%W1DICT("DEPARTMENT")_"</th>"
   S @TMPREP@("HD")=$$TV^%W1DICT($$^%W1LNG,"DEPARTMENT")
   F I=MM1:1:MM2 D
   .W "<th>"_$$^%W1DICT("MM"_I)_"</th>"
   .S @TMPREP@("HD")=@TMPREP@("HD")_DLM_$$TV^%W1DICT($$^%W1LNG,"MM"_I)
   W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
   S @TMPREP@("HD")=@TMPREP@("HD")_DLM_$$TV^%W1DICT($$^%W1LNG,"TOTAL")
  W "</tr>",!
  ;
  K SSUM
  S VRM=$$^W4MAIN("VRM")
  S VRMG=$$^W4MAIN("VRMG") K @VRMG@("DEP")
 ;
  S DEP="",K=0 F I=1:1 S DEP=$O(@VRM@(DEP)) Q:DEP=""  D
  .W "<tr "
  . I '(I#2) W " style=""background-color:white"" "
  .W ">"
  . I '$$PRINT,$$^W4TABLET'=1 D  ; ***
  .. W "<td align=""center"">"
  ..  D ^W4BUTTON("graph"_DEP,$$^%W1DICT("GRAPH"),"DepGraph('"_DEP_"','"_YY_"','"_MM1_"','"_MM2_"','"_$G(DAYS)_"',this)","font-weight:bold;color:green")
  .. W "</td>" 
  . W "<td style=""background-color:lightgrey;font-weight:bold"">"_$$H2U^%L1FRM($G(@$$^W4GL("DEP")@(DEP)))_"</td>"
  . S K=K+1,@TMPREP@(K)=$TR($G(@$$^W4GL("DEP")@(DEP)),DLM," ")
  . F MM=MM1:1:MM2 D
  . .S MM0=$TR($J(MM,2)," ",0)
  . .S SUM=$G(@VRM@(DEP,"DEP",MM0,"S"))-$G(@VRM@(DEP,"DEP",MM0,"HP"))
  . .S HNH=$G(@VRM@(DEP,"DEP",MM0,"HNH"))
  . .S DMS=$G(@VRM@(DEP,"DEP",MM0,"DMS"))
  . .S TOT=SUM
  . .I '$$NODMS S TOT=SUM-HNH+DMS
  . .I '$$DEPNOMAM(DEP),$$LMAM S TOT=$J(TOT*100/(100+$$AHMAM(MM0,YY)),5,5)
  . .S SSUM("MM",MM)=$G(SSUM("MM",MM))+TOT
  . .S SSUM("DEP",DEP)=$G(SSUM("DEP",DEP))+TOT
  . .N TOTN S TOTN=$$RKVN(TOT)
  . .S @VRMG@("DEP",DEP,MM0)=TOT
  . .W "<td>"_TOTN_"</td>"
  . .S @TMPREP@(K)=@TMPREP@(K)_DLM_$J(TOT,2,2)
  .
  . N STOTN S STOTN=$$RKVN($G(SSUM("DEP",DEP)))
  . W "<td "_$$STYLETOT_" >"_STOTN_"</td>"
  . S @VRMG@("DEP",DEP)=$TR(STOTN,",","")
  . S @TMPREP@(K)=@TMPREP@(K)_DLM_$J($TR(STOTN,",",""),2,2)
  .W "</tr>",!
  ;
  S K=K+1
  W "<tr "_$$STYLETOT_" >"
   I '$$PRINT,$$^W4TABLET'=1 D
   .W "<td align=""center"">"
   . D ^W4BUTTON("graphtot","GRAPH","DepGraph('TOT','"_YY_"','"_MM1_"','"_MM2_"','"_$G(DAYS)_"')","font-weight:bold;color:green")
   .W "</td>"
   W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
   ;;S @TMPREP@(K)=$$TV^%W1DICT($$^%W1LNG,"TOTAL")
   S SSUM=0
   F MM=MM1:1:MM2 D
   .S SSUM=SSUM+$G(SSUM("MM",MM))
   .W "<td>"_$$RKVN($G(SSUM("MM",MM)))_"</td>"
   W "<td style=""color:brown;font-size:"_$$^W3FSZ(14)_";font-weight:bold"" >"_$$RKVN(SSUM)_"</td>"
  W "</tr>",! 
  ;
 
 W "</table>",!
 W "</div>",!
 ;
 D SVEX("W4DEPREP")
 Q
 ;
 ;
DEPSQN(DEP,DT) ;
 N DEPSQN
 N VRM S VRM=$$^W4MAIN("VRM")
 S DEPSQN=$G(@VRM@(DT,"DEP",DEP,"Q"))
 Q DEPSQN
 ;
DEPSUM(DEP,DT) ;
 N DEPSUM
 N VRM S VRM=$$^W4MAIN("VRM")
 S DEPSUM=$G(@VRM@(DT,"DEP",DEP,"S")) ;
 Q DEPSUM
 ;
 ;
DEPHNHP(DEP,DT) ;
 N VRM S VRM=$$^W4MAIN("VRM")
 Q $G(@VRM@(DT,"DEP",DEP,"HP"))
 ;
DEPHNH(DEP,DT) ;
 N VRM S VRM=$$^W4MAIN("VRM")
 Q $G(@VRM@(DT,"DEP",DEP,"HNH"))
 ;
DEPDMS(DEP,DT) ;
 N VRM S VRM=$$^W4MAIN("VRM")
 Q $G(@VRM@(DT,"DEP",DEP,"DMS"))
 ;
DEPTIP(DEP,DT) ;
 N VRM S VRM=$$^W4MAIN("VRM")
 Q $G(@VRM@(DT,"DEP",DEP,"TIP"))
 ;
PREP(MM1,MM2,YY,DAYS,JB)
 N (JB,%ARG,%REM,MM1,MM2,YY,DAYS)
 I $L(YY)=4 S YY=$E(YY,3,4)
 S VRM=$$^W4MAIN("VRM")
 K @VRM
 S MM1=$TR($J(MM1,2)," ",0)
 S MM2=$TR($J(MM2,2)," ",0)
 S D1=$$^%L1DC("01"_MM1_YY,3)
 S D2=$$LM^%L1DC("01"_MM2_YY)
 S PRMONTH=""
 D PRTSUM^W4MAAZAN(D1,D2)
 D PUT^%W1PRM("W4DEPREP",1)
 Q
 ;
INIT ;
 Q
 ;
SELYY ;
 W $$^%W1DICT("CHOICEYEAR")_"&nbsp;"
 W "<select id=""YY"">",!
 N I F I=2011:1:2030 D
 .W "<option "
 .D
 ..I $G(%ARG("YY")),I=%ARG("YY") W "selected=""selected"" " Q
 ..I '$G(%ARG("YY")),I=$ZD($H,"YEAR") W "selected=""selected"" "
 .W ">"_I_"</option>",!
 W "</select>",!
 Q
 ;
SELMM(ID,TXT) ;
 W $$^%W1DICT(TXT)_"&nbsp;"
 W "<select id="""_ID_""">",!
 N I F I=1:1:12 D
 .W "<option value="""_I_""" "
 .D
 ..I $G(%ARG("MM")),I=+%ARG("MM") W "selected=""selected"" " Q
 ..I '$G(%ARG("MM")),TXT="TOMONTH",I=+$ZD($H,"MM") W "selected=""selected"" "
 .W ">"_$$^%W1DICT("MM"_I)_"</option>",!
 W "</select>",!
 Q
 ;
STYLETOT(SZ) ;
 I $G(SZ)<12 S SZ=12
 Q "style=""font-size:"_$$^W3FSZ(SZ)_";font-weight:bold;background-color:yellow"" "
 ;
HDDAYS(DAYS,COLOR) ;
 D TMPREP
 W "<span style=""font-size:"_$$^W3FSZ(12)
  I $G(COLOR)'="" W ";color:"_COLOR
  W """ >"
  W $$^%W1DICT("DAYS")_"&nbsp;&nbsp;"
  S @TMPREP@("HD0",2)=$$TV^%W1DICT($$^%W1LNG,"DAYS")
  N J F J=1:1:7 D
  .I $E(DAYS,J) D
  ..W $$^%W1DICT("DAY"_J)_"&nbsp;&nbsp;"
  ..S @TMPREP@("HD0",2)=@TMPREP@("HD0",2)_" "_$$TV^%W1DICT($$^%W1LNG,"DAY"_J)
  S @TMPREP@("HD0",2)="  "_@TMPREP@("HD0",2)_"  "
 W "</span>",!
 Q
 ;
PRINT(STAM) ; 
 Q $G(%ARG("PRINT")) 
 ;
DIVEXC(COD) ; 
 N FLCSV,FLTXT,DIR,FL
 S DIR=$$DIRWEB^%W1PCEX
 N IND S IND=COD_$$^W4MYDVN
 S FL=COD_$$^W4MYDVN_"_"_$O(@$$^W4MAIN("TMPCSV")@(IND,"csv",9999999),-1)
 S FLCSV=DIR_FL_".csv"
 S FLTXT=DIR_FL_".txt"
  ;
 W "<table>"
  W "<tr>"
   W "<td>",!
    W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 Q
 ;
 ;
TMPREP ;
 S TMPREP=$$^W4MAIN("TMPREP")
 Q
 ;
 ;
SVEX(COD) ;
 N $ZT S $ZT="G ER"
 I $G(DLM)="" S DLM=","
 D ^%L1TS S FMT=0
 S FL=$$FL^%W1FREPX(COD,FMT)
 S FLCSV=FL_"."_$$FMT^%W1PCEX(FMT)
 ;
 D TMPREP
 ;
 N A,B,I,J,RZD
 C FLCSV:(DELETE)
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 ;
 F I=1:1 Q:'$D(@TMPREP@("HD0",I))  D
 .N B S B=$G(^(I)),B1=B
 .I I=1 S B1="" N J F J=1:1:$L(B," ") S B1=$P(B," ",J)_" "_B1
 .D SVEX1(B1," ")
 ;
 D SVEX1(" "," ")
 ;
 S B=$G(@TMPREP@("HD"))
 D SVEX1(B,DLM)
 ;
 F BG=1:1 Q:'$D(@TMPREP@(BG))  S A=$G(^(BG)) D SVEX1(A,DLM)
 ;
 C FLCSV
 ;
END ;
 Q
 ;
 ;
SVEX1(A,RZD)
 N B S B=""
 N J,F,ZN S J=0,F=0
 F F=1:1:$L(A,RZD)  D
 .S ZN=$P(A,RZD,F)
 .S B=B_$$RKV^%W1PCEX(ZN,0)
 S B=$E(B,1,$L(B)-1)
 U FLCSV W B,!
 Q
 ;
ER ;
 D SVER^%L1X
 G END
 ;
RKVN(NMB)
 Q $$ZPT^%L1FRM($J(NMB,2,2))
 ;
AHMAM(MM,YY) ; 
 S MM=$TR($J(MM,2)," ",0)
 S:$L(YY)=4 YY=$E(YY,3,4) 
 N DT S DT=$$^%L1DC("01"_MM_YY,3)
 Q $$MAMD^W4L(DT)
 ;
TBMAM ; 
  W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("AFTERTAX")_"&nbsp;&nbsp;"
    W "<input type=""radio"" name=""depmam"" "_$S('$$LMAM:"checked=""checked"" ",1:"")_" onClick=""ClickMam('0')"" >"
   W "</td>"
   W "<td>"
    W $$^%W1DICT("BEFORETAX")_"&nbsp;&nbsp;"
    W "<input type=""radio"" name=""depmam"" "_$S($$LMAM:"checked=""checked"" ",1:"")_" onClick=""ClickMam('1')"" >"
   W "</td>"
   W "<td>"
    W $$^%W1DICT("INCLDMHNH")_"&nbsp;&nbsp;"
    W "<input type=""checkbox"" id=""depdms"" "_$S('$$NODMS:"checked=""checked"" ",1:"")_" onClick=""ClickNoDms()"" >"
    
   W "</td>"
  W "</tr>",!
  W "</table>",!
 Q
 ;
DEPNOMAM(DEP) ; 
 I $P($G(@$$^W4GL("DEP")@(DEP,1)),"\")=0 Q 1
 Q 0
 ;
LMAM(STAM) ;
 Q $G(%ARG("LMAM")) 
 ;
NODMS() ; 
 Q +$G(%ARG("NODMS"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
