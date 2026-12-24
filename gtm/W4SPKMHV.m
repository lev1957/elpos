W4SPKMHV ; [ 29.12.21 08:22 ] [ 05.01.14 07:18 ] [ 03.01.14 19:39 ] 
 N (JB,%ARG)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W4SPKMHV","%ARG=[%ARG")
 S DAT=$G(%ARG("DAT"))
 I 'DAT W "PRICESLIST DATE NOT DEFINED !"
 S DT=$$^%L1DC(DAT,3)
 ;
 D GLTMPPAR
 ;
 S SPK=$G(%ARG("SPK")) Q:'SPK
 D PAR2TMP(SPK,DT)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"
  F J=1:1:24 W "&nbsp;"
  W $$CAPTION(SPK)
 W "</span>",!
 W "&nbsp;&nbsp;"_$$^%W1DICT("DATE",DAT)
 ;
 W "<table id=""TblSpP"" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""15%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""35%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th width=""15%"">"_$$^%W1DICT("SUPPLITEMCODE")_"</th>"
 W "<th width=""15%"">"_$$^%W1DICT("SUPPLIERPRICE")_"</th>"
 W "</tr>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GLTMPPAR@(N)) Q:N=""  D
 .W "<tr id=""trspkmh"_N_""" >" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEMPAR(N))_"&nbsp;</td>"
 .
 .N ITSP S ITSP=$P($G(@GLTMPPAR@(N)),"\",2),BGR="white"
 .
 .W "<td align=""center"">"_ITSP_"</td>"
 .
 .N MHSP S MHSP=$P($G(@GLTMPPAR@(N)),"\")
 .I MHSP="" S MHSP=$$^%W1DICT("NOTDEFINED"),BGR="yellow"
 .I MHSP S MHSP=$J(MHSP,2,2),BGR="white"
 .
 .W "<td align=""center"">"
 . W MHSP
 .W "</td>",!
 .
 .W "</tr>",!
 W "</div>",!
 Q
 ;
GLTMPPAR S GLTMPPAR="^[$$^W3MAIN]TMPPAR($$^%W1JB)"
 Q
 ;
DEL(SPK,DT) ;
 N CD,NM,MH,DESC,GR,SHOW
 D PUT^%W3DEB("W4SPKMH-DEL","SPK=SPK & GLTMPPAR = GLTMPPAR")
 Q:'$G(SPK)
 K @$$GLSPKMHI@(SPK,DT)
 N N S N="" F  S N=$O(@$$GLSPKMH@(SPK,N)) Q:N=""  K @$$GLSPKMH@(SPK,N,DT)
 Q
 Q
 ;
 ;
PAR2TMP(SPK,DT) ;
 Q:'$G(SPK)
 D GLTMPPAR K @GLTMPPAR
 N N S N="" F  S N=$O(@$$GLSPKMHI@(SPK,DT,N)) Q:N=""  D
 .S @GLTMPPAR@(N)=$G(@$$GLSPKMH@(SPK,N,DT))
 Q
 ;
GLSPKMH(STAM) ;
 Q $$GLSPKMH^W4SPKMH
 ;
GLSPKMHI(STAM) ;
 Q $$GLSPKMHI^W4SPKMH
 ;
GLSPKMHP(STAM) ;
 Q $$GLSPKMHP^W4SPKMH
 ;
CAPTION(SPK) ;
 Q $$CAPTION^W4SPKMH(SPK)
 ;
GLSP N GL D GL^W4SPK S GLSP=GL
 Q
 ;
SHEMPAR(PAR) ;
 Q $$MLNAME^W4MLPRT(PAR)
 ;
MHAL(PAR) ;
 Q $$MHAL^W4MLPRT(PAR)
 ;
SUGP(STAM) ;
 Q $$GLSUGP^W4MLPRT
 
