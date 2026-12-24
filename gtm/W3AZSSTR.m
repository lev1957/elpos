W3AZSSTR ; [ 25.02.12 15:06 ] [ 20.12.10 14:05 ] [ 30.10.10 08:00 ]
 N (JB,%ARG,%REM)
 I '$G(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3AZSSTR","%ARG=[%ARG")
 D TMPSTR
 ;
 W "<div align=""center"" >",!
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("STREETSTABLE",$$IR)_"</span>",!
 ;
 W "<table id=""TblStr"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
   W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""33%"">"_$$^%W1DICT("STREETNAME")_"</th>"
 W "<th width=""8%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 N N,I
 ;
 I $G(%ARG("SHOW"))=0 W "<tr><td colspan=""2"" align=""center""><br>"_$$^%W1DICT("WAIT")_"<br></td></tr></table></div>",! Q
 N IRI S IRI=$$IRI Q:IRI=""
 ;;W "IRI="_IRI,!
 ;
 D STREET2TMP(IRI)
 ;
 N A F NP=1:1 Q:'$D(@TMPSTR@(NP))  D
 .S A=$G(^(NP))
 .W "<tr id=""trstr"_NP_""" >"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM(A)_"&nbsp;</td>"
 .
 .W "<td align=""center""><input type=""checkbox"" id=""chstr"_NP_""" onClick=""OnClickTbl('"_NP_"','TblStr','trstr','chstr')"" /></td>"
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
TMPSTR ;
 S TMPSTR="^[$$^W3MAIN]TMPSTR(JB)"
 Q
 ;
TMPSTR0 ;
 S TMPSTR0="^[$$^W3MAIN]TMPSTR0(JB)"
 Q
 ;
W3AZS ;
 D W3AZS^W3AZSIDK
 Q
 ;
COUNTRY(STAM) ;
 Q $$COUNTRY^W3AZSIDK
 ;
TMPAZS ;
 D TMPAZS^W3AZSIDK
 Q
 ;
TMPAZS0 ;
 D TMPAZS0^W3AZSIDK
 Q
 ;
TMPS ;
 S TMPS="^[$$^W3MAIN]TMPS(JB)"
 Q
 ;
AZOR(STAM) ;
 I $G(%ARG("AZOR")) Q %ARG("AZOR")
 N AZ S AZ=$$GET^%W1PRM("AZOR")
 I AZ["UNDEF" S AZ=""
 Q AZ
 ;
IR(STAM) ;
 N IRN,IR
 S IRN=$G(%ARG("CITY"))
 I IRN="" S IRN=$$GET^%W1PRM("IR")
 I IRN=""!(IRN["UNDEF") Q ""
 S IR=$G(@$$^W4GL("P1IR")@(IRN))
 Q IR
 ;
IRI(STAM) ;
 Q $$INV($$IR)
 ;
INV(TXT) ;
 I $$^%W1DIR="LTR" Q TXT
 Q $$INV^%L1FRM(TXT)
 ;
NOSHOW(IRN,STRI) ;
 N N,I,OK
 I STRI["%" Q 1
 S STRI=$$SPA(STRI)
 ;
 N IND,OK,ISTR,A
 D TMPSTR,TMPAZS,TMPS
 S OK=0
 ;
 I $D(@TMPS@(STRI)) S OK=1
 ;
 Q OK
 ;
MV2STRPRM(STAM) ;
 Q $G(%ARG("MV2STR"))
 ;;Q $$GET^%W1PRM("MV2STRS")
 ;
MV2AZORPRM(STAM) ;
 Q $G(%ARG("MV2AZOR"))
 ;;Q $$GET^%W1PRM("MV2AZORS")
 ;
KILLSTRPRM ;
 ;;D KILL^%W1PRM("MV2STRS")
 Q
 ;
KILLAZORPRM ;
 ;;D KILL^%W1PRM("MV2AZORS")
 Q
 ;
SPA(TXT) ;
 Q $$SPA^%L1FRM(TXT)
 ;
NEWTMP(PRM) ;
 N IR,CDMV
 S IR=$P(PRM,";") Q:IR=""
 S CDMV=$P(PRM,";",2)
 S %ARG("MV2AZOR")=CDMV
 D STREET2TMP($$INV(IR))
 Q
 ;
STREET2TMP(IRI) ;
 N A,N,I,J,OK,IRN,STRI
 D TMPAZS,TMPSTR,TMPS,W3AZS
 S OK=0,IRN=0
 S IR=$$SPA($$INV(IRI))
 S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  I $$SPA($G(^(N)))=IR S IRN=N Q
 I 'IRN Q
 ;
 K @TMPS
 ;
 S N="" F  S N=$O(@W3AZS@(N)) Q:N=""  D
 .S STRI=$$SPA($P(N,":")) Q:STRI=""
 .S @TMPS@(STRI)=""
 ;
 S N="" F  S N=$O(@TMPAZS@(N)) Q:N=""  D
 .S A=$P($G(^(N)),":")
 .S STRI=$$SPA(A) Q:STRI=""
 .S @TMPS@(STRI)=""
 ;
 ;;W "MV2STRPRM="_$$MV2STRPRM
 I $L($$MV2STRPRM) D  D KILLSTRPRM
 .D TMPAZS0
 .N PRM S PRM=$$MV2STRPRM
 .I $E(PRM,$L(PRM))=";" S PRM=$E(PRM,1,$L(PRM)-1)
 .N J,NS,RHVI
 .F J=1:1:$L(PRM,";") D
 ..S NS=$P(PRM,";",J) Q:NS=""
 ..S RHVI=$$SPA($P($G(@TMPAZS0@(NS)),":")) Q:RHVI=""
 ..K @TMPS@(RHVI)
 ;
 I $L($$MV2AZORPRM) D  D KILLAZORPRM
 .N PRM S PRM=$$MV2AZORPRM
 .I $E(PRM,$L(PRM))=";" S PRM=$E(PRM,1,$L(PRM)-1)
 .N J,NS,RHV,RHVI
 .F J=1:1:$L(PRM,";") D
 ..S NS=$P(PRM,";",J) Q:NS=""
 ..S RHV=$$SPA($G(@TMPSTR@(NS))) Q:RHV=""
 ..S RHVI=$$INV(RHV)
 ..S @TMPS@(RHVI)=""
 ;
 S N="",I=0 K @TMPSTR
 F  S N=$O(^[$$^W3MAIN]P1STREET($$COUNTRY^W3PRM,IRI,N)) Q:N=""  D
 .;;W !,"N="_N
 .I $$NOSHOW(IRN,N) Q
 .S I=I+1,@TMPSTR@(I)=$$INV($$SPA(N))
 .;;W "I="_I,!
 ;
 ;;K @TMPS
 Q
 ;
 ;
NOCHANGE(IRI) ;
 N N,OK
 D TMPSTR0 K @TMPSTR0
 M @TMPSTR0=@TMPSTR
 K @TMPSTR
 D STREET2TMP(IRI)
 S OK=1
 S N="" F  S N=$O(@TMPSTR@(N)) Q:N=""  I '$D(@TMPSTR0(N))!($G(@TMPSTR0(N))'=$G(@TMPSTR(N))) S OK=0 Q
 S N="" F  S N=$O(@TMPSTR0@(N)) Q:N=""  I '$D(@TMPSTR(N))!($G(@TMPSTR0(N))'=$G(@TMPSTR(N))) S OK=0 Q
 K @TMPSTR0
 Q OK
