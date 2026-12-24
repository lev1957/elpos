W3KVPRT ; [ 05.08.23 11:52 ] [ 03.08.23 16:10 ] [ 23.11.22 12:58 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 I $G(%ARG("NEWSET")) Q
 I $G(%ARG("SET"))=0 Q
 I $G(%ARG("SHOW"))=0 Q
 D PUT^%W3DEB("W3KVPRT","%ARG=[%ARG & SRCH=SRCH")
 I $D(%ARG("KV")) D PUT^%W1PRM("KV",%ARG("KV"))
 ;
 D GLPRT
 ;
 W "<div align=""center"" >",!
 D CHECKALL("")
 ;
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
  I $G(%ARG("SET"))!$G(%ARG("PRTBH")) S WDCD=8
  ;
  W "<th>"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th>"_$$^%W1DICT("ITEMNAME")_"</th>"
  W "<th>"_$$^%W1DICT("PRICE")_"</th>"
  I '$G(%ARG("PRTBH")) W "<th>"_$$^%W1DICT("ITEMSGROUP")_"</th>"
  W "<th>"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 ;
 I '$L($G(SRCH)),$$MSG^W4MUCHIT($G(%ARG("KV"))) Q
 ;
 N N,I,VIB
 S N="",I=0 F  S N=$O(@GLPRT@(N)) Q:N=""  D
 .N SUG S SUG=$$SUG(N)
 .S VIB=1
 .D
 ..;;I '$$MSDPRT,'$$KVZRKZ,SUG,$D(@$$^W4GL("PARSUG")@(SUG))=0 S VIB=0 Q
 ..I '$$MSDPRT,'$$KVZRKZ,$G(%ARG("CDKV")),%ARG("CDKV")=SUG S VIB=0 Q
 ..I $G(%ARG("SET"))!$G(%ARG("MEAT")),$D(^[$$^W3MAIN]TMPSET($$^%W1JB,N)) S VIB=0 Q
 ..;
 ..I $G(%ARG("PRTBH")),$D(^[$$^W3MAIN]TMPPAR($$^%W1JB,N)) S VIB=0 Q
 ..I $$MSDPRT!$$KVZRKZ,$D(^[$$^W3MAIN]TMPPAR($$^%W1JB,N)) S VIB=0 Q
 ..I SUG,$G(%ARG("KV")),%ARG("KV")'=SUG S VIB=0 Q
 ..I '$$KVZRKZ,$G(%ARG("KV"))="NO",SUG S VIB=0 Q
 ..I $L($G(SRCH)),'$$^W1SRCH(SRCH,N) S VIB=0 Q
 .
 .Q:'VIB 
 .
 .W "<tr id=""trprt"_N_""" "
 . W $$STYLE^W4PRTVW(N)
 .W ">" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 .
 .W "<td align=""center"" "
 . W ">&nbsp;"_$J($$MH^W4P(N),2,2)_"&nbsp;"
 .W "</td>"
 .
 .I '$G(%ARG("PRTBH")) D
 ..W "<td align=""center"">&nbsp;"_$$SUG1(N)_"&nbsp;</td>"
 .
 .N ID,PROC
 .S ID="chprt"_N
 .S PROC="OnClickTbl('"_N_"','TblPrt','trprt','chprt')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
GLPRT ;
 I $D(%ARG("SET"))!$G(%ARG("MEAT")) S GLPRT=$$^W4GL("PAR") Q
 I $D(%ARG("PRTBH")) S GLPRT=$$^W4GL("PAR") Q
 I $$MSDPRT!$$KVZRKZ S GLPRT=$$^W4GL("PAR") Q
 S GLPRT="^[$$^W3MAIN]TMPPAR($$^%W1JB)"
 Q
 ;
SUG(PAR) N GLPRT D GLPRT
 ;;I $$KVZRKZ Q $G(@$$^W4GL("W4KVZRKZ")@(PAR))
 Q $P($G(@GLPRT@(PAR)),"**",5)
 ;
SUG1(PAR) ;
 N SUG S SUG=$$SUG(PAR)
 I 'SUG Q $$^%W1DICT("NOGROUP")
 ;;I $$KVZRKZ Q $$H2U^%L1FRM($G(@$$^W4GL("W4GRC")@(SUG)))
 Q $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(SUG)))
 ;
 ;
CHECKALL(NM,TBID,CHKID) ;
 I $G(NM)="" S NM="ITEMSTABLE"
 I $G(TBID)="" S TBID="TblPrt"
 I $G(CHKID)="" S CHKID="chprt"
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""98%"" >",!
 W " <tr>"
  W "<td width=""80%"">"
   W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"
    W $$^%W1DICT(NM)
   W "</span>",!
  W "</td>",!
  W "<td>"
   W $$^%W1DICT("SIGNALL")_"&nbsp;"
   W "<input type=""checkbox"" id=""chktbl"" onClick=""ClickChkTbl(this,'"_TBID_"','"_CHKID_"')"" />",!
  W "</td>",!
 W " </tr>",!
 W "</table>",!
 Q
 ;
MSDPRT(STAM) ; 
 Q $$MSDPRT^W3KVPIDK 
 ;
KVZRKZ() ; 
 Q $$KVZRKZ^W3KVPIDK 
 ;
SIGNPRT(N) ; 
 W $$^W4TOUCH_"=""OnClickTbl('"_N_"','TblPrt','trprt','chprt')"" "
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
