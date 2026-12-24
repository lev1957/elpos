%W1WEBMN(MENU) ; [ 09.09.26 10:55 ] [ 05.08.26 13:55 ] [ 19.04.26 12:19 ] 
 N (MENU,JB,%ARG,%REM)
 ;
 I $$NEWMENU^W4PRM,'$$PRSNLSET D  Q
 .D ^%W2WEBMN($G(MENU))
 ;
 I $G(MENU)="" Q
 ;;W "%REM="_%REM,!
 ;;W "POS="_$$POS^W4MTAW,!
 ;
 S MENU=$P(MENU,"^")
 S FSZ=$$FSZ
 ;
 N I,N,MN,IM,A
 S NOMENUCOUNT=0
 I $$GET^%W1PRM("NOMENUCOUNT") S NOMENUCOUNT=1
 ;
 S ZERO=0
 I $O(^[$$^W3MAIN]W4OPT(MENU,""))=0 S ZERO=1
 ;
 I $G(%ARG("HDOPT")) D PUT^%W1PRM("HDOPT",1)
 ;
 I MENU="LKH",$$GETP^%W1PRM("MSD")=7001,$G(%REM) D
 .S @$$^W4GL("ISHUR")@(%REM,+$H)=1
 ;
 D PREPMENU(MENU)
 ;
 D WMN(.MN,.MA,MENU,"",.MA0)
 Q
 ;
 ;
WMN(MN,MA,MENU,NODICT,MA0) ;
 I $G(%ARG("PRSNLPROC"))'="" D  Q
 .N PROC S PROC=%ARG("PRSNLPROC")
 .W "<div dir="""_$$^%W1DIR_""" style=""text-align:center;"_$$FONTFM^W4CSS1_";font-size:"_$$^W3FSZ($$FSZ)_""" >",!
 .W "<p></p>",!
 .W "<p>"_$$^%W1DICT("WAIT")_"</p>",!
 .W "<script>",!
 . ;;W "alert('"_PROC_"')",!
 . W PROC,!
 .W "</script>",!
 .W "</div>",!
 ;
 W "<style>",!
 W "td {",!
 W " font-size:"_$$^W3FSZ(11),!
 W "}",!
 ;
 W "img {",!
 W " width:"_$$^W4KF(16)_"px;",!
 W " height:"_$$^W4KF(16)_"px;",!
 W "}",!
 W "</style>",!
 
 N CUR S CUR=0 S ZERO=+$G(ZERO)
 I $L($G(MENU)) S CUR=$G(@$$^W4MAIN("TMPCURMENU")@(MENU))
 N MN1,MA1
 M MN1=MN
 N I,CLSMN,HREF,IM
 S IM=$O(MN(999),-1)
 ;
 D SCRIPT(MENU)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" ",!
 W ">",!
  D SRV
  W "<table width="""_$S($$^W4TABLET=2:86,1:100)_"%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
  N SIDEPRSN S SIDEPRSN=0
  I $$^W4TABLET'=2 D
  .W "<td width=""25%"">"
   .I '$$PRSNLSET D
   ..N MN,DARGA S MN=$$GETP^%W1PRM("MNL") S DARGA=""
   ..I MN D
   ...D PUT^%W1PRM("CURMENU",MN)
   ...S DARGA=+$G(@$$^W4GL("W4PSWDRG")@(MN))
   ..I $$VIP S DARGA=4
   ..N LVL S LVL=$G(@$$^W4GL("W4OPT")@("BO",8,"PSWLVL")) ; -- REPORTS & QUERIES
   ..;;S ^AA("W4BO","DARGA")=DARGA
   ..Q:'$$^W4ELPOS
   ..I DARGA,DARGA<LVL D SIDEMENU("SIDE1") Q
   ..I $$NOCHKPSW^W4CHKPSW(3)!$$US23^W4LVL!($$BO^W4LVL=3)!$$VIP D SIDEMENU("SIDE") Q
   ..D SIDEMENU("SIDE1") Q
  .W "</td>"
  ;
  I MENU="BO",$$^W4TABLET'=2,$$MENU^W4PRSMNU,'$$PRSNLSET S SIDEPRSN=1
  ;
  W "<td width="""_$S(SIDEPRSN:55,1:75)_"%"">"
   D BODYMENU(MENU)
  W "</td>"
  ;
  I SIDEPRSN D
  .W "<td>"
  . D SIDEPRSN 
  .W "</td>"
  W "</tr>",! 
  W "</table>",! 
 W "</div>",!
 W "<p></p>",!
 ;
 W "<script>",!
  W "UpdateTime()",!
  W "if ( GetId('ifr') == null ) GetId('tbvieword').style.visibility='hidden'",!
  I '$$^W4TABLET D
  .W "if ( GetId('findtxt') !== null ) GetId('findtxt').focus();GetId('findtxt').select()",!
 W "</script>",!
 Q
 ;
 ;
ALL(STAM) ;
 I $G(%ARG("OPENMENU"))="ALL" Q 1
 Q 0
 ;
BACK2MAIN(STAM) ;
 ;;I $G(%ARG("BO1")) Q 0
 ;;I $$GETP^%W1PRM("BO1") Q 0
 I $$GETP^%W1PRM("W4BO") Q 1
 I $G(%ARG("BACK2MAIN")) Q 1
 ;;I $$GETP^%W1PRM("BACK2MAIN") Q 1
 Q 0
 ;
CLOSE(STAM) ;
 I $G(%ARG("BO1")) Q 1
 I $$GETP^%W1PRM("BO1") Q 1
 Q 0
 ;
CSCARDS ;
 W "<td>"
  W "<input type=""button"" "
  W " value="""_$$^%W1DICT("FULLCUSTCARD")_""" "
  W " onClick=""ClickLkhCard()"" "
  W ">"
 W "</td>"
 ;
 W "<td>&nbsp;</td>"
 ;
 W "<td>"
  W "<input type=""button"" "
  W " value="""_$$^%W1DICT("FULLSUPPLCARD")_""" "
  W " onClick=""ClickSpkCard()"" "
  W ">"
 W "</td>"
 Q
 ;
 ;
BOCARDS ;
 ;
 I '$$PRTNET^W4PRM D
 .W "<td>"
 . W "<input type=""button"" "
 . W " value="""_$$^%W1DICT("ITEMCARD")_""" "
 . W " onClick=""ClickItemCard()"" "
 . W ">"
 .W "</td>"
 .W "<td>&nbsp;</td>"
 ;
 D
 .W "<td>"
  .W "<input type=""button"" "
  .W " value="""_$$^%W1DICT("FULLCUSTCARD")_""" "
  .W " onClick=""BOCustCard()"" "
  .W ">"
 .W "</td>",!
 .W "<td>&nbsp;</td>"
 ;
 W "<td>"
  W "<input type=""button"" "
  W " value="""_$$^%W1DICT("MISC")_""" "
  W " onClick=""BOMisc()"" "
  W ">"
 W "</td>"
 ;
 I $$MENU^W4PRSMNU D 
 .N IND S IND=$O(@$$GL^W4PRSMNU@(0)) Q:'IND
 .W "<td width=""30%"">"
 . W "<input type=""button"" "
 . W " value="""_$$^%W1DICT("PERSONALAREA")_""" "
 . W " onClick=""PersonalArea()"" "
 . W ">"
 .W "</td>"
 ;
 Q
 ;
 ;
SHOWORD ; 
 I $$PRSNL D  Q
 .W "<span style=""font-size:"_$$^W3FSZ($$FSZ)_";color:brown"">"_$$^%W1DICT("CREATEPRSNLAREA")_"</span>",!
 ;
 W "<table id=""tbvieword"" width=""100%"">",!
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("ORDERNUMBER")_" " 
   W "</td>" 
   W "<td>"
    W "<input type=""text"" id=""ord"" size=""6"" "
    W "  onClick=""this.select()"" "
    W "  onKeyPress=""OrdKeyPress(event)""  "
    W "/>",!
   W "</td>"
   W "<td>"
    W "<input type=""button"" id=""btnord"" value="""_$$^%W1DICT("SHOW")_""" "
    W " onClick=""w1procgViewOrd('ord')""/>"
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
FIND ;
 I $$^W4TABLET Q
 W $$^%W1DICT("SEARCH")_"&nbsp;"
 W "<input id=""findtxt"" type=""text"" size=""30"" "
 W "onKeyPress=""FindTxtEnter(event)"" "
 W "onClick=""this.select()"" onChange=""ResetPos()"" />&nbsp;"
 W "<input type=""button"" id=""fndtxtbtnfw"" value="">"" onClick=""FindTxt('findtxt',false)"" style=""text-align:center;width:"_$S($$1024^W4WDSCR:25,1:25)_"px;height:"_$S($$1024^W4WDSCR:25,1:25)_"px;background-color:lightgree;padding:3px"" />"
 W "&nbsp;"
 W "<input type=""button"" id=""fndtxtbtnbc"" value=""<"" onClick=""FindTxt('findtxt',true)"" style=""text-align:center;width:"_$S($$1024^W4WDSCR:25,1:25)_"px;height:"_$S($$1024^W4WDSCR:25,1:25)_"px;background-color:lightgree;padding:3px"" />"
 I $G(MENU)="BO",'$$PRSNL D
 .W "&nbsp;"
 .W "<input type=""button"" id=""fndtxtbtnsrc"" value="""_$$^%W1DICT("FINDALL")_""" onClick=""FindAll('findtxt',true)"" style=""text-align:center;width:80px;height:"_$S($$1024^W4WDSCR:25,1:25)_"px;background-color:white;padding:3px"" >"
 Q
 ;
PRSNLSET(STAM) ; 
 Q $$GETP^%W1PRM("PRSNLSET") 
 ;
 ;
SETPERS(PRM) ; 
 N (JB,%ARG,%REM,PRM)
 S FL=$P(PRM,";",1)
 S NM=$P(PRM,";",2)
 S PROC=$P(PRM,";",3)
 S PROC=$$RPL^%L1FRM(PROC,"'","\'")
 S ACT=$P(PRM,";",4)
 ;
 S GL=$$GL^W4PRSMNU
 ;
 S ACT=1
 I $$PRSNLFIND(NM) S ACT=0
 ;
 I ACT D
 .S LAST=$O(@GL@(9999),-1)+1
 .I LAST=1 D
 ..S @GL@(0)="EXIT;w4prsmnu.jsp;Back();"
 .
 .S @GL@(LAST)=NM_";"_FL_";"_PROC
 ;
 I 'ACT D
 .S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..S A=$G(^(N))
 ..I $P(A,";")=NM,$P(A,";",2)=FL,$P(A,";",3)=PROC K ^(N)
 Q 
 ;
ISPERS(NM,PROC) ; 
 N OK S OK=0
 N A,N S N="" F  S N=$O(@$$GL^W4PRSMNU@(N)) Q:N=""  D  Q:OK
 .S A=$G(^(N)) 
 .S NMMN=$P(A,";")
 .S PROCMN=$P(A,";",3)
 .I NM=NMMN,PROC=PROCMN S OK=1 
 Q OK
 ;
PRSNL(STAM) ; 
 N MN S MN=$$GETP^%W1PRM("CURMENU")
 I $E(MN,1,7)="FINDALL" Q 0
 I $$PRSNLSET!$$GETP^%W1PRM("PRSNLMENU") Q 1 
 Q 0 
 ;
 ;
SRV ; 
 W "<table width=""100%"" cellspacing=""0"" border=""0"" dir="""_$$^%W1DIR_""">"
  W "<tr>"
   N WD1 S WD1=15 I $$1024^W4WDSCR S WD1=22
   N WD2 S WD2=35 I $$1024^W4WDSCR S WD2=50
   N WD3 S WD3=20 I $$1024^W4WDSCR S WD3=10
   I $$^W4TABLET=2 S WD3=5
   ;
   W "<td width="""_WD1_"%"">" D SHOWORD W "</td>",!
   W "<td width="""_$S($$1024^W4WDSCR:6,1:12)_"%"">&nbsp;</td>",!
   W "<td width="""_WD2_"%"">" D FIND W "</td>",!
   W "<td width="""_WD3_"%"">" D  W "</td>",!
   .I '$$PRSNL W "&nbsp;" Q
   .D ^W4BUTTON("showprsmnu","SHOWPRSNLAREA","ShowPrsnlArea()") 
   ;
   W "<td align=""left"">",!
    ;;W "Session "_JB_" [ "_$$^W4MYDVN_" ]",!
    W "JB "_JB_" [ "_$$^W4MYDVN_" ]",!
    W $$NBSP^%L1FRM(3)
     W "<span id=""curtime"" style=""font-size:"_$$^W3FSZ(12)_";color:brown;font-weight:bold"">"_$ZD($H,"24:60")_"</span>"
   W "</td>",!
  W "</tr>",!   
 W "</table>",!
 Q
 ;
PREPMENU(MENU) ;
 N (JB,MENU,MA,MA0,MN)
 S N="",I=0 F  S N=$O(^[$$^W3MAIN]W4OPT(MENU,N)) Q:N=""  D
 .S A=$G(^(N))
 .D PREPMENU1(A)
 Q
 ;
PREPMENU1(A) ;
 N (JB,MENU,MA,MA0,MN,A,I,N)
 S US=$P(A,";") X "I "_US I  D
 .S RKV=$P(A,";",2)
 .S PROC=$P(A,";",3)
 .S I=I+1,MN(I)=RKV,MA0(I)=PROC,MA(I)=PROC
 .I N D  ; I $$PSWDRG^W4PRM D
 ..N LVL S LVL=$G(^[$$^W3MAIN]W4OPT(MENU,N,"PSWLVL"))
 ..I $E(LVL)="@" S LVL=@($E(LVL,2,255))
 ..Q:LVL<2
 ..I LVL<4,$$US23^W4LVL Q
 ..I LVL<4,$$^W4LVL("BO","EXIT")>2 Q
 ..S MA(I)="PswLvl('"_LVL_"','"_PROC_"')"
 Q
 ;
BODYMENU(MENU) ;
 ;;I $$PRSNL,$$SIDE Q
 S CLSMN=$S($$^%W1DIR="RTL":"menuh",1:"menu")
 N WDT S WDT=$S($$^W4TABLET=2:90,1:70) ;;I $$SIDE S WDT=70
 W "<table class="""_CLSMN_""" width="""_WDT_"%"" border=""0"""
 W " cellpadding="""_$$^W4KF(4+$$^W4TABLET)_"px"" "
 W " dir="""_$$^%W1DIR_""""
 W " >",!
 ;
 N I1,K S I1=0,K=0
 N OPMN S OPMN=$G(%ARG("OPENMENU"))
 ;
 N ONCLICK,ONCLICKDIR,CURSORDIR
 ;
 F I=1:1:IM D
 .S PRARR=0
 .S MN1(I)=$$SPA^%L1FRM(MN1(I))
 .
 .I $E(MN1(I),$L(MN1(I)))=">" D
 ..S PRARR=1
 ..S MN1(I)=$E(MN1(I),1,$L(MN1(I))-1)
 .
 .N JSP,PRM S JSP=$P(MA(I),"?")
 .S HREF="",ONCLICK=""
 .
 .I MENU="TELMENU" S JSP=$$RPL^%L1FRM(JSP,"\'","'")
 .
 .I $$FUNC^%LCASE(MA(I))[".jsp" D
 ..S ONCLICK=" onClick="""_$S($L($G(MENU)):"SetCurMenu('"_MENU_"','"_IND_"')",1:"")_";self.location.replace(unescape('"_MA(I)_"'))"""
 .;
 .I ONCLICK="" S ONCLICK=" onClick="""_$S($L($G(MENU)):"SetCurMenu('"_MENU_"','"_I1_"');",1:"")_JSP_""""
 .
 .I $$PRSNLSET,'$G(PRARR),$G(MA(I))'="Back()",$G(MA(I))'="Exit()" S ONCLICK=""
 .
 .I MN1(I)["~" S K=K+1
 .
 .S CURSORDIR=""
 .I $L(OPMN),OPMN'="ALL",OPMN'=K D
 ..S CURSORDIR=";cursor:pointer"
 .
 .S ONCLICKDIR=""
 .I $L(OPMN),OPMN'=K D
 ..S ONCLICKDIR=" onClick=""OnClickDirMenu('"_K_"')"" "
 .
 .I MN1(I)["~" D  Q
 ..W "<tr>",!
 ..W "<td></td>"
 ..W "<td colspan=""2"" style=""background-color:brown; text-align:center; color:white"_CURSORDIR_""" "_ONCLICKDIR_" >"
 ..W "<p style=""border:ridge 1px;font-size:"_$$^W3FSZ(12)_""">"_$$^%W1DICT($TR(MN1(I),"~>",""))_"</p></td></tr>",!
 .
 .I $L(OPMN),OPMN'="ALL",OPMN'=K,I1>0 Q
 .
 .I 'ZERO S I1=I1+1
 .
 .I I1=(1-ZERO),'$$SIDE D  S:ZERO I1=I1+1 Q  ; --- BACK
 ..Q:$G(%ARG("NOBACK"))
 ..W "<tr>",!
 ..W "<td></td>"
 ..W "<td width=""100%"" colspan=""2""><table width=""100%"">"
 ..N STYLE S STYLE=" style=""background-color:white;color:brown;text-align:center;cursor:pointer;border:ridge 1px brown;"
 .. W "<tr>" N WDP S WDP=0
 ..  I $L(OPMN) S WDP=6+WDP D
 ...  W " <td width="""_WDP_"%"" "_STYLE_";text-align:center;font-weight:"_$S($$ALL:"bold",1:"normal")_";font-size:"_$$^W3FSZ($$FSZ)_""""
 ...  I '$$ALL W " onClick=""OpenAll()"""
 ...  I $$ALL W " onClick=""CloseAll()"""
 ...  W ">"_$S($$ALL:"-",1:"+")_"</td>",!
 ..
 ..   I $$BACK2MAIN S WDP=WDP+6
 ..
 ..   I $$^W4LKH S WDP=WDP+30
 ..
 ..   W " <td width="""_(100-WDP)_"%"" "_STYLE_";font-size:"_$$^W3FSZ($$FSZ)_""""
 ..   W " "_ONCLICK_" >"
 ..    I $G(NODICT) S MN1=$$H2U^%L1FRM(MN1(I))
 ..    E  S MN1=$$^%W1DICT(MN1(I))
 ..    W MN1
 ..   W "</td>",!
 ..
 .. I $$^W4TABLET=2 W "<td>&nbsp;</td>"
 ..
 .. I $$^W4LKH D CSCARDS
 ..
 .. I $$GETP^%W1PRM("W4BO"),'$$GETP^%W1PRM("SUPPL"),'$$PRSNL,'$$SIDE D BOCARDS
 ..
 .. I $$BACK2MAIN,'$$PRSNL,'$$SIDE D
 ...  W " <td width=""10%"" "_STYLE_";text-align:center;font-weight:bold;font-size:"_$$^W3FSZ($$FSZ)_""""
 ...  I '$$CLOSE D
 ....  N BACK S BACK="HREFBO" I MENU="BO" S BACK="HREFMAIN"
 ....  W " onClick=""BackHref('"_BACK_"')"" "
 ...  I $$CLOSE W " onClick=""self.close()"" "
 ...  W ">&nbsp;^&nbsp; </td>",!
 ..
 .. W "</tr></table>",!
 ..W "</td></tr>",!
 .
 .
 .W "<tr>",!
 .
 . W "<td>"
 . I PRARR W "<img src=""w3dir.jpg"" "_ONCLICK_" />"
 . I 'PRARR,$$PRSNLSET D
 .. W "<input type=""checkbox"" id=""mn"_I1_""" "
 .. ;;I $$ISPERS(MN1(I),MA0(I)) W " checked=""checked"" "
 .. I $$PRSNLFIND(MN1(I)) W " checked=""checked"" "
 .. W "onChange=""PersonalMenuSet('mn"_I1_"','"_$G(MN1(I))_"','"_$$RPL^%L1FRM($G(MA0(I)),"'","\'")_"')"" />"
 . W "</td>"
 .
 . W "<td style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ($$FSZ)
 .  W ";color:brown;cursor:pointer"" "
 . I '$G(NOMENUCOUNT) W ONCLICK
 . W ">"
 . I '$G(NOMENUCOUNT) W I1_"."
 .W "</td>"
 .
 .W "<td width=""90%"" "
 . I I1 W "id=""WebMenu"_MENU_I1_""" "
 . W " style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ($$FSZ)
 . I '$$SIDE D
 .   .W ";color:"_$S(I1=(1-ZERO):"red",1:$$FGFLD^W3CSS($$COLOR^W4GETCLR))
 .   .W ";"_$$DRC^%W1DIR
 .   .W $S(I1=CUR:";text-decoration:underline",1:"")_";cursor:pointer"
 . I $$SIDE D
 .   .W ";color:brown;background-color:white;cursor:pointer;border:solid 2px brown"
 . W """ "
 . I I>1 D
 .. W " onMouseOver=""OnMouseOverMenu(this)"" "
 .. W " onMouseOut=""OnMouseOutMenu(this)"" "
 . I $G(NODICT) S MN1=$$H2U^%L1FRM(MN1(I))
 . E  S MN1=$$^%W1DICT(MN1(I))
 . W ONCLICK_" >"_MN1_"</td>"
 .W "</tr>",!
 .I ZERO S I1=I1+1
 W "</table>",!
 Q
 ;
 ;
SIDEMENU(SIDE) ;
 N (JB,SIDE)
 S ZERO=1,CUR=0,NOMENUCOUNT=1
 S %ARG("SIDE")=1
 D PREPMENU(SIDE)
 S IM=$O(MN(999),-1)
 M MN1=MN
 D BODYMENU(SIDE)
 Q
 ;
SIDEPRSN ;
  D PUT^%W1PRM("PRSNLBO",1) 
  D ^W4PRSMNU(1)
 Q
 ;
 ;
SIDE(STAM) ; 
 Q $G(%ARG("SIDE")) 
 ;
SCRIPT(MENU) ;
 W "<script>",!
  D RESETPOS
  ;
  D FINDTXT
  ;
  W "function FindTxtEnter(ev)",!
  W "{",!
   W "if (ev.keyCode == 13 || ev.which == 13 )",!
   W "{",!
    W "var opt=GetVl('findtxt')",!
    W "if ( opt == 'LV' || opt == 'lv' ) {",!
     W " var hrf=self.location.href",!
     W " hrf=HrefWithoutPrmS(hrf,""&HDOPT"")",!
     W " hrf=hrf+""&HDOPT=1"" ",!
     W " self.location.replace(hrf)  ",!
     W " return",!
    W "}",! 
    
    I $G(MENU)'="" D 
    .W "if ( !isNaN(opt) )",!
    .W "{",!
    . W "var idopt='WebMenu"_MENU_"'+opt;",!
    . W "var optel=GetId(idopt);",!
    . W "if (optel !== null && optel !== undefined) {optel.click();return}",! 
    .W "}",!
    ;
    W " GetId('fndtxtbtnfw').focus()",!
   W "}",!
  W "}",!
  ;
  W "function OrdKeyPress(ev)",!
  W "{",!
   W "if (ev.keyCode == 13 || ev.which == 13 )",!
   W "{",!
    W " GetId('fndtxtbtnfw').focus()",!
   W "}",!
  W "}",!
  ;
  W "function ShowPrsnlArea()",!
  W "{",!
   W "var to=""w4showprsmnu.jsp?JB="_JB_"&FIRST=1"" ",!
   W "CallIfr(to,""ifr"",self,10,""60%"",""80%"",""20%"",""10%"")",!
  W "}",!
  ;
 W "</script>",!
 Q
 ;
 ;
PRSNLFIND(NM) ; 
 N GL S GL=$$GL^W4PRSMNU
 N OK,A S OK=0
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D  Q:OK
 .S A=$G(^(N)) 
 .I $P(A,";")=NM S OK=1 
 Q OK
 ;
 ;
PREPFINDALL(SRC) ; 
 N (JB,%ARG,SRC)
 S SRC=$$CNWEB^%L1FRM(SRC)
 I $G(SRC)?.P Q 0
 S PATH=^W3MAIN("WEBL")
 ;
 N TMPFA D TMPFA
 I '$D(@TMPFA) D
 .S HIP=""
 .S FL=$ZSEARCH(HIP)
 .S HIP=PATH_"w*.jsp"
CYCFA .F  S FL=$ZSEARCH(HIP) Q:FL=""  D CRTMPFA(FL)
 ;
 S SRC=$$INVH^%L1FRM(SRC)
 ;;S ^AA("FINDALL","SRC")=SRC
 N MENU S MENU="FINDALL"_JB 
 ;;S ^AA("FINDALL","MENU")=MENU
 D PUT^%W1PRM("CURMENU",MENU)
 K @$$^W4GL("W4PRSMNU")@(MENU)
 ;
 N A,US
 S N0="",I=0 F  S N0=$O(^[$$^W3MAIN]W4OPT(N0)) Q:N0=""  D
 .I '$$ELPOS(N0) Q
 .S N=0 F  S N=$O(^[$$^W3MAIN]W4OPT(N0,N)) Q:N=""  D
 ..S A=$G(^(N))
 ..S US=$P(A,";") X "I "_US I  D
 ...S RKV=$P(A,";",2)
 ...I RKV[">" S RKV=$P(RKV,">")
 ...N RKV1 S RKV1=$$TV^%W1DICT($$^%W1LNG,RKV)
 ...I '$$SRCH(RKV1,SRC) Q
 ...S PROC=$P(A,";",3)
 ...;;S ^AA("FINDALL",N0,N,"A")=A
 ...;;S ^AA("FINDALL",N0,N,"PROC")=PROC
 ...N JSP S JSP=$$JSP(N0,PROC) Q:JSP=""
 ...;;S ^AA("FINDALL",N0,N,"JSP")=JSP
 ...S I=I+1 D
 ....M @$$^W4GL("W4PRSMNU")@(MENU,I)=^[$$^W3MAIN]W4OPT(N0,N)
 ....N A1 S A1=$G(^[$$^W3MAIN]W4OPT(N0,N))
 ....;;S ^AA("FINDALL",N0,N,"A1")=A_"\"_I_"\"_MENU
 ....N PROC S PROC=$P(A1,";",3)
 ....N NM,PRARR S NM=$P(A,";",2),PRARR=0 I NM[">" S NM=$P(NM,">"),PRARR=1
 ....S @$$^W4GL("W4PRSMNU")@(MENU,I)=NM_";"_JSP_";"_PROC_";"_PRARR
 ;
 S @$$^W4GL("^W4PRSMNU")@(MENU,0)="EXIT;w4prsmnu.jsp;Back();"
 S @$$^W4GL("^W4PRSMNU")@(MENU)=SRC
 Q 1
 ; 
 ;
JSP(MN,PROC) ; 
 N TMPFA D TMPFA
 ;
 I PROC["(" S PROC=$P(PROC,"(")
 N A S A=""
 I $G(@TMPFA@(MN_"~"_PROC))'="" S A=@TMPFA@(MN_"~"_PROC)
 I A["=",$P(A,"=",2)[".jsp" S A=$P(A,"=",2)
 Q A
 ;
 ;
CRTMPFA(FL) ; 
 N TMPFA D TMPFA
 N M,MN,A
 ;
 N FLN S FLN=$P(FL,"/",$L(FL,"/")) Q:FLN=""  Q:FLN'[".jsp"
 N FLN0 S FLN0=$P(FLN,".")
 I $E(FLN0,$L(FLN0))="0" Q
 O FL:(REWIND:READONLY)
 ;
 F  U FL R A Q:$ZEOF  D
 .S A=$$SPA^%L1FRM(A)
 .I A?1"function ".E D
 ..S FUNC=$P(A,"function ",2)
 ..I FUNC'["()" Q
 ..I FUNC["OnLoad(" Q
 ..I FUNC["OnUnload(" Q
 ..S FUNC=$P(FUNC,"(")
 ..I FUNC'="" S M(FUNC)=""
 .I A["D ^%W1WEBMN(" D
 ..S MN=$P(A,"D ^%W1WEBMN(",2)
 ..I MN["^" S MN=$P(MN,"^")
 ..S MN=$P(MN,")")
 ..;
 ..I $E(MN)="""" S MN=$P(MN,"""",2)
 ..I $$GETP^%W1PRM("ELPOS"),'$$ELPOS(MN) Q
 ..Q:MN=""
 ..I MN="WORKCC" Q 
 ..N FN S FN="" F  S FN=$O(M(FN)) Q:FN=""  D
 ...S @TMPFA@(MN_"~"_FN)=FLN
 C FL
 Q
 ;
 ;
TMPFA ; 
 S TMPFA=$$^W4MAIN("TMPFA")
 Q
 ;
ELPOS(MN) ; 
 I MN="ASHRAM"!(MN="ASHRSRV")!(MN="BO1")!(MN="LKH")!(MN="REPNET")!(MN="SIDE")!(MN="LKHSYS") Q 0
 Q 1 
 ;
SRCH(RKV1,SRC) ; 
 S RKV1=$$SPA^%L1FRM(RKV1)
 S SRC=$$SPA^%L1FRM(SRC) 
 I RKV1[" " S RKV1=$$SP1^%L1FRM(RKV1)
 I SRC[" " S SRC=$$SP1^%L1FRM(SRC)
 I SRC'[" ",RKV1[SRC Q 1
 N OK S OK=1
 N J F J=1:1:$L(SRC," ") D  Q:'OK
 .I RKV1'[$P(SRC," ",J) S OK=0 
 Q OK 
 ;
 ;
RESETPOS ; 
  W "function ResetPos()",!
  W "{",!
   W " self.getSelection().empty()",!
  ;W "var a=true",!
  ;W "while ( a )",!
  ;W "{ a= self.find("" "",false,true) }",!
  W "FindTxt('findtxt',false)",!
  W "}",!!
 Q
 ;
FINDTXT ;
  W "function FindTxt(txtid,back,win)",!
  W "{",!
   W "if ( typeof win == 'undefined' ) win=self;",!
   W "if ( typeof back == 'undefined' ) back=false;",!
   W "var txt=GetVl(txtid);",!
   W "if ( txt == """" ) return;",!
   ;;W "var proc='FindTxt(""'+txtid+'"",'+back+')';",! 
   ;;W "alert('txt='+txt+' txtid='+txtid+' proc='+proc)",!
   ;;W "if ( endres == '0' ) { setTimeout(proc,200); return }",! 
   W "win.find(txt,false,back);",!
  W "}",!!
 Q
 ;
FSZ() ; 
 I $$^W4TABLET=2 Q 18
 I $$1024^W4WDSCR Q 13 
 Q 14 
 ;
VIP() ; 
 I $$MGR^W4OPT!($$GETP^%W1PRM("HDOPT")!$$GETP^%W1PRM("SISALL")) Q 1
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
