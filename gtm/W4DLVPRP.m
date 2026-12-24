W4DLVPRP ; [ 01.08.23 16:40 ] [ 31.07.23 15:12 ] [ 01.03.22 11:52 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 I '$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) Q
 ;
 S DT1=$$^%L1DC($G(%ARG("MEDAT")),3)
 S DT2=$$^%L1DC($G(%ARG("ADDAT")),3)
 ;
 ;
 S GL="^|"""_$$^W3MAIN_"""|W4DLVPRP"
 S MSDR=$G(%ARG("MSDR")) I MSDR="" W " MSDR NOT DEFINED !" Q
 S GLMSDR="^|$$^W3MAIN|W3MSDR("_MSDR_")"
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",! 
 W "<span style=""font-size:"_$$^W3FSZ(16)_""">",!
  W $$^%W1DICT("DLVPRPNETREPORT",$ZD(DT1,"DD.MM.YY")_"<>"_$ZD(DT2,"DD.MM.YY"))
 W "</span>",!
 ;
 W "<br><br>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""100%"" border=""1"" cellspacing=""0"" cellpadding=""4"">",!
 W "<tr>"
  S COLSPAN=1
  S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
  .S COLSPAN=COLSPAN+1
  .W "<th>"_$$H2U^%L1FRM($$MSD^W3R(MSD))_"</th>",!
 W "</tr>",!
 ;
 ;
 I $$RKZPR D  G ET
 .K SHZ,STIM
 .F DT=DT1:1:DT2 D
 ..S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 ...S A=$G(@GL@(MSDR,DT,MSD))
 ...S SHZ(MSD)=$G(SHZ(MSD))+$P(A,"~",2)
 ...S STIM(MSD)=$G(STIM(MSD))+($P(A,"~")*$P(A,"~",2))
 .
 .W "<tr>"
 .S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 ..S TIMA="&nbsp;" I $G(SHZ(MSD)) S TIMA=$J($G(STIM(MSD))/SHZ(MSD),2,2)
 ..W "<td>" ;;_"<span style=""color:grey;font-size:"_$$^W3FSZ(8)_""">"_$G(SHZ(MSD))_"</span><br>"
 .. W TIMA
 ..W "</td>"
 .W "</tr>"
 ;
 ;
 I '$$RKZPR D  G ET
 .F DT=DT1:1:DT2 D
 ..K SHZ,STIM
 ..W "<tr style=""background-color:lightgrey;font-weight:bold;text-align:center"">"
 .. W "<td colspan="""_COLSPAN_""" >"
 .. W $ZD(DT,"DD.MM.YY")
 .. W "</td>"
 ..W "</tr>",!
 ..;
 ..S MSD="" F  S MSD=$O(@GL@(MSDR,DT,MSD)) Q:MSD=""  D
 ...S A=$G(@GL@(MSDR,DT,MSD))
 ...S SHZ(MSD)=$P(A,"~",2)
 ...S STIM(MSD)=$P(A,"~",1)
 ..  ;
 ..W "<tr>"
 ..S MSD="" F  S MSD=$O(@GLMSDR@(MSD)) Q:MSD=""  D
 ...S TIMA="&nbsp;" I $G(STIM(MSD)) S TIMA=$J(STIM(MSD),2,2)
 ...W "<td>" ;;_"<span style=""color:grey;font-size:"_$$^W3FSZ(8)_""">"_$G(SHZ(MSD))_"</span><br>"
 ... W TIMA
 ...W "</td>"
 ..W "</tr>",!
 ;
 ;
ET W "</table>",!
 W "</div>",!
 Q
 ;
RKZPR(STAM) ;
 Q $G(%ARG("RKZPR"))
 ;
RKZBR(STAM) ;
 Q $G(%ARG("RKZBR"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
