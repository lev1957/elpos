W4SPVPRN(SHORT) ; [ 04.11.19 17:52 ] [ 09.06.18 09:26 ] [ 10.03.17 18:49 ] 
 N (JB,%ARG,%REM,SHORT)
 I $G(%ARG("SHOW"))=0 Q
 I $G(SHORT),$G(%ARG("SCR"))="W4LEVPR" D  Q
 .D ^W4DCLKS("","",$G(%ARG("PRINT")))
 ;
 S %ARG("PRINT")=1
 D GLOB^W4SPIDK
 ;
 I $$SCR'="",$D(@$$^W4SCR@($$SCR)) D  G BG
 .D GETSCR^W4SPVIDK
 .D FRMRKV^%W1FREPA(SCR)
 ;
 D GETRKVZ^W4SPVIDK
 ;
BG ;
 W "<span style=""color:darkred;font-size:"_$$^W3FSZ(18)_""">"_$$H2U^%L1FRM($$TBLNAME^W4SPIDK)_"</span>",!
 ;
 S RSZ=0,SRSZ=0,SPG=59
 S N=$S(GLOB0="LKH":999,1:"")
 ;
 I $G(SHORT) D  Q
 .W "<br /><br />",!
 .W "<table width=""60%"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""font-size:"_$$^W3FSZ(12)_""">",!
 .W "<tr style=""background-color:brown;color:white""><th>"_$$H2U^%L1FRM($G(MRKVZ(1,1)))_"</th><th>"_$$H2U^%L1FRM($G(MRKVZ(2,1)))_"</th></tr>"
 .I '$G(%ARG("ABCSORT")) D
 ..N NM F  S N=$O(@GLOB@(N)) Q:N=""  D
 ...S NM=$G(^(N))
 ...I GLOB0="NAME" S NM=$G(^(N,1))
 ...D SHOWLINE(N,NM)
 .
 .I $G(%ARG("ABCSORT")) D
 ..N VRM S VRM=$$^W4MAIN("VRMABC") K @VRM
 ..N NM,IND S IND=""
 ..F  S N=$O(@GLOB@(N)) Q:N=""  D
 ...S NM=$P($G(^(N)),"**")
 ...S IND=$$^W4ABCIND(N,NM) Q:IND=""
 ...S @VRM@(IND)=N
 ..S IND="" F  S IND=$O(@VRM@(IND)) Q:IND=""  D
 ...S N=$G(^(IND))
 ...S NM=$G(@GLOB@(N))
 ...I GLOB0="NAME" S NM=$G(^(N,1))
 ...D SHOWLINE(N,NM)
 ..;;K @VRM
 .W "</table>",!
 ;
 F  S N=$O(@GLOB@(N)) Q:N=""  D
 .N N1 S N1="" F  S N1=$O(MRKVZ(N1)) Q:N1=""  K MRKVZ(N1,"VL")
 .S %ARG("KEY")=N,SH=0
 .S MRKVZ(1,"VL")=$G(%ARG("KEY"))
 .K @$$^W4MAIN("TMPARG")@("VL")
 .D PC^W4SPVIDK
 .K @$$^W4MAIN("TMPARG")@("VL")
 .S RSZ=$J(SH*.9,0,0)
 .S SRSZ=SRSZ+RSZ
 .I SRSZ+RSZ>SPG D  Q
 ..D PROGON S SRSZ=0
 Q
 ;
PROGON ;
 W "<p style=""page-break-before:always"">",!
 Q
 ;
SCR(STAM) I $D(%ARG("SCR")) Q %ARG("SCR")
 Q $G(@$$^W4MAIN("TMPARG")@("SCR"))
 ;
SHOWLINE(ITEM,NM) ;
 W "  <tr>"
  W "<td align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
   I $G(GLOB0)="NAME",'$$GET1^W4LEVPR(ITEM,"PAIL") W "style=""color:lightgrey"" "
  W ">"
   W ITEM_" &nbsp; "_$$H2U^%L1FRM(NM)
  W "</td>",!
  I $G(GLOB0)="NAME" W "<td>"_$$H2U^%L1FRM($$KVZ1^W4LEVPR(ITEM))_"</td>"
  W "</tr>",!
  Q
 
 
 
 
 
 
 
 
 
 
 
 
