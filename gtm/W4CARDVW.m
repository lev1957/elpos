W4CARDVW ; [ 09.06.25 16:47 ] [ 11.09.24 05:44 ] [ 10.09.24 11:44 ] 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I $$VP="BSL" D  Q
 .N TMP S TMP=$$TMP^WBSTAT
 .S %ARG("HD")="CUSTOMSTATUS"
 .I $$^WBPARAM("ORD")="NKD" D
 ..K @TMP
 ..
 .D ^WBSHOW(TMP)
 ;
 I $L($G(%ARG("HD"))) D PUT^%W1PRM("HD",%ARG("HD"))
 I $G(%ARG("HD"))="",$L($$GETP^%W1PRM("HD")) S %ARG("HD")=$$GETP^%W1PRM("HD")
 ;
 I $$VP="VCARD" D VC
 ;
 ;;I $G(%ARG("MSG"))'?.P!($$VP="VCARD"&($$VZ="SHOWBONUS")) D  ; ;; --> 9.06.25
 I $G(%ARG("MSG"))'?.P!($$VP="VCARD"&($$VZ["BONUS")) D  ; ;; --> 9.06.25
 .W "<br>",!
 .W "<div id=""divbut"" align=""center"" dir="""_$$^%W1DIR_""">",!
 . I $$VZ="ACT"!($$VZ="DEACT")!($$VZ="DETAILS") D
 .. ;;W "   <input type=""button"" class=""btn"" style=""color:green;width:120px"" value="""_$$^%W1DICT("PRINT")_""" "_$$^W4TOUCH_"=""Print('"_$$VP_"')"">"
 .. D ^W4BTN("PRINT","Print('"_$$VP_"')","blue")
 .. W "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
 . ;;W "   <input type=""button"" class=""btn"" style=""color:red;width:120px"" value="""_$$^%W1DICT("BACK")_""" "_$$^W4TOUCH_"=""BackOK('"_$$VP_"')"">"
 . D ^W4BTN("BACK","BackOK('"_$$VP_"')","red")
 .W "</div>",!
 .
 Q
 ;
 ;
TDNM ;
 W "<td style=""color:black;font-size:"_$$^W3FSZ(18)_""">"
 Q
RZD D TDNM W " : </td>"
 Q
 ;
TDRKV(VP) ;
 W "<td style=""font-size:"_$$^W3FSZ(18)_""" dir=""LTR"" >"
 Q
 ;
SPACE W "<tr><td>&nbsp;</td></tr>",!
 Q
 ;
 ;
 ;
VW(VP,IND,WD) ;
  ;
 I $L($$VP)&($$LASTSTAGE^W4CARDKB()'?.P) D  ;-- POK-T' 4TO VVEDENO V PRED ZAPR
  .D CRTMPSHOW
  .Q:'$D(@$$^W4MAIN("TMPSHOW"))
  .N NP,K S NP="" F K=1:1 S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""
  .N WD S WD=12*K S:WD>90 WD=90
  .S WD=WD_"%"
  .W "<table dir="""_$$^%W1DIR()_""" width="""_WD_""" border=""1"" cellspacing=""0"">",!
  .W "<tr>",!
  .N NP S NP="" F  S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""  D
  ..S A=$G(^(NP))
  ..S NM=$P(A,";")
  ..D TH W $$^%W1DICT(NM)_"</th>",!
  .W "</tr>",!
  .W "<tr>",!
  .N NP S NP="" F  S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""  D
  ..S A=$G(^(NP))
  ..S VL=$P(A,";",2)
  ..N NOHB S NOHB=0
  ..W "<td "_$$STYLEBOLD_" "_$S(VL?."-"1N.N.".".N:" dir=""LTR""",1:" dir="""_$$^%W1DIR_"""")_" >"_$$RKV(VL)_"</td>",!
  .W "</tr>",!
  .W "</table>",!
  .W "<br />",!
 ;
  D  ;
  .I '$L($$VP)!'$L($$VZ) Q
  .
  .D VWTBL($$VP,$$VZ,"W4ASK","W4TMPANS")
  .
  .Q:'$G(%ARG("END"))
  .;
END W "</div>",!
  Q
  ;
  ;
CRTMPSHOW ;
 N N,VZ,A,VL,NM,CD
 S VZ="SHOWTMP"
 K @$$^W4MAIN("TMPSHOW")
 S N="" F  S N=$O(^[$$^W3MAIN]W4ASK(VP,VZ,N)) Q:N=""  D
 .S A=$G(^(N))
 .S CD=A Q:CD=""
 .I '$D(@$$^W4TMPANS@(VP,CD)) Q
 .N OK S OK=1
 .I $L($G(%ARG("VZ"))) D  ; -- NE VYSV REKV TEK ZAPROSA
 ..N N1 S N1="" F  S N1=$O(@$$^W4ASK@(VP,%ARG("VZ"),N1)) Q:N1=""  D  Q:'OK
 ...I $P($G(^(N1)),";")=CD S OK=0
 .Q:'OK
 .S @$$^W4MAIN("TMPSHOW")@(N)=$P(A,";")_";"_$$GET(VP,CD)
 Q
 ;
 ;
VWTBL(VP,VZ,GLZ,GLTMP)
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""10""><tr>",!
 ;
 N J S J=0
 N GL D @("GL^"_GLZ) ; ---- GL="TMPZ"
 ;
 N NP S NP="" F  S NP=$O(@GL@(VP,VZ,NP)) Q:NP=""  D  ; ---- HEADER
 .S J=J+1
 .N CD X "S CD=$$NM^"_GLZ_"(VP,VZ,NP)"
 .I CD="" D TH W "&nbsp;" W "</th>",! Q
 .D TH W $$^%W1DICT(CD)_"</th>",!
 N MAXJ S MAXJ=J
 W "</tr>",!
 ;
 W "<tr>" S NS=1
 S NP="" F  S NP=$O(@GL@(VP,VZ,NP)) Q:NP=""  D
 .N NM,VL
 .X "S CD=$$NM^"_GLZ_"(VP,VZ,NP)"
 .X "S VL=$$GET^"_GLTMP_"(VP,CD)"
 .W "<td id="""_CD_NS_""" style=""font-size:"_$$^W3FSZ(12)_";text-align:center;font-weight:bold;"_$$FONTFM^W3CSS_""">"
 . W $$RKV(VL)
 .W "</td>"
 W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
  ;
TH W "<th class=""sheetgroups"" style=""font-size:"_$$^W3FSZ(12)_""""
   W ">"
 Q
 ;
STYLEBOLD(STAM) ;
 Q "style=""text-align:center;font-weight:bold;"_$$FONTFM^W3CSS_""""
 ;
RKV(VL,NOHB) ;
 S VL=$TR(VL,"<>","  ")
 S VL=$$RPL^%L1FRM(VL,"CR","")
 I VL="" Q "&nbsp;"
 I VL?1N.N1"="1N.N,$L(VL)>15 S VL=$TR($J("",$L(VL))," ","*") Q VL
 I VL?1"-"1N.N.".".N Q "<span style=""color:red"">"_VL_"</span>"
 I $G(NOHB) Q VL
 Q $$H2U^%L1FRM(VL)
 ;
 ;
GET(VP,RKV) Q $$GET^W4TMPANS(VP,RKV)
 ;
 ;
VC ;-------------- VALIOCARD ---------------
 ;
 I $$VZ="SHOWBONUS" D VCSHOWBONUS
 ;
 W "<div id=""divtbl"" align=""center"">",!
 D ^%L1WEBHD($G(%ARG("HD")))
 W "<br />",!
 W "<table width=""65%"" cellpadding=""3"" border=""0"" style=""padding:10px;border:ridge;2px;font-weight:bold"" dir="""_$$^%W1DIR_""">",!
 W " <tr>"
  W "<td>"_$$^%W1DICT("CARDNUMBER")_"</td>",!
  N VC,VC1,VC2 S VC=+$$GET("VCARD","CARDNUMBER")
  S VC1=$E(VC,1,$L(VC)-4)
  S VC2=$E(VC,$L(VC)-3,$L(VC))
  S VC1=$TR($J("",$L(VC1))," ","*")
  W "<td dir=""LTR"" align=""right"">"_$$SHOW(VC1_VC2)_"</td>",!
 W " </tr>"
 ;
 W " <tr>"
  W "<td>"_$$^%W1DICT("COUPON")_"</td>",!
  W "<td>"_$$SHOW($$GET("VCARD","COUPON"))_"</td>",!
 W " </tr>"
 ;
 W " <tr>"
  W "<td>"_$$^%W1DICT("CUSTOMNAME")_"</td>",!
  W "<td>"_$$SHOW($$GET("VCARD","EMP"),"H")_"</td>",!
 W " </tr>"
 ;
 I $$VZ'="SHOWBONUS" D
 .W " <tr>"
 . W "<td>"_$$^%W1DICT("ITRA")_"</td>",!
 . W "<td>"_$$SHOW($$GET("VCARD","BUDG"),"N")_"</td>",!
 .W " </tr>"
 .
 .W " <tr>"
 . W "<td>"_$$^%W1DICT("ASKTIME")_"</td>",!
 . W "<td>"_$$SHOW($ZD($H,"DD.MM.YY  24:60"))_"</td>",!
 .W " </tr>"
 ;
 W " <tr>"
  W "<td>"_$$^%W1DICT("DISC")_"</td>",!
  W "<td>"_$$SHOW($$GET("VCARD","DISC"),"N")_"</td>",!
 W " </tr>"
 ;
 W "</table>",!
 ;
 ;
 W "<br>"
 W "<table width=""65%"" dir="""_$$^%W1DIR_""">",!
  F I=1:1:12 Q:$$GET("VCARD","MES"_I)["VC.V1.END"  D
  .W "<tr>",!
  . W "<td>"_$$SHOW($$GET("VCARD","MES"_I),"H")_"</td>"
  .W "</tr>",!
 W "</table>",!
 ;
 I $G(%ARG("VZ"))="LOADC"&($G(%ARG("MSG"))="")&$$GET("VCARD","LOADSUM")&($$GET("VCARD","STR")'<0) D
 .W "<br>",!
 .W "<div id=""divbut"" align=""center"">",!
 . W "   <input type=""button"" class=""btn"" style=""color:white;width:180px"" value="""_$$^%W1DICT("LOADCARD")_""" "_$$^W4TOUCH_"=""LoadValioCard()"">"
 .W "</div>",!
 ;
 I $G(%ARG("VZ"))="DELLOAD" D VCDELLOAD
 I $G(%ARG("VZ"))="SHOWHIST" D VCSHOWHIST
 Q
 ;
 ;
VCSHOWBONUS ;
 N OK S OK=0
 N N S N=999 F  S N=$O(@$$^W4ORD@(HZM,"VC",N),-1) Q:N=""  D  Q:OK
 .I $$ISDISC^WV(HZM,N) S OK=1 Q
 Q:'OK
 N CARD,NAME,DISCOUNT
 S CARD=$$GETBON^WV(HZM,N,"CARD")
 S NAME=$$GETBON^WV(HZM,N,"NAME")
 S DISCOUNT=$$GETBON^WV(HZM,N,"DISC")
 N VP S VP=$$VP
 D PUT^W4TMPANS(VP,"CARDNUMBER",CARD)
 D PUT^W4TMPANS(VP,"EMP",NAME)
 D PUT^W4TMPANS(VP,"DISC",DISCOUNT)
 N TXT S TXT=$$GETBON^WV(HZM,N,"PRINTMSG")
 D ^WVPC(TXT,0,1)
 D MSG^WVGETINF
 Q
 ;
 ;
VCDELLOAD ;
 W "<table width=""65%"" border=""1"" cellpadding=""6px"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W " <tr>"
 W "   <th>",!
 W "    "_$$^%W1DICT("RECEIPT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TODATE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("ISSUETIME")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CARDNUMBER")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNAME")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUM")
 W "   </th>",!
 W " </tr>",!
 ;
 I $$GET("VCARD","CARDNUMBER") D
 .N KLIN S KLIN=$$^W4GL("KLIN")
 .N N,LK S N=""
 .F  S N=$O(@KLIN@("CB",N),-1) Q:N=""  S LK=$G(^(N)) I LK=$$^WVLKH D VCLINECB(N)
 W "</table>",!
 Q
 ;
 ;
VCSHOWHIST ;
 N VC S VC=$$GET("VCARD","CARDNUMBER") Q:'VC
 ;
 W "<table width=""65%"" border=""1"" cellpadding=""6px"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W " <tr>"
 W "   <th>",!
 W "    "_$$^%W1DICT("DATE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("ORDER")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUM")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("BONUS")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUMVC")
 W "   </th>",!
 ;
 N GL S GL=$$^W4GL("W4VCI")
 N N S N="" F  S N=$O(@GL@(VC,N)) Q:N=""  D
 .N DATCB,SUM,SUMVC,BON
 .S DATCB=$$DATCB^W4HZMST(N)
 .S SUM=$$TSHL^W4HZMST(N)
 .S BON=$G(@GL@(VC,N,"DISC"))
 .S SUMVC=$G(@GL@(VC,N,"PAY"))
 .W "<tr "_$$^W4TOUCH_"=""ShowOrd('"_N_"')"" style=""cursor:pointer"" >",!
 . W "<td>"_DATCB_"</td>"
 . W "<td>"_N_"</td>"
 . W "<td>"_$J(SUM,2,2)_"</td>"
 . W "<td>"_$J(BON,2,2)_"</td>"
 . W "<td>"_$J(SUMVC,2,2)_"</td>"
 .W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
VCLINECB(NOMCB) ;
 N W4CB Q:$G(NOMCB)=""
 D ^W4CBGET(NOMCB)
 I +$G(W4CB("VCARD"))'=+$$GET("VCARD","CARDNUMBER") Q
 I $G(W4CB("TOT"))<0 Q
 I $$^W4DELCB(NOMCB) Q
 W "<tr "_$$^W4TOUCH_"=""ShowReceipt('"_NOMCB_"','','',.5)"" "
  W " style=""cursor:pointer"" "
 W ">"
  N CARD S CARD=$G(W4CB("VCARD"))
  I CARD["=" S CARD=$P(CARD,"=",1)
  W "<td>"_$$SHOW(NOMCB)_"</td>",!
  W "<td>"_$$SHOW($G(W4CB("TODATE")),"","black")_"</td>",!
  W "<td>"_$$SHOW($G(W4CB("ISSUETIME")),"","black")_"</td>",!
  W "<td>"_$$SHOW(CARD,"","black")_"</td>",!
  W "<td>"_$$SHOW($G(W4CB("VCNAME")),"H","black")_"</td>",!
  W "<td>"_$$SHOW($G(W4CB("TOT")),"N","black")_"</td>",!
 W "</tr>",!
 Q
 ;
SHOW(VL,PR,COLOR) ;
 ;;I 'VC Q ""
 I $G(COLOR)="" S COLOR="brown"
 I $G(PR)="N" S VL=$J(VL,2,2)
 I $G(PR)="H" S VL=$$H2U^%L1FRM(VL)
 I VL="" S VL="&nbsp;"
 I VL<0 S COLOR="red"
 Q "<span style=""color:"_COLOR_";font-weight:bold"">"_VL_"</span>"
 ;
 ;
CRORD(PRM) ;--- SOZD FICT HAZM (-JB) DLYA PLATEJEY
 D SAVE^W4TMPORD
 K @$$^W4TMPORD
 N VP,VZ S VP=$P(PRM,";"),VZ=$P(PRM,";",2)
 N HZMO S HZMO=$$GET^%W1PRM("HZM")
 S HREF=$$GET^%W1PRM("HREF")
 I HREF'["<UNDEF" D PUT^%W1PRM("HREFO",HREF)
 I HZMO>0 D PUT^%W1PRM("HZMO",HZMO)
 ;
 N HZM,SUM S HZM=-JB,SUM=$$GET(VP,"LOADSUM")
 I 'SUM S SUM=$$GET(VP,"SUM")
 K @$$^W4ORD@(HZM)
 S $P(@$$^W4ORD@(HZM),"\",11)=SUM
 S @$$^W4ORD@(HZM,1)="0\\\"_SUM_"\1\\"_SUM
 D PUT^%W1PRM("HZM",HZM)
 D PUT^%W1PRM("VPLOAD",VP)
 D PUT^%W1PRM("VZLOAD",VZ)
 Q
 ;
VP(STAM) Q $G(%ARG("VP"))
 ;
VZ(STAM) Q $G(%ARG("VZ"))
 ;
 ;
PRINTVC ;
 N I,STPC,%MDP,PRINT
 N STR S STR=$$GET("VCARD","STR")
 ;
 N V1GETINF S V1GETINF=$$GET^%W1PRM("VZ")
 I V1GETINF=""!(V1GETINF["UNDEF") D
 .S V1GETINF=$$GET^%W1PRM("VZLOAD")
 .I V1GETINF["UNDEF" S V1GETINF=""
 ;
 D V1HD^WVGETINF
 D ^W4MDPPC,^%L1TS
 ;
 F I=1:1:12 Q:$$GET("VCARD","MES"_I)["VC.V1.END"  D
 .S STPC=$$GET("VCARD","MES"_I)
 .S STPC=$TR(STPC,TS0,TSS)
 .S @$$^W4PC@(PRINT,$ZP(@$$^W4PC@(PRINT,99999))+1)=$G(%MDP("N"))_$J($$SPA^%L1FRM(STPC),39)
 ;
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
CLEAR ;
 Q
 ;
SETVC(STAM) ; 
 N NOM S NOM=$O(@$$^W4TMPORD@("VC",9999),-1)
 N OK S OK=1
 N CARDNEW S CARDNEW=$$GET^W4TMPANS("VCARD","CARDNUMBER")
 I NOM D  I 'OK Q 0
 .N CARDOLD S CARDOLD=$G(@$$^W4TMPORD@("VC",NOM,"CARD"))
 .I CARDOLD,CARDNEW'=CARDOLD,'$$DELVCSUPER S OK=0
 ;
 I 'NOM S NOM=1
 S @$$^W4TMPORD@("VC",NOM,"CARD")=CARDNEW
 Q 1
 ;
 ;
DELVCSUPER(STAM)
 I '$$SUPER^W3PRM(+$$GETP^%W1PRM("MSD")) Q 1
 N NOM S NOM=$O(@$$^W4TMPORD@("VC",9999),-1)
 I 'NOM Q 1
 ;
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 N A,CARDOLD,TRID S A=1
 S CARDOLD=$G(@$$^W4TMPORD@("VC",NOM,"CARD"))
 N STR S STR=$G(@$$^W4TMPORD@("VC",NOM))
 S TRID=$$^WVPRS(STR,"TransId")
 ;
 I CARDOLD,TRID D
 .S A=$$DEL^WVVOID(HZM,CARDOLD,TRID)
 ;
 K @$$^W4TMPORD@("VC",NOM)
 K @$$^W4TMPORD@("VC","LASTSTR")
 ;
 D DELVCHNH^W4PAY("",$$^W4TMPORD)
 ;
 I HZM>0 D
 .D DELVCHNH^W4PAY(HZM)
 .K @$$^W4ORD@(HZM,"VC",NOM)
 .K @$$^W4ORD@(HZM,"VC","LASTSTR")
 ;
 Q A
 ;
 ; 
GETDET ; 
 N CRD S CRD=+$$GET("VCARD","CARDNUMBER") ; -- 22/12/21 
 I CRD N A S A=$$SND^WVGETINF(CRD,"&OPCODE=8") 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
