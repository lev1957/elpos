W4DLVNET ; [ 08.07.26 13:24 ] [ 17.06.26 11:04 ] [ 05.02.26 04:57 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG,^%L1TS
 I '$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) Q
 ;
 S DT1=$$^%L1DC($G(%ARG("MEDAT")),3)
 S DT2=$$^%L1DC($G(%ARG("ADDAT")),3)
 ;
 ;
 S GL="^|"""_$$^W3MAIN_"""|W4DLVTIM"
 S MSDR=$G(%ARG("MSDR")) I MSDR="" W " MSDR NOT DEFINED !" Q
 S GLMSDR="^|$$^W3MAIN|W3MSDR("_MSDR_")"
 ;
 D KILL^W4DLVTIM
 F DT=DT1:1:DT2 D SUMDT^W4DLVTIM(DT); --> SHZ,SDLV
 ;;M ^AA("W4DLVNET","SDLV")=SDLV
 ;;M ^AA("W4DLVNET","SHZ")=SHZ
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",! 
 ;
 D EX
 ;
 W "<span style=""font-size:"_$$^W3FSZ(16)_""">",!
  W $$^%W1DICT("DLVTIMNETREPORT",$ZD(DT1,"DD.MM.YY")_"<>"_$ZD(DT2,"DD.MM.YY"))
 W "</span>",!
 ;
 ;
 W "<br><br>",!
 ;
 W "<div id=""divtbl"" align=""center"" dir=""LTR"" style=""margin-right:0px;padding-right:20px;height:80%;overflow:auto;"">",! 
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""1"" cellspacing=""0"" cellpadding=""4"">",!
 W "<thead class=""hdfix"">",!
 W "<tr>"
  W "<th >"_$$^%W1DICT("SNIFNUMBER")_"</th>"
  W "<th width=""20%"">"_$$^%W1DICT("RESTNAME")_"</th>"
  W "<th>"_$$^%W1DICT("QNORDS")_"</th>"
  W "<th>"_$$^%W1DICT("QNRD5")_"</th>"
  W "<th>"_$$^%W1DICT("AHRD5")_"</th>"
  W "<th>"_$$^%W1DICT("QNORDS17")_"</th>"
  W "<th>"_$$^%W1DICT("AHORDS17")_"</th>"
  W "<th>"_$$^%W1DICT("QNORDS30")_"</th>"
  W "<th>"_$$^%W1DICT("AHORDS30")_"</th>"
  W "<th>"_$$^%W1DICT("SINGLEORD")_"</th>"
  W "<th>"_$$^%W1DICT("AHSINGLE")_"</th>"
  W "<th>"_$$^%W1DICT("DLVTIME")_"</th>"
  W "<th>"_$$^%W1DICT("APPLUSE")_"</th>"
  W "<th>"_$$^%W1DICT("APPLUSEAH")_"</th>"
 W "</tr>",!
 W "</thead>",!
 ;
 K QNORDS,QNRD5,QNORDS17,QNORDS30,QNSINGLE,AHRD5,AHORDS17,AHORDS30,AHSINGLE,SINGLE,QNORDS0,AHORDSNO0
 ;
 I $$RKZPR D  G ET
 .D KILL
 .F DT=DT1:1:DT2 D SUMDT(DT)
 .;
 .S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 ..D TR(MSD)
 ;
 ;
 I '$$RKZPR D  G ET
 .F DT=DT1:1:DT2 D
 ..D KILL
 ..W "<tr style=""background-color:lightgrey;font-weight:bold;text-align:center"">"
 .. W "<td colspan=""9"" >"
 .. W $ZD(DT,"DD.MM.YY")
 .. W "</td>"
 ..W "</tr>",!
 ..;
 ..D SUMDT(DT)
 ..  ;
 ..S MSD="" F  S MSD=$O(@GL@(MSDR,DT,MSD)) Q:MSD=""  D
 ...D TR(MSD)
 ;
 ;
ET W "</table>",!
 W "</div>",!
 W "</div>",!
 Q
 ;
 ;
RKZPR(STAM) ;
 Q $G(%ARG("RKZPR"))
 ;
RKZBR(STAM) ;
 Q $G(%ARG("RKZBR"))
 ;
SUM(A,MSD)
 I $G(MSD)="" Q
 S QNORDS(MSD)=$G(QNORDS(MSD))+$P(A,"~",41)
 S QNORDS17(MSD)=$G(QNORDS17(MSD))+$P(A,"~",45)
 S QNORDS30(MSD)=$G(QNORDS30(MSD))+$P(A,"~",43)
 S QNORDS0(MSD)=$G(QNORDS0(MSD))+$P(A,"~",49)
 S QNRD5(MSD)=$G(QNRD5(MSD))+$P(A,"~",47)
 S SINGLE(MSD)=$G(SINGLE(MSD))+$P(A,"~",48)
 S STIME=$P(A,"~"),QHZ=$P(A,"~",2)
 Q
 ;
 ;
TR(MSD) ;
 W "<tr>"
 W "<td>"_MSD_"</td>"
 W "<td>"_$$^%W1DICT($$MSD^W3R(MSD))_"</td>"
 S QNORDS=$G(QNORDS(MSD))
 W "<td>"_QNORDS_"</td>"
 S QNRD5=$G(QNRD5(MSD))
 W "<td>"_QNRD5_"</td>"
 S AHRD5="" I QNORDS S AHRD5=$J(QNRD5/QNORDS*100,2,2)
 W "<td>"_AHRD5_"%</td>"
 S QNORDS17=$G(QNORDS17(MSD))
 W "<td>"_QNORDS17_"</td>"
 S AHORDS17="" I QNORDS S AHORDS17=$J(QNORDS17/QNORDS*100,2,2)
 W "<td>"_AHORDS17_"%</td>"
 S QNORDS30=$G(QNORDS30(MSD))
 W "<td>"_QNORDS30_"</td>"
 S AHORDS30="" I QNORDS S AHORDS30=$J(QNORDS30/QNORDS*100,2,2)
 W "<td>"_AHORDS30_"%</td>"
 S QNSINGLE=$G(SINGLE(MSD))
 W "<td>"_QNSINGLE_"</td>"
 S AHSINGLE="" I QNSINGLE S AHSINGLE=$J(QNSINGLE/QNORDS*100,2,2)
 W "<td>"_AHSINGLE_"%</td>"
 S DLVTIM="" I $G(SDLV(MSD)),$G(SHZ(MSD)) S DLVTIM=$J(SDLV(MSD)/SHZ(MSD),2,2)
 W "<td>"_DLVTIM_"</td>"
 S QNORDS0=$G(QNORDS0(MSD))
 W "<td>"_(QNORDS-QNORDS0)_"</td>"
 S AHORDSNO0="" I QNORDS S AHORDSNO0=$J((QNORDS-QNORDS0)/QNORDS*100,2,2)
 W "<td>"_AHORDSNO0_"%</td>"
 W "</tr>"
 Q
 ;
 ;
SUMDT(DT)
 N MSD,IR,A
 N GL S GL="^[$$^W3MAIN]W4MSDMZV"
 S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 .S A=$G(@GL@(MSD,DT))
 .D SUM(A,MSD)
 Q
 ;
KILL ; 
 K SPREP,SLEAV,SWAIT
 Q
 ;
 ;
EX ; 
 N N,I,GLEX,MH,MHLK,ST,SH,LNG,DLM
 S LNG=$$^%W1LNG
 S GLEX=$$^%W1GLPRM K @GLEX
 S DLM="*"
 ;
 S ST="" I '$$RKZPR S ST=$$HB($$TV^%W1DICT(LNG,"DATE"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"SNIFNUMBER"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"RESTNAME"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"QNORDS"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"QNRD5"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"AHRD5"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"QNORDS17"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"AHORDS17"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"QNORDS30"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"AHORDS30"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"SINGLEORD"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"AHSINGLE"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"DLVTIME"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"APPLUSE"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"APPLUSEAH"))
 ;
 ;;S ST=$$INVD^%L1FRM(ST,DLM)
 S @GLEX@("GLOUT",1)=ST
 ;
 S SH=1
 ;
 I $$RKZPR D
 .D KILL
 .F DT=DT1:1:DT2 D SUMDT(DT)
 .;
 .S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 ..D TREX(MSD)
 ;
 ;
 I '$$RKZPR D
 .F DT=DT1:1:DT2 D
 ..D KILL
 ..D SUMDT(DT)
 ..
 ..S MSD="" F  S MSD=$O(@GL@(MSDR,DT,MSD)) Q:MSD=""  D
 ...D TREX(MSD,DT)
 ;
 S %W1PCEX("NOHD")=""
 S %W1PCEX("NOHD1")=""
 D DIVEXC^%W1PC1("W4DLVTIM","%W1PCEX")
 Q 
 ;
 ;
TREX(MSD,DT) ; 
 S ST="" I $G(DT) S ST=$ZD(DT,"DD.MM.YY")_DLM
 S ST=ST_MSD_DLM_$$HB($$MSD^W3R(MSD))
 S QNORDS=$G(QNORDS(MSD))
 S ST=ST_DLM_QNORDS
 S QNRD5=$G(QNRD5(MSD))
 S ST=ST_DLM_QNRD5
 S AHRD5="" I QNORDS S AHRD5=$J(QNRD5/QNORDS*100,2,2)
 S ST=ST_DLM_AHRD5
 S QNORDS17=$G(QNORDS17(MSD))
 S ST=ST_DLM_QNORDS17
 S AHORDS17="" I QNORDS S AHORDS17=$J(QNORDS17/QNORDS*100,2,2)
 S ST=ST_DLM_AHORDS17
 S QNORDS30=$G(QNORDS30(MSD))
 S ST=ST_DLM_QNORDS30
 S AHORDS30="" I QNORDS S AHORDS30=$J(QNORDS30/QNORDS*100,2,2)
 S ST=ST_DLM_AHORDS30
 S QNSINGLE=$G(SINGLE(MSD))
 S ST=ST_DLM_QNSINGLE
 S AHSINGLE="" I QNSINGLE S AHSINGLE=$J(QNSINGLE/QNORDS*100,2,2)
 S ST=ST_DLM_AHSINGLE
 S DLVTIM="" I $G(SDLV(MSD)),$G(SHZ(MSD)) S DLVTIM=$J(SDLV(MSD)/SHZ(MSD),2,2)
 S ST=ST_DLM_DLVTIM
 S QNORDS0=$G(QNORDS0(MSD))
 S ST=ST_DLM_(QNORDS-QNORDS0)
 S AHORDSNO0="" I QNORDS S AHORDSNO0=$J((QNORDS-QNORDS0)/QNORDS*100,2,2)
 S ST=ST_DLM_AHORDSNO0
 ;
 S SH=SH+1
 ;
 S @GLEX@("GLOUT",SH)=ST
 Q 
 ;
 ;
HB(TX) ; 
 Q $$^%W1D2U(TX)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
