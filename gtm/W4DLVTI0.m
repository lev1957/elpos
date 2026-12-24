W4DLVTIM ; [ 30.09.25 14:06 ] [ 19.09.25 04:53 ] [ 18.09.25 07:53 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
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
 W "<span style=""font-size:"_$$^W3FSZ(16)_""">",!
  W $$^%W1DICT("DLVTIMNETREPORT",$ZD(DT1,"DD.MM.YY")_"<>"_$ZD(DT2,"DD.MM.YY"))
 W "</span>",!
 ;
 W "<br><br>",!
 ;
 W "<div id=""divtbl"" align=""center"" dir=""LTR"" style=""margin-right:0px;padding-right:20px;height:80%;overflow:auto;"">",! 
 
 W "<table dir="""_$$^%W1DIR_""" width=""100%"" border=""1"" cellspacing=""0"" cellpadding=""4"">",!
 W "<thead class=""hdfix"">",!
 W "<tr>"
  W "<th >&nbsp;</th>"
  W "<th width=""10%"">"_$$^%W1DICT("CITY")_"</th>"
  S COLSPAN=1
  S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
  .S COLSPAN=COLSPAN+1
  .W "<th>"_$$H2U^%L1FRM($$MSD^W3R(MSD))_"</th>",!
 W "</tr>",!
 W "</thead>",!
 ;
 ;
 I $$RKZBR,$$RKZPR D  G ET
 .D KILL
 .F DT=DT1:1:DT2 D
 ..S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 ...S IR="" F  S IR=$O(@GL@(MSDR,DT,MSD,IR)) Q:IR=""  D
 ....S A=$G(^(IR))
 ....D SUM(A,MSD)
 .;
 .D TR("PREPTIME",.SPREP,.SHZ)
 .D TR("WAITCOURIERTIME",.SWAIT,.SHZ)
 .D TR("DELIVERYTIME",.SDLV,.SHZ)
 .D TR("LEAVETIME",.SLEAV,.SHZ)
 .D TR("ALLDLVTIME",.SALL,.SHZ)
 ;
 ;
 I $$RKZBR,'$$RKZPR D  G ET
 .F DT=DT1:1:DT2 D
 ..D KILL
 ..W "<tr style=""background-color:lightgrey;font-weight:bold;text-align:center"">"
 .. W "<td colspan="""_(COLSPAN+1)_""" >"
 .. W $ZD(DT,"DD.MM.YY")
 .. W "</td>"
 ..W "</tr>",!
 ..;
 ..S MSD="" F  S MSD=$O(@GL@(MSDR,DT,MSD)) Q:MSD=""  D
 ...S IR="" F  S IR=$O(@GL@(MSDR,DT,MSD,IR)) Q:IR=""  D
 ....S A=$G(^(IR))
 ....D SUM(A,MSD)
 ..  ;
 ..D TR("PREPTIME",.SPREP,.SHZ)
 ..D TR("WAITCOURIERTIME",.SWAIT,.SHZ)
 ..D TR("DELIVERYTIME",.SDLV,.SHZ)
 ..D TR("LEAVETIME",.SLEAV,.SHZ)
 ..D TR("ALLDLVTIME",.SALL,.SHZ)
 ;
 ;
 I '$$RKZBR,$$RKZPR D  G ET
 .D KILL
 .F DT=DT1:1:DT2 D
 ..S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 ...S IR="" F  S IR=$O(@GL@(MSDR,DT,MSD,IR)) Q:IR=""  D
 ....S A=$G(^(IR))
 ....D SUMIR(A,MSD,IR)
 .
 .N IR1
 .S IR1="" F  S IR1=$O(SHZ(IR1)) Q:IR1=""  D
 ..S SH=0
 ..D TRIR("PREPTIME",IR1,.SPREP,.SHZ)
 ..D TRIR("WAITCOURIERTIME",IR1,.SWAIT,.SHZ)
 ..D TRIR("DELIVERYTIME",IR1,.SDLV,.SHZ)
 ..D TRIR("LEAVETIME",IR1,.SLEAV,.SHZ)
 ..D TRIR("ALLDLVTIME",IR1,.SALL,.SHZ)
 ;
 I '$$RKZBR,'$$RKZPR D  G ET
 .F DT=DT1:1:DT2 D
 ..D KILL
 ..W "<tr style=""background-color:lightgrey;font-weight:bold;text-align:center"">"
 .. W "<td colspan="""_(COLSPAN+1)_""" >"
 .. W $ZD(DT,"DD.MM.YY")
 .. W "</td>"
 ..W "</tr>",!
 ..;
 ..S MSD="" F  S MSD=$O(@GL@(MSDR,DT,MSD)) Q:MSD=""  D
 ...S IR="" F  S IR=$O(@GL@(MSDR,DT,MSD,IR)) Q:IR=""  D
 ....S A=$G(^(IR))
 ....D SUMIR(A,MSD,IR)
 ..  ;
 ..S IR1="" F  S IR1=$O(SHZ(IR1)) Q:IR1=""  D
 ... S SH=0
 ... D TRIR("PREPTIME",IR1,.SPREP,.SHZ)
 ... D TRIR("WAITCOURIERTIME",IR1,.SWAIT,.SHZ)
 ... D TRIR("DELIVERYTIME",IR1,.SDLV,.SHZ)
 ... D TRIR("LEAVETIME",IR1,.SLEAV,.SHZ)
 ... D TRIR("ALLDLVTIME",IR1,.SALL,.SHZ)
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
SUMIR(A,MSD,IR)
 I $G(MSD)="" Q
 N IR1,STIME,QHZ
 S IR1=$$INVH^%L1FRM(IR) Q:IR1=""
 S STIME=$P(A,"~"),QHZ=$P(A,"~",2)
 S SLEAV(IR1,MSD)=$G(SLEAV(IR1,MSD))+($P(STIME,"*")*QHZ)
 S SPREP(IR1,MSD)=$G(SPREP(IR1,MSD))+($P(STIME,"*",2)*QHZ)
 S SWAIT(IR1,MSD)=$G(SWAIT(IR1,MSD))+$P(STIME,"*",3)*QHZ
 S SDLV(IR1,MSD)=$G(SDLV(IR1,MSD))+($P(STIME,"*",4)*QHZ)
 I SPREP(IR1,MSD),SWAIT(IR1,MSD) S SLEAV(IR1,MSD)=SPREP(IR1,MSD)+SWAIT(IR1,MSD)
 S SALL(IR1,MSD)=SLEAV(IR1,MSD)+SDLV(IR1,MSD)
 S SHZ(IR1,MSD)=$G(SHZ(IR1,MSD))+QHZ
 Q
 ;
 ;
TR(TXT,STIM,SHZ)
 N MSD,TIMA
 W "<tr>"
 W "<td>"_$$^%W1DICT(TXT)_"</td>"
 W "<td>&nbsp;</td>"
 S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 .I $G(SHZ(MSD)) S TIMA=$J($G(STIM(MSD))/SHZ(MSD),2,2)
 .I '$G(TIMA) S TIMA="&nbsp;"
 .W "<td>"
 . W TIMA
 .W "</td>"
 W "</tr>"
 Q
 ;
 ;
TRIR(TXT,IR1,STIM,SHZ) ;
 S SH=SH+1
 N TIMA,IR,MSD
 W "<tr>"
 W "<td>"_$$^%W1DICT(TXT)_"</td>"
 S IR=$$INVH^%L1FRM(IR1)
 D
 .I $G(SH)=1 W "<td style=""font-weight:bold"">"_$$H2U^%L1FRM(IR)_"</td>" Q
 .W "<td>&nbsp;</td>" Q
 ;
 S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 .I $G(SHZ(IR1,MSD)) S TIMA=$J($G(STIM(IR1,MSD))/SHZ(IR1,MSD),2,2)
 .W "<td>"
 . I '$G(TIMA) S TIMA="&nbsp;"
 . W TIMA
 .W "</td>"
 W "</tr>",!
 Q
 ;
KILL ; 
 K SHZ,SPREP,SLEAV,SWAIT,SDLV
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
