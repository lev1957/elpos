W4GAPNTD ; [ 18.08.21 15:04 ] [ 17.08.21 14:49 ] [ 
 N (JB,%ARG,%REM,MEDAT,ADDAT)
 S DT1=$$^%L1DC(MEDAT,3)  
 S DT2=$$^%L1DC(ADDAT,3)
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 D MRKV
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 D KOT
 ;
 S MKT="MSDR,MSD,DT,MHIROT,SWEB,SWEBDLV,SDLV,SREST,SMAM,SBIT,ORDQ,WEBQ,DLWEBQ,RESTQ"
 S MKT=MKT_",SMIN,DLVNET,BRUTTO,SDISC,STAW,TAWQ,WEBDLVWQ,WEBTAWQ"
 ;
 D GMSDR
 D GLNET
 F DT=DT1:1:DT2 D
 .S MSD="" F  S MSD=$O(@GMSDR@(MSD)) Q:MSD=""  D
 ..S ST=$G(@GLNET@(MSDR,DT,MSD))
 ..D PRS^%L1FRM(ST,MKT,",")
 ..;
 ..S MST(DT,MSD)=ST
 ..F J=23:1:$L(ST,",") D
 ...S MKR=$P(ST,",",J)
 ...S M=$P(MKR,"~") Q:'M
 ...S MQ(DT,MSD,M)=$P(MKR,"~",2)
 ...S MS(DT,MSD,M)=$P(MKR,"~",3)
 ...
 ;
 W "<table width=""100%"">",!
  F DT=DT1:1:DT2 D LINE(DT)
 W "</table>",!
 Q
 ;
 ;
KOT ;
 W "<span style=""font-size:"_$$^W3FSZ(14)_""">",!
  W $$^%W1DICT("GAPNETREP",MEDAT_"<>"_ADDAT) 
 W "</span>",! 
 Q
 ;
MRKV ;
 S MRKV(3)=$$^%W1DICT("TOTSALES")
 S MRKV(4)=$$^%W1DICT("WEBSALES")
 S MRKV(5)=$$^%W1DICT("DLVWEBSALES")
 S MRKV(6)=$$^%W1DICT("DLVSALES")
 S MRKV(7)=$$^%W1DICT("RESTSALES")
 S MRKV(8)=$$^%W1DICT("TAXES")
 S MRKV(9)=$$^%W1DICT("CANCELLATIONS")
 S MRKV(10)=$$^%W1DICT("ORDERSNUMBER")
 S MRKV(11)=$$^%W1DICT("WEBSORDERSNUMBER")
 S MRKV(12)=$$^%W1DICT("DLVORDERSNUMBER")
 S MRKV(13)=$$^%W1DICT("RESTORDERSNUMBER")
 S MRKV(14)=$$^%W1DICT("ORDERSDLVTIME")
 S MRKV(16)=$$^%W1DICT("BRUTTO")
 S MRKV(17)=$$^%W1DICT("DISCOUNTS")
 S MRKV(18)=$$^%W1DICT("T.A.W TOTALS")
 S MRKV(19)=$$^%W1DICT("WEB T.A.W TOTAL")
 S MRKV(20)=$$^%W1DICT("T.A.W ORDERS")
 S MRKV(21)=$$^%W1DICT("WEB ORDERS")
 S MRKV(22)=$$^%W1DICT("WEB TAW ORDERS")
 Q
 ;
GMSDR ;
 S GMSDR="^|"""_$$^W3MAIN_"""|W3MSDR"
 Q
 ;
GLNET ;
 S GLNET="^|"""_$$^W3MAIN_"""|W4GAPNET"
 Q
 ;
LINE(DT) ;
  W "<tr>"
   W "<td width=""20%"">"
     D AMUD1(DT)
   W "</td>"
   ;
   W "<td width=""70%"">"
     D AMUD2(DT)
   W "</td>"
   ;
   W "<td width=""10%"">"
     D AMUD3(DT)
   W "</td>"
  W "</tr>",!
 Q
 ;
 ;
AMUD1(DT) ;
 W "<table width=""100%"">",!
  W "<tr><td style=""font-size:"_$$^W3FSZ(14)_""" />"
   W $ZD(DT,"DD.MM.YY")
  W "</td></tr>",!
  N N S N="" F  S N=$O(MRKV(N)) Q:N=""  D
  .W "<tr><td>"_$$H2U^%L1FRM(MRKV(N))_"</td></tr>",!
 W "</table>",!
 Q
 ;
AMUD2(DT) ;
 W "<table width=""100%"">",!
  W "<tr>"
   S MSD="" F  S MSD=$O(@GMSDR@(MSD)) Q:MSD=""  D
   .W "<th>"_$G(@GMSDR(MSD))_"</th>" 
  W "</tr>",! 
 W "</table>",!
 Q
 ;
AMUD3(DT) ;
 W "<table width=""100%"">",!
 W "</table>",!
 Q
 
 
