W5HZPRT(KV) ; [ 12.11.24 18:50 ] [ 21.07.24 14:23 ] [ 16.10.23 09:04 ] 
 N (JB,%ARG,%REM,KV,%HREF)
 I '$D(JB) W " JB number is not defined ! " Q
 I $G(%ARG("SHOW"))=0 Q
 ;
 D CRSUG^W3HZTFR ; ---> ^PARCAT
 I $G(KV) D PUT^%W1PRM("CDKV",KV)
 ;
 S KVZ=$$^W4PARCAT
 ;
 D TMPTF
 ;
 W "<div align=""center"" >",!
 ;
 D BUT(1)
 W "<p></p>",!
 ;
 D
 .D PARSID(KV)
 .S PRTNP="" F  S PRTNP=$O(@TMPTF@(2,PRTNP)) Q:PRTNP=""  D
 ..N PRT S PRT=$G(^(PRTNP)) Q:PRT=""
 ..I $G(@$$^W4GL("PAR")@(PRT))=0 Q
 ..I $$^W6,$D(@$$^W4GL("W6PAR"))>9,'$D(@$$^W4GL("W6PAR")@(PRT)) Q
 ..D STR(PRT)
 ;
 D BUT(2)
 W "</div>",!
 Q
 ;
 ;
STR(PRT) ;
 N PIC S PIC=$$PIC(PRT)
 N QN
 ;
 W " <div dir="""_$$^%W1DIR_""" width=""98%"">"
 W "<a name='L"_PRT_"' ></a>",!
 ;
 W " <table id=""TblPrt"_PRT_""" dir="""_$$^%W1DIR_""" width=""100%"" "
 W " cellspacing=""0"" "
 W " style="""
  W $$BG51^W4BGBODY
 W """ " 
 W "  >",!
 ;
 D LINE
 ;
 W "  <tr>"
  W "  <td>"
   W "   <table id=""TblShowPrt"" dir="""_$$^%W1DIR_""" width=""100%"" border=""0""  "
     W "style="""
      I $$CHOICED(PRT) W "background-color:lightgrey"
      I PRT=$$GETP^%W1PRM("PRT") W ";border:2px darkgreen solid"
     W """"
   W "   >" 
    W "   <tr>",!
       N WD S WD="70%"  
       I $$^W6 D TDPIC(PRT,1) S WD="40%"
       D TDNAME(PRT,WD)
       D TDMH(PRT)
       ;
       I $$^W6 D 
       . W "<td>"_$$NBSP^%L1FRM(3)_"</td>",!
       . D ORDIT(PRT)
       .W "</tr>" 
       ;
       I '$$^W6 D
       . W "   </tr>" 
       . W "   <tr>" 
       .  D TDPIC(PRT,2)
       . W "   </tr>",!
       ;
   W "   </table>",!
  W "  </td>",!
 W "  </tr>",!
 ;
 D LINE
 ;
 I '$$^W6 D
 .N PRCMN S PRCMN=0,CMNT=""
 .I $D(W5EDIT("CMNT")) S CMNT=$$H2U^%L1FRM(W5EDIT("CMNT"))
 .I '$D(W5EDIT("CMNT")),$L($$CURCMNT(PRT)) S CMNT=$$H2U^%L1FRM($$CURCMNT(PRT))
 .I $L(CMNT)!$G(QN)!$D(W5EDIT) S PRCMN=1
 .
 .D LINEDESC
 .D LINECMN
 .D LINE2
 ;
 D LINE
 ;
 W "</table>",!
 W "</div>",!
 I '$D(W3HZTSF) W "<hr style=""border-style:dotted"">",!
 Q
 ;
 ;
LINE2 ;
 W "  <tr>"
 W "   <td >"
  W "   <table dir="""_$$^%W1DIR_""" width=""100%"">",!
   W "   <tr>",!
       D TDPLUS(PRT)
       ;
       D TDQN(PRT)
       ;
       D TDMIN(PRT)
       ;
       D TDDEL(PRT)
       ;
       D TDSP
       ;
       D TDDESCR(PRT)
       ;  
   W "   </tr>",!
   ;
   I '$D(W5EDIT),'$D(W3HZTSF) D TRBUT1(PRT)
   ; 
  W "  </table>",!
 W " </td>",!
 W "</tr>",!
 ;
 Q
 ;
 ;
TDNAME(PRT,WD) ;
 N SHEM S SHEM=$S($$ENG:$$SHEML^W4P(PRT,1),1:$$SHEM^W4P(PRT))
 S SHEM=$$RPL^%L1FRM(SHEM,"()","")
 I $$ENG S SHEM=$$VWENG^%L1FRM(SHEM)
 ;
 W "   <td class=""itemsmall"" width="""_WD_""" "
   ;
   I '$$^W6 D
   .W " onClick=""ItemClick('"_PRT_"')"">"
   .W $$H2U^%L1FRM(SHEM)
   ;
   I $$^W6 D
   .W "><span style=""font-size:"_$$^W3FSZ(18)_""" onClick=""OrderIt('"_PRT_"')"" > "
   . W $$H2U^%L1FRM(SHEM)
   .W "</span>"
   .D BR,BR
   .W "<span style=""font-size:"_$$^W3FSZ(12)_";color:brown;font-weight:bold"" >"
   . W $$DESC1^W3HZPRTN(PRT,1,$$ENG)
   .W "</span>",!
   ;
 W "   </td>",!
 Q
 ;
 ;
TDMH(PRT) ;
 W "   <td class=""prcsmall"" id=""prc"_PRT_""" "
   I $$^W6 W "style=""font-size:"_$$^W3FSZ(18)_";color:darkgreen"" "
 W ">" 
   W $J($$MH^W4P(PRT),2,2)
   D BR,BR
 W "</td>",!
 Q
 ;
TDPIC(PRT,SPAN) ;
 N HG S HG=280 ;;300
 I $$1024^W4WDSCR S HG=180 ;; 250
 I '$G(SPAN) S SPAN=1
 N PIC S PIC=$$PIC(PRT)
 W "   <td colspan="""_SPAN_""" "
  I $$^W6 D
  .I $G(KV),$G(@$$^W4GL("W4PICGRH")@(KV)) W "width=""15%"" " Q 
  .W " width=""30%"" "
 W "   >" 
   W "  <img src="""_PIC_""" width=""90%"" height="""_$$KF^W3CSM(HG)_""" " ; -- WAS 100%
   W "  style=""border:2px solid grey;cursor:pointer"" "
   W " onClick=""OrderIt('"_PRT_"')"" "
   W "  />"
 W "  </td>",!
 Q
 ;
TDPLUS(PRT)
 W "<td align=""center"">"
    W "<input type=""button"" class=""btnsmall"" style=""color:green"" value=""&nbsp;+&nbsp;"" "
    S PR=0 I $G(PRTNP),PRTNP=$O(@TMPTF@(2,"")) S PR=1
    I $G(PRTNP),PRTNP=$O(@TMPTF@(2,9999),-1) S PR=2
    W " onClick=""PlusQn('"_PRT_"','"_PR_"')"" "
   W " />"
  W "   </td>",!
 Q
 ;
TDQN(PRT) ;
 W "   <td align=""center"">"
   W "<input type=""text"" id=""qn"_PRT_""" size=""3"" maxlength=""2"" readonly=""readonly"" "
       S QN=$$QN(PRT)
       W "class=""txtsmall"" value="""_QN_""" />"
   W "   </td>",!
 Q
 ;
TDMIN(PRT) ;
 W "<td align=""center"">"
     W "<input type=""button"" class=""btnsmall"" "
     W " style=""color:red"" value=""&nbsp;-&nbsp;"" "
     W " onClick=""MinusQn('"_PRT_"')"" "
     W " />"
 W "</td>",!
 Q
 ;
TDDEL(PRT) ;
 W "   <td>&nbsp;"
  W "<img id=""cnc"_PRT_""" src=""w4del20.png"" "
   I '$D(W3HZTSF) D
   .;;I 'QN W "style=""display:none"" "
   .I 'QN W "style=""visibility:hidden"" "
   .W ""_$$^W4TOUCH_"=""Cancel('"_PRT_"')"" "
   I $D(W3HZTSF) W " "_$$^W4TOUCH_"=""Back2Menu()"" "
  W "/>" 
 W "   </td>",!  
 Q
 ;
TDDESCR(PRT) ;
 W "<td>"
   I '$D(W5EDIT) D
   .W "<input type=""button"" class=""btnsmall"" "
   .   W " value="""_$$^%W1DICT("DESCRIPTION")_""" "
   .   W " onClick=""Description('"_PRT_"')"" "
   .W " />"
   I $D(W5EDIT) W "&nbsp;"
 W "   </td>",!
 Q
 ;
TRBUT1(PRT) ;
 W "<tr>"
  W "<td colspan=""10"">"
   D BUT1(PRT,$$QN(PRT))
  W "</td>"
 W "</tr>",!
 Q
 ;
PARSID(N) ;
 Q:$G(N)=""
 N NP,PRT,MMM,I1,N2
 S I1=0  D TMPTF K @TMPTF@(2)
 ;
 I $D(@$$^W4GL("P1PARSID")@(N))>9 D
 .S NP="" F  S NP=$O(@$$^W4GL("P1PARSID")@(N,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(@$$^W4PARCAT@(N,N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 S N2="" F  S N2=$O(@$$^W4PARCAT@(N,N2)) Q:N2=""  I '$D(MMM(N2)) D CTF2
 Q
 ;
CTF2 S I1=I1+1
 S @TMPTF@(2,I1)=N2
 Q
 ;
TMPTF S TMPTF="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
 ;
STADD(TXT,NOSET) ;
 N CD,QN,MH,NM,CMNT
 S CD=$P(TXT,";") I $G(CD)="" Q
 S MH=$J($P(TXT,";",2),2,2)
 S QN=$P(TXT,";",3)
 S CMNT=$P(TXT,";",4)
 S CMNT=$$CNWEB^%L1FRM(CMNT)
 S CMNT=$$INVH^%L1FRM(CMNT)
 S CMNT=$TR(CMNT,"_",$C(10))
 S NM=$$CLWEB^%L1FRM($$SHEM^W4P(CD))
 S TXT="0~"_CD_"~"_NM_"~"_MH_"~"_QN
 S $P(TXT,"~",7)=CMNT
 I $G(NOSET)'="NOSET" D STADD^W3HZORD(TXT)
 K @$$^W4MAIN("VRM")@("CUR")
 ;;K @$$^W4MAIN("VRM")@("CUROLD")
 Q TXT
 ;
PIC(CD) ;
 N PRE ;;S PRE="big"
 Q $P($$GETPIC^W3ENTER(CD),"~",2)
 ;
PRM(STAM) ;
 N PRM S PRM=$G(%ARG("CDKV"))
 N PRT S PRT=$$GET^%W1PRM("PRT")
 I PRT'="",PRT'["UNDEF" S PRM=PRM_"#L"_PRT
 Q PRM
 ;
GETCDKV(STAM) ;
 I $G(%ARG("CDKV"))'="" Q %ARG("CDKV")
 N CDKV S CDKV=$$GET^%W1PRM("CDKV")
 I '$$ISNUM^%L1FRM(CDKV) Q ""
 Q CDKV
 ;
SVPRT(CD) ;
 D PUT^%W1PRM("PRT",CD)
 Q
 ;
SVVRM(PRM) ;
 N CD,QN,CMNT
 S CD=$P(PRM,";",1) Q:CD=""
 S QN=$P(PRM,";",2)
 S CMNT=$P(PRM,";",3)
 S CMNT=$$CNWEB^%L1FRM(CMNT)
 S CMNT=$$INVH^%L1FRM(CMNT)
 S @$$^W4MAIN("VRM")@("CUR")=CD
 S @$$^W4MAIN("VRM")@("CUR","QN")=QN
 S @$$^W4MAIN("VRM")@("CUR","CMNT")=CMNT
 D SVPRT(CD)
 Q
 ;
QN(PRT) ;
 N QN
 S QN=0
 I $G(W5EDIT("QN")) S QN=W5EDIT("QN") Q QN
 I $$CURQN(PRT) S QN=$$CURQN(PRT)
 Q QN
 ;
CURQN(PRT) ;
 I '$$CURPRT(PRT) Q ""
 Q $G(@$$^W4MAIN("VRM")@("CUR","QN"))
 ;
CURCMNT(PRT) ;
 I '$$CURPRT(PRT) Q ""
 Q $G(@$$^W4MAIN("VRM")@("CUR","CMNT"))
 ;
CUROLD(STAM) ;
 Q $G(@$$^W4MAIN("VRM")@("CUROLD"))
 ;
CUR(STAM) ;
 Q $G(@$$^W4MAIN("VRM")@("CUR"))
 ;
CURPRT(PRT) ;
 N CUR S CUR=$G(@$$^W4MAIN("VRM")@("CUR"))
 I CUR="" Q ""
 I CUR'=PRT Q ""
 Q 1
 ;
BGCOLOR(PRT) ;
 N BG,BGCUR
 S BG="background-color:white"
 S BGCUR="background-color:"_$$CURCOLOR^W3CSM
 I '$$CURPRT(PRT) Q BG
 Q BGCUR
 ;
LINE ;
 I $D(W5EDIT) G LINEE
 I '$G(PRT) Q
 I '$$CURPRT(PRT) Q
LINEE D TRSP
 Q
 ;
TRSP ;
 W "<tr>" D TDSP W "</tr>",!
 Q
 ;
TDSP ;
 W "<td>&nbsp;</td>",!
 Q
 ;
LINECMN ;
 W "<tr id=""cmntr"_PRT_""" "
  I '$G(PRCMN) W " style=""display:none"" "
 W ">"
 W " <td align=""center"" valign=""top"" "
   W "style=""color:red;font-size:"_$$^W3FSZ(16)_""" id=""cmntd"_PRT_""" "
 W ">" 
 D
 .W " <span style=""color:red;font-size:"_$$^W3FSZ(14)_""" >"
 . W $$^%W1DICT("COMMENT")
 .W "</span><br>",!
 .W "<textarea id=""cmnt"_PRT_""" rows=""3"" cols=""36"" "
 . W "style=""font-size:"_$$^W3FSZ(14)_""">"
 .  W CMNT
 .W "</textarea>"
 W " </td>",!
 W "</tr>",!
 W "<tr><td>&nbsp;</td></tr>",!
 Q
 ;
LINEDESC ;
 W "<tr id=""descr"_PRT_""" style=""display:none"">"
  W "<td style=""background-color:lightyellow;border:1px solid brown;font-size:"_$$^W3FSZ(12)_""" >"
   W $$DESC1^W3HZPRTN(PRT)
  W "</td>",!
 W "</tr>",!
 Q
 ;
 ;
BUT(NOM) ;
 I $$W6FRM^W4PRM Q
 ;
 S ID="divbut"_NOM
 ;
 I $$^W6 D  Q
 .W "<table border=""0"" width=""100%"" dir="""_$$^%W1DIR_""" >",!
 . W "<tr>",!
 .  W "<td width=""21%"">&nbsp;</td>"
 .  W "<td width=""59%"" align=""center"" >"
 .   D ^W4BTN("DELETEORDER","CancelOrd()","red","",16,7)
 .  W "</td>" 
 .  W "<td align=""center"">"
 .    W "&nbsp;"
 .  W "</td>" 
 . W "</tr>",!
 .W "</table>",! 
 ;
 W "<table id="""_ID_""" class=""smalltblgr"" width=""98%"" align=""center"" "
 W ">" 
  W "<tr>"
   W "<td align=""center"" >"
    W "<input type = ""button"" class=""btnsmall"" value="""_$$^%W1DICT("BACK2GROUPS")_""" style=""color:red"" onClick=""Back()"" />",!
   W "</td>",!
   W "<td align=""center"" >"
   W " <input type = ""button"" class=""btnsmall"" value="""_$$^%W1DICT("SHOWORD")_""" style=""color:green"" onClick=""ShowSmallOrd()"" />",!
  W " </td>",!
  W "</tr>",!
 W " </table>",!
 Q
 ;
BUT1(PRT,QN) ;
 I $G(PRT)="" Q
 S ID="ordit"_PRT D BR,BR
 ;
 W "<table id="""_ID_""" class=""smalltblgr"" width=""98%"" align=""center"" "
  W "style=""display:"_$S(QN:"",1:"none")_""" "
 W ">" 
  W "<tr>"
  ;
   W "<td align=""center""> "
   W "    <input type=""button"" class=""btnsmall"" "
        W " style=""color:green"
        W """"
        W " value="""_$$^%W1DICT("ORDERIT")_""" width=""100%"" "
        I '$D(W5EDIT) W " onClick=""OrderIt('"_PRT_"')"" "
        I $D(W5EDIT) W " onClick=""Submit()"" "
       W " />"
   W "</td>",!
   ; 
   W "<td align=""center"" >"
    W "<input type = ""button"" class=""btnsmall"" value="""_$$^%W1DICT("BACK2GROUPS")_""" style=""color:red"" onClick=""Back()"" />",!
   W "</td>",!
  W "</tr>",!
 W " </table>",!
 Q
 ;
 ;
ORDIT(PRT) ; 
 N WD S WD="140px"
 W "<td align=""center"" name=""tdbtn"" >"
  N STYLE S STYLE="width "_WD
  ;
  S PDN=4
  I $$W6FRM^W4PRM S PDN=9
  D ^W4BUTTON("ordit","ORDERIT","OrderIt('"_PRT_"')",STYLE,"","btnbold",PDN)
  ;
  I '$$W6FRM^W4PRM D
  .D BR,BR,BR
  .D ^W4BUTTON("showord","SHOWANDPAYORD","ShowOrd()","width:"_WD_";background-color:lightgrey;color:green","","btnbold")
 W "</td>",!
 Q 
 ;
SHOWORD ; 
 W "<td>"
  D ^W4BUTTON("showord","SHOWORD","ShowOrd()","width:100px","","btn")
 W "</td>",!
 Q
 ;
BR W "<br>" 
 Q
 ;
CHOICED(PRT) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4TMPORD@(N)) Q:N=""  I N D  Q:OK
 .I $$CDST^W3HZMST(JB,N)=PRT S OK=1
 Q OK
 ;
ENG() ;
 I $G(%ARG("ENG")) Q 1
 I $$GETP^%W1PRM("LNG")="E" Q 1
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
