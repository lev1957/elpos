W3DLVDET ; [ 10.09.18 19:13 ] [ 14.11.17 18:13 ] [ 30.04.14 14:44 ] 
 N MSD,FC,%W1LNG,RT,FGHD
 W "<div align=""center"" dir="""_$$^%W1DIR_""" style=""height:100%"" >",!
 ;
 D OPTBHD
 S FGHD=$$BGHD^W3CSS($$COLOR^W3CSS) ;FGFLD
 W "<span style=""color:"_FGHD_";font-size:"_$$^W3FSZ(11)_";font-weight:bold"">",!
  W $$^%W1DICT("DELIVERIESTIME")_" : "
 W "</span>",!
 D SGTBHD
 ;
 S MSD=$$GET^%W1PRM("MSD")
 S %W1LNG=$$^%W1LNG
 S FC="black"
 S RT("WD")="50%"
 S RT("FSZ")=11
 D RUNTIME^W3MSD(MSD)
 ;
 ;W "<br >",!
 N MHMIN S MHMIN=$$MSLMHMIN^W4PRM
 I MHMIN D
 .D OPTBHD
 .W "<span style=""color:"_FGHD_";font-size:"_$$^W3FSZ(11)_";font-weight:bold"">",!
 . W $$^%W1DICT("MHMIN")_" : "
 .W "</span>",!
 .W "<span style=""color:red;font-size:"_$$^W3FSZ(11)_";font-weight:bold"">",!
 . W $J(MHMIN,2,2)
 .W "</span>",!
 .D SGTBHD
 .W "<br >",!
 W "<br >",!
 D IR2TMP
 D OPTBHD
 W "<span style=""color:"_FGHD_";font-size:"_$$^W3FSZ(11)_";font-weight:bold"">",!
  W $$^%W1DICT("DELIVERIESAREA")_" : "
 W "</span>",!
 D SGTBHD
 ;
 W "<table id=""TblIr"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black;font-size:"_$$^W3FSZ(11)_""">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
  W "<th width=""20%"">"_$$^%W1DICT("CITYNAME")_"</th>"
  W "<th width=""20%"">"_$$^%W1DICT("DISTRICTNAME")_"</th>"
  W "<th width=""20%"">"_$$^%W1DICT("DLVPAY")_"</th>"
  W "<th width=""25%"">"_$$^%W1DICT("DLVTIME")_"</th>"
  W "<th width=""35%"">"_$$^%W1DICT("DELDLVPAY")_"</th>"
  W "</tr>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .
 . W "<tr id=""trir"_N_""""
 . W " >" S I=I+1
 .
 .  W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM(A))_"&nbsp;</td>"
 .
 .  W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$AZOR(A))_"&nbsp;</td>"
 .
 .  W "<td align=""center"">"_$$DMSH(A)_"</td>"
 .
 .  W "<td align=""center"">"_$$TIME(A)_"</td>"
 .
 .  W "<td align=""center"">"_$$BITDMSH(A)_"</td>"
 . W "</tr>",!
 W "</table>",!
 W "</div>",!
 K @GL
 Q
 ;
GL S GL="^[$$^W3MAIN]TMPIR($$^%W1JB)"
 Q
 ;
SHEM(A) Q $S($P(A,"\")="":"&nbsp;",1:$P(A,"\"))
AZOR(A) Q $S($P(A,"\",2)="":"",1:$P(A,"\",2))
DMSH(A) Q $S($P(A,"\",3)="":"&nbsp;",1:$P(A,"\",3))
TIME(A) Q $S($P(A,"\",4)="":"&nbsp;",1:$P(A,"\",4))
BITDMSH(A) Q $S($P(A,"\",5)="":"&nbsp;",1:$P(A,"\",5))
 ;
IR2TMP ;
 D GL K @GL
 N I S I=0
 N W3AZR,COUNTRY
 N MSD S MSD=$$GET^%W1PRM("MSD")
 I MSD S COUNTRY=$$COUNTRY^W3R(MSD)
 I $G(COUNTRY)="" S COUNTRY="IS"
 S W3AZR=$$^W4GL("W3AZR")
 S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D
 .N A,B S A=$G(^(N)),B=$G(^(N,1)) Q:A=""
 .I '$D(@W3AZR@(COUNTRY,A)) D  Q
 ..S I=I+1
 ..S @GL@(I)=A_"\\"_B
 .N N1 S N1="" F  S N1=$O(@W3AZR@(COUNTRY,A,N1)) Q:N1=""  D
 ..S A1=$G(^(N1))
 ..S B=$G(^(N1,1)) I '$P(B,"\",4) Q  ; -- NOSHOW
 ..S I=I+1
 ..S @GL@(I)=A_"\"_A1_"\"_B
 Q
 ;
OPTBHD ;
 W "<table align=""center"" dir="""_$$^%W1DIR_"""><tr><td align=""center"">",!
 Q
SGTBHD ;
 W "</td></tr></table>",!
 Q
 
 
