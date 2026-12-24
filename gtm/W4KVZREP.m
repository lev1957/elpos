W4KVZREP ; [ 25.10.26 17:49 ] [ 12.02.25 16:07 ] [ 07.06.22 08:51 ] 
 N (JB,%ARG)
 D ^%W1ARG
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 I '$G(%ARG("TOTYR")) D TBMAM
 D TMPREP K @TMPREP S DLM=","
 S PRM=$G(%ARG("YY"))_"<>"_$G(%ARG("MM1"))_"<>"_$G(%ARG("MM2"))
 S KOT="GROUPREPORTPERMONTH2YEAR"
 S HD=$$TV^%W1DICT($$^%W1LNG,KOT,PRM)
 S @TMPREP@("HD0",1)="  "_HD_"  "
 I $G(DAYS),DAYS'=1111111 W "<br>" D HDDAYS(DAYS)
 ;
 W "<span style=""font-size:"_$$^W3FSZ(16)_""" >"_$$^%W1DICT(KOT,PRM)_"</span>",!
 ;
 W "<br><br>",!
 S WD=80
 I $$PRINT S WD=100
 S K=0
 ;
 W "<table width="""_WD_"%"" cellpadding=""3px"" border=""1"" cellspacing=""0"" >",!
  W "<tr>"
   I '$$PRINT,$$^W4TABLET'=1 W "<th>"_$$^%W1DICT("GRAPHS")_"</th>"
   W "<th>"_$$^%W1DICT("GROUP")_"</th>"
   S @TMPREP@("HD")=$$TV^%W1DICT($$^%W1LNG,"GROUP")
   F I=MM1:1:MM2 D
   .W "<th>"_$$^%W1DICT("MM"_I)_"</th>"
   .S @TMPREP@("HD")=@TMPREP@("HD")_DLM_$$TV^%W1DICT($$^%W1LNG,"MM"_I)
   W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
   S @TMPREP@("HD")=@TMPREP@("HD")_DLM_$$TV^%W1DICT($$^%W1LNG,"TOTAL")
  W "</tr>",!
  ;
  K SSUM
  S VRM=$$^W4MAIN("VRM")
  S VRMG=$$^W4MAIN("VRMG") K @VRMG@("KVZ")
  S KVZ="" F I=1:1 S KVZ=$O(@VRM@(KVZ)) Q:KVZ=""  D
  .W "<tr "
  . I '(I#2) W " style=""background-color:white"" "
  .W ">"
  . I '$$PRINT,$$^W4TABLET'=1 D
  . .W "<td align=""center"">" D ^W4BUTTON("graph"_KVZ,"GRAPH","GrGraph('"_KVZ_"','"_YY_"','"_MM1_"','"_MM2_"','"_$G(DAYS)_"',this)","font-weight:bold;color:green")
  .
  . W "<td style=""background-color:lightgrey;font-weight:bold"">"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(KVZ)))_"</td>"
  . S K=K+1,@TMPREP@(K)=$TR($G(@$$^W4GL("PARSUG")@(KVZ)),DLM," ")
  . F MM=MM1:1:MM2 D
  . .S MM0=$TR($J(MM,2)," ",0)
  . .S SUM=$G(@VRM@(KVZ,"KVZ",MM0,"S"))-$G(@VRM@(KVZ,"KVZ",MM0,"HP"))
  . .S HNH=$G(@VRM@(KVZ,"KVZ",MM0,"HNH"))
  . .S DMS=$G(@VRM@(KVZ,"KVZ",MM0,"DMS"))
  ..S TOT=SUM
  . .I '$$NODMS S TOT=SUM-HNH+DMS
  . .I '$$KVZNOMAM(KVZ),$$LMAM S TOT=$J(TOT*100/(100+$$AHMAM(MM0,YY)),5,5)
  . .N TOTN S TOTN=TOT
  . .S SSUM("MM",MM)=$G(SSUM("MM",MM))+TOT
  . .S SSUM("KVZ",KVZ)=$G(SSUM("KVZ",KVZ))+TOT
  . .W "<td>"_$$RKVN(TOT)_"</td>"
  . .S @VRMG@("KVZ",KVZ,MM0)=TOT
  . .S @TMPREP@(K)=@TMPREP@(K)_DLM_$J(TOT,2,2)
  . W "<td "_$$STYLETOT_" >"_$$RKVN($G(SSUM("KVZ",KVZ)))_"</td>"
  . S @TMPREP@(K)=@TMPREP@(K)_DLM_$J($G(SSUM("KVZ",KVZ)),2,2)
  .W "</tr>",!
  ;
  W "<tr "_$$STYLETOT_" >"
   I '$$PRINT,$$^W4TABLET'=1 D
   .W "<td align=""center"">"
   . D ^W4BUTTON("graphtot","GRAPH","GrGraph('TOT','"_YY_"','"_MM1_"','"_MM2_"','"_$G(DAYS)_"')","font-weight:bold;color:green")
   .W "</td>"
   W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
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
 D SVEX^W4DEPREP("W4KVZREP")
 Q
 ;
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
 D PRTSUM(D1,D2)
 D PUT^%W1PRM("W4KVZREP",1)
 Q
 ;
INIT ;
 Q
 ;
SELYY ;
 W $$^%W1DICT("CHOICEYEAR")_"&nbsp;"
 W "<select id=""YY"">",!
 N I F I=2011:1:$ZD($H,"YYYY") D
 .W "<option "
 .I I=$ZD($H,"YEAR") W "selected=""selected"" "
 .W ">"_I_"</option>",!
 W "</select>",!
 Q
 ;
SELMM(ID,TXT) ;
 W $$^%W1DICT(TXT)_"&nbsp;"
 W "<select id="""_ID_""">",!
 N I F I=1:1:12 D
 .W "<option value="""_I_""" "
 .I I=+$ZD($H,"MM") W "selected=""selected"" "
 .W ">"_$$^%W1DICT("MM"_I)_"</option>",!
 W "</select>",!
 Q
 ;
STYLETOT(SZ) ;
 I $G(SZ)<12 S SZ=12
 Q "style=""font-size:"_$$^W3FSZ(SZ)_";font-weight:bold;background-color:yellow"" "
 ;
HDDAYS(DAYS,COLOR) ;
 D HDDAYS^W4DEPREP(DAYS,$G(COLOR))
 Q
 ;
 ;
PRTSUM(DT1,DT2) ;
 N WHAT S WHAT="KVZ"
 D PRTSUM^W4MAAZAN(DT1,DT2)
 Q
 ;
 N (DT1,DT2,JB,%ARG,%REM,RKZ,DAYS,PRMONTH)
 K @$$^W4MAIN("VRM")
 ;
 F DT=DT1:1:DT2 D
 .I $G(DAYS),'$E(DAYS,$$^%L1DC(DT,8)) Q
 .
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  D PRTSUMHZ^W4MAAZAN(DT,HZ,"KVZ")
 Q
 ;
PRINT(STAM) ; 
 Q $G(%ARG("PRINT")) 
 ;
TMPREP ;
 S TMPREP=$$^W4MAIN("TMPREP")
 Q
 ;
RKVN(NUM) ; 
 Q $$ZPTN^%L1FRM(NUM) 
 ;
AHMAM(MM,YY) ; 
 S MM=$TR($J(MM,2)," ",0)
 S:$L(YY)=4 YY=$E(3,4) 
 N DT S DT=$$^%L1DC("01"_MM_YY,3)
 Q $$MAMD^W4L(DT)
 ;
KVZNOMAM(KVZ) ; 
 I $G(KVZ)="" Q 0
 N DEP S DEP=$P($G(@$$^W4GL("PARSUG")@(KVZ,1)),"\")
 I DEP="" Q 0
 I $P($G(@$$^W4GL("DEP")@(DEP,1)),"\")=0 Q 1
 Q 0
 ;
LMAM(STAM) ; 
 Q $G(%ARG("LMAM")) 
 ;
TBMAM ; 
 D TBMAM^W4DEPREP
 Q 
 ;
NODMS() ; 
 Q +$G(%ARG("NODMS")) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

