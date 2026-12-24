W3PHRCMN ; [ 05.08.23 07:10 ] [ 03.08.23 05:49 ] [ 12.07.16 08:02 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 S SRCH=$$CNWEB^%L1FRM($G(SRCH))
 D PUT^%W3DEB("W3PHRCMN","%ARG=[%ARG & SRCH=SRCH")
 D GL
 W "<div align=""center"" >",!
 ;;W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("COMMENTSTABLE")_"</span>",!
 D CHECKALL^W3KVPRT("COMMENTSTABLE","TblCmn","chcmn")
 W "<table id=""TblCmn"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""8%"">"_$$^%W1DICT("CMNTCODE")_"</th>"
 W "<th >"_$$^%W1DICT("CMNTNAME")_"</th>"
 W "<th width=""8%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 ;
 N N,I
 N MAIN S MAIN=$$MAIN
 I '$D(@GL) D
 .L +@GL:1
 .D GETTMP^W3PHRIDK(MAIN)
 .L -@GL
 ;
 D PUT^%W3DEB("W3PHRCMN","MAIN=MAIN")
 ;
 S N="",I=0 F  S N=$O(@$$^W4GL("P1CODH")@(N)) Q:N=""  D
 .N NM S NM=$G(^(N))
 .I $L($G(SRCH)),'$$^W1SRCH(SRCH,N,NM) Q
 .N OK S OK=1
 .I MAIN D
 ..N N1 S N1="" F  S N1=$O(@GL@(MAIN,N1)) Q:N1=""  D:N=$G(^(N1))  Q:'OK
 ...N PRM S PRM=$G(%ARG("CDMV2CM")) S OK=0 Q:PRM=""
 ...N J F J=2:1:$L(PRM,";") S CD=$P(PRM,";",J) D
 ....I CD,CD=N S OK=1
 .Q:'OK
 .S OK=1
 .I $D(%ARG("CDMV2HR")) D
 ..N PRM S PRM=%ARG("CDMV2HR")
 ..N J F J=1:1:$L(PRM,";") S CD=$P(PRM,";",J) D
 ...I CD,CD=N S OK=0
 .Q:'OK
 .W "<tr id=""trcmn"_N_""" >" S I=I+1
 .W "<td id=""cd"_N_""" width=""5%"">&nbsp;"_N_"&nbsp;</td>"
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($G(@$$^W4GL("P1CODH")@(N)))_"&nbsp;</td>"
 .N ID,PROC
 .S ID="chcmn"_N
 .S PROC="OnClickTbl('"_N_"','TblCmn','trcmn','chcmn')"
 .D ^W4TDCHBX(ID,PROC)
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
GL ;
 S GL="^[$$^W3MAIN]TMPCMN(JB)"
 Q
MAIN(STAM) ;
 I $G(%ARG("MAIN"))'="" Q %ARG("MAIN")
 Q $$GET^%W1PRM("MAIN")
 
 
 
 
 
 
 
 
