W3FDBBD ; [ 12.09.17 13:52 ] [ 14.11.08 15:03 ] [ 13.11.08 15:06 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT,MSD,MSDR)
 Q:'$G(MEDAT)
 W "<div align=""center"">",!
 W "<table width=""70%"" border=""1""><tr><td>",!
 W "<table border=""0"" width=""100%"" dir="""_$$^%W1DIR_""" bgcolor=""white"">",!
 ;
 D GL
 K @GLTMP S I=0
 I $G(MSD) D  G ET
 .N N S N="" F  S N=$O(@GL@(MSD,N)) Q:N=""  D FRMTMP(MSD,N)
 .D SHOW
 I $G(MSDR) D
 .N REST S REST="" F  S REST=$O(^[$$^W3MAIN]W3MSDR(MSDR,REST)) Q:REST=""  D
 ..I $$DLVWEB^W4DLVCSR,+MSDR=+REST Q
 ..N N S N="" F  S N=$O(@GL@(REST,N)) Q:N=""  D FRMTMP(REST,N)
 .D SHOW
 ;
ET W "</table></td></tr></table>",!
 W "</div>",!
 K @GLTMP Q
 ;
GL S GL="^[$$^W3MAIN]W3RCN"
 S GLTMP="^[$$^W3MAIN]TMPFDB(JB)"
 Q
FRMTMP(MSD,N)
 N A S A=$G(@GL@(MSD,N))
 N DT S DT=+$P(A,"\",4) Q:'DT
 M @GLTMP@(DT,MSD,N)=@GL@(MSD,N)
 Q
SHOW ;
 F DT=ADDAT:-1:MEDAT D
 .Q:'$D(@GLTMP@(DT))
 .D HEADDT(DT)
 .S HZ=""
 .N REST S REST="" F  S REST=$O(@GLTMP@(DT,REST)) Q:REST=""  D
 ..F  S HZ=$O(@GLTMP@(DT,REST,HZ)) Q:HZ=""  D
 ...S A=$G(^(HZ))
 ...D SHOWFDB(DT,REST,HZ,A)
 Q
HEADDT(DT) ;
 W "<tr><td align=""center"" style=""font-size:"_$$^W3FSZ_";color:red"" >"_$$^%L1DC(DT,1)_"</td></tr>",!
 Q
SHOWFDB(DT,MSD,HZ,A)
 N NAME,PELE,EMAIL
 S NAME=$P(A,"\",1)
 S PELE=$P(A,"\",2)
 S EMAIL=$P(A,"\",3)
 ;
 I $G(%ARG("MSDR")),'$G(%ARG("MSD")) D
 .W "<tr><td style=""text-align:center;color:green;font-weight:bold;font-size:"_$$^W3FSZ(12)_""" >"_$$H2U^%L1FRM($$MSD^W3R(MSD))_"</td>",!
 W "<tr><td><table width=""100%"" border=""0""><tr>",!
  N CLRORD S CLRORD="red"
  I $D(@$$^W3ORD(HZ)@(HZ)) S CLRORD="green;cursor:pointer"
  W "<td style=""color:"_CLRORD_";width:10%;font-size:"_$$^W3FSZ(12)_";font-weight:bold"" "_$$SHOWORD(HZ)_" >"_HZ_"</td><td width=""2%"">&nbsp;</td>",!
  W "<td style=""color:brown;width:7%"">"_$$^%W1DICT("NAME")_" : </td><td style=""color:blue;width:15%"">"_$S(NAME="":"&nbsp;",1:$$H2U^%L1FRM(NAME))_"</td><td>&nbsp;</td>",!
  W "<td style=""color:brown;width:7%"">"_$$^%W1DICT("PELE")_" : </td><td style=""color:blue;width:16%"">"_$S(PELE="":"&nbsp;",1:PELE)_"</td><td>&nbsp;</td>",!
  W "<td style=""color:brown;width:9%"">"_$$^%W1DICT("EMAIL")_" : </td><td style=""color:blue;width:25%"">"_$S(EMAIL="":"&nbsp;",1:EMAIL)_"</td>",!
 W "</tr></table></td></tr>",!
 ;
 ;
 N TXT,TXT1 S TXT=""
 N I F I=1:1 Q:'$D(@GLTMP@(DT,MSD,HZ,I))  D
 .N A S A=$G(^(I)) S TXT1=""
 .N J F J=1:1:$L(A,"_") S TXT1=$$H2U^%L1FRM($P(A,"_",J))_"<BR>"_TXT1
 .S TXT=TXT_TXT1_" "
 ;
 W "<tr style=""color:black""><td>"_TXT_"</td></tr>",!
 W "<tr><td><hr /></td></tr>",!
 Q
SHOWORD(HZ) ;
 I '$D(@$$^W3ORD(HZ)@(HZ)) Q ""
 N PRMHZ S PRMHZ=HZ_"~"_$G(MEDAT)_"~"_$G(ADDAT)
 S A=" onClick=""ShowOrd('"_HZ_"','"_PRMHZ_"')"""
 Q A
 
