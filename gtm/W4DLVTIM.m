W4DLVTIM ; [ 12.08.26 09:58 ] [ 08.07.26 13:26 ] [ 17.06.26 10:54 ] 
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
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",! 
 ;
 D EX
 ;
 W "<span style=""font-size:"_$$^W3FSZ(16)_""">",!
  W $$^%W1DICT("DLVTIMNETREPORT",$ZD(DT1,"DD.MM.YY")_"<>"_$ZD(DT2,"DD.MM.YY"))
 W "</span>",!
 ;
 W "<br><br>",!
 ;
 W "<div id=""divtbl"" align=""center"" dir=""LTR"" style=""margin-right:0px;padding-right:20px;height:80%;overflow:auto;"">",! 
 W "<table dir="""_$$^%W1DIR_""" width=""60%"" border=""1"" cellspacing=""0"" cellpadding=""4"">",!
 W "<thead class=""hdfix"">",!
 W "<tr>"
  W "<th >"_$$^%W1DICT("SNIFNUMBER")_"</th>"
  W "<th width=""20%"">"_$$^%W1DICT("RESTNAME")_"</th>"
  W "<th>"_$$^%W1DICT("PREPTIME")_"</th>"
  W "<th>"_$$^%W1DICT("WAITCOURIERTIME")_"</th>"
  W "<th>"_$$^%W1DICT("DELIVERYTIME")_"</th>"
  W "<th>"_$$^%W1DICT("LEAVETIME")_"</th>"
  W "<th>"_$$^%W1DICT("ALLDLVTIME")_"</th>"
 W "</tr>",!
 W "</thead>",!
 ;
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
 .. W "<td colspan=""7"" >"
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
 N STIME,QHZ
 ;;S ^AA("W4DLVTIM-SUM",MSD,"A")=A
 S STIME=$P(A,"~"),QHZ=$P(A,"~",2)
 S SLEAV(MSD)=$G(SLEAV(MSD))+($P(STIME,"*")*QHZ)
 S SPREP(MSD)=$G(SPREP(MSD))+($P(STIME,"*",2)*QHZ)
 S SWAIT(MSD)=$G(SWAIT(MSD))+($P(STIME,"*",3)*QHZ)
 S SDLV(MSD)=$G(SDLV(MSD))+($P(STIME,"*",4)*QHZ)
 I SPREP(MSD),SWAIT(MSD) S SLEAV(MSD)=SPREP(MSD)+SWAIT(MSD)
 S SALL(MSD)=SLEAV(MSD)+SDLV(MSD)
 S SHZ(MSD)=$G(SHZ(MSD))+QHZ
 Q
 ;
 ;
TR(MSD) ;
 W "<tr>"
 W "<td>"_MSD_"</td>"
 W "<td>"_$$^%W1DICT($$MSD^W3R(MSD))_"</td>"
 S AVRLPREP="" I $G(SHZ(MSD)) S AVRPREP=$J($G(SPREP(MSD))/SHZ(MSD),2,2)
 W "<td>"_AVRPREP_"</td>"
 S AVRWAIT="" I $G(SHZ(MSD)) S AVRWAIT=$J($G(SWAIT(MSD))/SHZ(MSD),2,2)
 W "<td>"_AVRWAIT_"</td>"
 S AVRDLV="" I $G(SHZ(MSD)) S AVRDLV=$J($G(SDLV(MSD))/SHZ(MSD),2,2)
 W "<td>"_AVRDLV_"</td>"
 S AVRLEAV="" I $G(SHZ(MSD)) S AVRLEAV=$J($G(SLEAV(MSD))/SHZ(MSD),2,2)
 W "<td>"_AVRLEAV_"</td>"
 S AVRALL="" I $G(SHZ(MSD)) S AVRALL=$J($G(SALL(MSD))/SHZ(MSD),2,2)
 W "<td>"_AVRALL_"</td>"
 W "</tr>"
 Q
 ;
 ;
SUMDT(DT)
 N MSD,IR,A
 S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 .S IR="" F  S IR=$O(@GL@(MSDR,DT,MSD,IR)) Q:IR=""  D
 ..S A=$G(^(IR))
 ..D SUM(A,MSD)
 Q
 ;
KILL ; 
 K SHZ,SPREP,SLEAV,SWAIT,SDLV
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
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"PREPTIME"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"WAITCOURIERTIME"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"DELIVERYTIME"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"LEAVETIME"))_DLM
 S ST=ST_$$HB($$TV^%W1DICT(LNG,"ALLDLVTIME"))
 ;
 S ST=$$INVD^%L1FRM(ST,DLM)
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
 S AVRPREP="" I $G(SHZ(MSD)) S AVRPREP=$J($G(SPREP(MSD))/SHZ(MSD),2,2)
 S ST=ST_DLM_AVRPREP
 S AVRWAIT="" I $G(SHZ(MSD)) S AVRWAIT=$J($G(SWAIT(MSD))/SHZ(MSD),2,2)
 S ST=ST_DLM_AVRWAIT
 S AVRDLV="" I $G(SHZ(MSD)) S AVRDLV=$J($G(SDLV(MSD))/SHZ(MSD),2,2)
 S ST=ST_DLM_AVRDLV
 S AVRLEAV=0 I $G(SHZ(MSD)) S AVRLEAV=$J($G(SLEAV(MSD))/SHZ(MSD),2,2)
 S ST=ST_DLM_AVRLEAV
 S AVRALL="" I $G(SHZ(MSD)) S AVRALL=$J($G(SALL(MSD))/SHZ(MSD),2,2)
 S ST=ST_DLM_AVRALL
 ;
 S SH=SH+1
 S ST=$$INVD^%L1FRM(ST,DLM)
 S @GLEX@("GLOUT",SH)=ST
 Q 
 ;
HB(TX) ; 
 Q $$^%W1D2U(TX)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
