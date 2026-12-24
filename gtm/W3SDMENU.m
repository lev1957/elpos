W3SDMENU(MSD) ; [ 10.08.21 12:02 ] [ 16.10.16 12:15 ] [ 30.10.10 08:09 ] 
 N N
 D PUT^%W1PRM("MSD",MSD)
 W "<div align=""center"">",!
 W "<table width=""80%"" dir="""_$$^%W1DIR_""" style=""background-color:white;color:black"" >",!
 S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
 .N A S A=$G(^(N)) Q:A=""  I '$$^W4VWGR(N) Q
 .W "<tr><a name=""A"_N_""">"
 .W " <td colspan=""3"" align=""center"""
 .W " style=""background-image:url('w3sdmnbg1.png');color:white;font-size:"_$$^W3FSZ(16)_""""
 .W " onMouseOver=""this.style.cursor='pointer'"""
 .W " onClick=""ShowGr('"_N_"',"_(1-$G(^[$$^W3MAIN]TMPFL(JB,N)))_")"" >"
 .W $$H2U^%L1FRM(A)_"</td></a></tr>",!
 .I +$G(%ARG("GROUP"))=N D
 ..S ^[$$^W3MAIN]TMPFL(JB,N)=1-$G(^[$$^W3MAIN]TMPFL(JB,N))
 ..Q:'^[$$^W3MAIN]TMPFL(JB,N)
 ..D SHOWGR(N)
 W "</table>",!
 Q
SHOWGR(N)
 N NP S NP="" F  S NP=$O(@$$^W4GL("PAR")@(NP)) Q:NP=""  D
 .N B S B=$G(^(NP)) Q:B=""  N NM,MH,IHTML
 .I $$SUG^W4P(NP)'=N Q
 .I $$NOPAR^W4PRTVW(NP) Q
 .S NM=$P(B,"**"),MH=$P(B,"**",2)
 .S MH=$J(MH,2,2)
 .S IHTML="<td width=""80%"">"
 .S IHTML=IHTML_"<span style=""color:#d90300;font-size:"_$$%W3FSZ_""">"
 .S IHTML=IHTML_"&nbsp;&nbsp;"_$$H2U^%L1FRM(NM)_"<br />"
 .S IHTML=IHTML_"<span style=""color:black; font-size:"_$$^W3FSZ(11)_""">&nbsp;&nbsp;"
 .N I,ST,LINE S ST="" F I=1:1 Q:'$D(@$$^W4GL("L1TIP")@("MTK",NP,I))  D
 ..S LINE=$G(^(I))
 ..S ST=ST_$$SPA^%L1FRM(LINE)_" "
 .S IHTML=IHTML_$$H2U^%L1FRM(ST)
 .S IHTML=IHTML_"</span></td>"
 .S IHTML=IHTML_"<td width=""8%"">"_MH_"</td>"
 .N PIC S PIC=$$GETPIC^W3ENTER(NP)
 .S IHTML=IHTML_"<td width=""12%""><img src="""_$P(PIC,"~",2)_""" width=""100"" height=""67""></td>"
 .W "<tr>"_IHTML_"</tr>",!
 .W "<tr><td colspan=""3"" height=""3pt"" ><hr></td></tr>",!
 Q
 
 
