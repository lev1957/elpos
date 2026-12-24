%W2WEBMN(MENU) ; [ 11.05.26 09:34 ] [ 26.04.26 02:05 ] [ 20.04.26 15:51 ] 
 N (MENU,JB,%ARG,%REM)
 I $G(MENU)="" S MENU="BO"
 S FSZ=$$FSZ
 ;
 N I,N,MN,IM,A
 S NOMENUCOUNT=0
 I $$GET^%W1PRM("NOMENUCOUNT") S NOMENUCOUNT=1
 ;
 I MENU'="BO" D  G END
 .D MAINMENU(MENU)
 ;
 D PREPMENU(MENU)
 ;
 D WMN(.MN,.MA,MENU,"",.MA0)
END Q
 ;
 ;
WMN(MN,MA,MENU,NODICT,MA0) ;
 I $G(%ARG("PRSNLPROC"))'="" D PRSNLPROC Q
 ;
 D STYLE
 ; 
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
  D SRV ;; -- TOP SERVICE LINE
 W "</div>",! 
 ;
 W "<div style=""ovrflow-Y:auto;text-align:center;"
     W "height:"_$S($$1024^W4WDSCR:"80%",1:"85%")_";"" "
     W "dir="""_$$^%W1DIR_""" ",!
 W ">",!
  W "<table style=""width:100%;height:100%"" border=""0"">",!
  W "<tr>",!
   W "<td width=""25%"">",!
    S TO="w5bomenu.jsp?JB="_JB
    D IFR("ifrbo",TO)
    W "</iframe>",! 
   W "</td>"
   ;
   S TO2=$$GETP^%W1PRM("BOTO2")
   W "<td width=""25%"">",!
    D IFR("ifr2",TO2)
    W "</iframe>",! 
   W "</td>"
   ;
   S TO3=$$GETP^%W1PRM("BOTO3")
   W "<td width=""25%"">",!
    D IFR("ifr3",TO3)
    W "</iframe>",!
   W "</td>"
   ;
   S TO4=$$GETP^%W1PRM("BOTO4")
   W "<td width=""25%"">",!
    D IFR("ifr4",TO4)
    W "</iframe>",!
   W "</td>"
  W "</tr>",! 
  W "</table>",! 
 W "</div>",! 
  ;
 W "<p></p>",!
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",! 
    D SHOWSIDEMENU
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
 I $$GETP^%W1PRM("W4BO") Q 1
 I $G(%ARG("BACK2MAIN")) Q 1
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
 I '$$GETP^%W1PRM("KUP") D
 .W "<td>"
 . W "<input type=""button"" "
 . W " value="""_$$^%W1DICT("MISC")_""" "
 . W " onClick=""BOMisc()"" "
 . W ">"
 .W "</td>"
 .;
 .I $$MENU^W4PRSMNU D 
 ..N IND S IND=$O(@$$GL^W4PRSMNU@(0)) Q:'IND
 ..W "<td width=""7%"">"
 .. W "<input type=""button"" "
 .. W " value="""_$$^%W1DICT("PERSONALAREA")_""" "
 .. W " onClick=""PersonalArea()"" "
 .. W ">"
 ..W "</td>"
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
 W "<input id=""findtxt"" type=""text"" size="""_$S($$1024^W4WDSCR:10,1:20)_""" "
 W "onKeyPress=""FindTxtEnter(event)"" "
 W "onClick=""this.select()"" onChange=""ResetPos()"" />&nbsp;"
 ;;W "<input type=""button"" id=""fndtxtbtnfw"" value="">"" onClick=""FindTxt('findtxt',false)"" style=""text-align:center;width:"_$S($$1024^W4WDSCR:25,1:25)_"px;height:"_$S($$1024^W4WDSCR:25,1:25)_"px;background-color:lightgree;padding:3px"" />"
 ;;W "&nbsp;"
 ;;W "<input type=""button"" id=""fndtxtbtnbc"" value=""<"" onClick=""FindTxt('findtxt',true)"" style=""text-align:center;width:"_$S($$1024^W4WDSCR:25,1:25)_"px;height:"_$S($$1024^W4WDSCR:25,1:25)_"px;background-color:lightgree;padding:3px"" />"
 I $G(MENU)="BO",'$$PRSNL D
 .W "&nbsp;"
 .W "<input type=""button"" id=""fndtxtbtnsrc"" value="""_$$^%W1DICT("FINDALL")_""" onClick=""FindAll('findtxt',true)"" style=""text-align:center;background-color:white;padding:3px"" >"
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
   N WD1 S WD1=15 I $$1024^W4WDSCR!($$^W4TABLET=1) S WD1=20
   N WD2 S WD2=35 I $$1024^W4WDSCR S WD2=35
   I $$^W4TABLET=1 S WD2=25
   N WD3 S WD3=10 I $$1024^W4WDSCR!($$^W4TABLET=1) S WD3=3
   ;
   W "<td width="""_WD1_"%"">" D SHOWORD W "</td>"
   ;
   W "<td width="""_$S($$1024^W4WDSCR:6,1:12)_"%"" align=""center"" >"
      W "<img id=""calcid"" src=""w3calc.jpg"" alt=""Calculator"" onClick=""BOCalc('','100','1')"" style=""width:25px;height:25px;cursor:pointer"" />"
   W "</td>"
   ;
   W "<td width="""_WD2_"%"">" D FIND W "</td>"
   ;
   D BOCARDS
   ; 
   W "<td width="""_WD3_"%"">" D  W "</td>"
   .I '$$PRSNL D  Q
   ..D ^W4BUTTON("createprsmnu","CREATEPRSNLAREA","CreatePrsnlArea()","font-size:"_$$^W3FSZ($$FSZ)) 
   .D ^W4BUTTON("showprsmnu","SHOWPRSNLAREA","ShowPrsnlArea()") 
   ;
   W "<td width=""3%"" align=""center"" >"
    D
     . N WD,HG S WD=35,HG=35 I $$1024^W4WDSCR S WD=30,HG=30
     . W "<img id=""exit"" src=""w1exit.png"" alt=""Exit"" onClick=""Exit()"" style=""width:"_WD_"px;height:"_HG_"px;cursor:pointer"" />"
   W "</td>"
   ;
   W "<td width=""8%"" align=""left"" style=""font-size:"_$$^W3FSZ(8)_""">"
    W "JB "_JB_" ["_$$^W4MYDVN_"]",!
    W $$NBSP^%L1FRM(3)
     W "<span id=""curtime"" style=""font-size:"_$$^W3FSZ(12)_";color:brown;font-weight:bold"">"_$ZD($H,"24:60")_"</span>"
   W "</td>"
  W "</tr>",!   
 W "</table>",!
 Q
 ;
 ;
PREPMENU(MENU) ;
 N (JB,MENU,MA,MA0,MN)
 S N="",I=0 F  S N=$O(^[$$^W3MAIN]W4OPT(MENU,N)) Q:N=""  I N D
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
 .I N D
 ..N LVL S LVL=$G(^[$$^W3MAIN]W4OPT(MENU,N,"PSWLVL")) Q:LVL<2
 ..I LVL<4,$$US23^W4LVL Q
 ..I LVL<4,$$^W4LVL("BO","EXIT")>2 Q
 ..S MA(I)="PswLvl('"_LVL_"','"_PROC_"')"
 Q
 ;
 ;
BODYMENU(MENU,PARENT) ;
 S MENU=$G(MENU) 
 N MENUHD S MENUHD=""
 N IDCUREL S IDCUREL=""
 ;
 I MENU["^" D
 .S MENUHD=$$SPA^%L1FRM($P(MENU,"^",2))
 .S MENU=$$SPA^%L1FRM($P(MENU,"^"))
 ;
 I MENU="BO",MENUHD="" S MENUHD="MAINMENU"
 ;
 I $L(MENU) S CUR=$G(@$$^W4MAIN("TMPCURMENU")@(MENU))
 N WDT S WDT=98
 ;
 W "<table id=""TblMenu"" width="""_WDT_"%"" border=""0"""
 N CLPAD S CLPAD=4+$$^W4TABLET I $$1024^W4WDSCR S CLPAD=CLPAD-2
 W " cellpadding="""_$$^W4KF(CLPAD)_"px"" "
 W " dir="""_$$^%W1DIR_""""
 W " >",!
 ;
 I $L(MENUHD) D 
 .W "<tr ",!
 .  W " style=""width:95%;text-align:center;background-color:939598;color:white;"_$$FONTFM^W4CSS1_";font-size:"_$$^W3FSZ($$FSZ)_""" "
 .W ">",!
 . W "<td colspan=""3"" style=""text-align:center"" "
 . W "> ",!
 .  W $$^%W1DICT(MENUHD)
 .
 .  I $G(MENU)'="BO" D
 ..  N SZ S SZ=22 I $$1024^W4WDSCR S SZ=18
 ..  W "<img src=""w4closeifr.png"" "
 ..   W " style=""width:"_SZ_"px; height:"_SZ_"px; position: absolute; left: 15px;"" "
 ..   ;;W " onClick=""parent.ifrHide('MUST',window.frameElement.id)"" "
 ..   W " onClick=""HideSubMenu()"" "
 ..  W "/>",!
 . W "</td>"
 .W "</tr>",!
 ;
 N I1,K S I1=0,K=0
 N OPMN S OPMN=$G(%ARG("OPENMENU"))
 ;
 N ONCLICK,ONCLICKDIR,CURSORDIR
 ;
 N IM S IM=$O(MN1(9999),-1)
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
 .N WIN S WIN="self" I $G(PARENT) S WIN="parent"
 .N IND S IND=I1 I 'ZERO S IND=I1+1
 .
 .I $$FUNC^%LCASE(MA(I))[".jsp" D
 ..S ONCLICK=" onClick="""_$S($L($G(MENU)):"SetCurNewMenu(this,'"_MENU_"','"_IND_"')",1:"")_";"_WIN_".location.replace(unescape('"_MA(I)_"'))"""
 .;
 .I ONCLICK="" S ONCLICK=" onClick="""_$S($L($G(MENU)):"SetCurNewMenu(this,'"_MENU_"','"_IND_"');",1:"")_JSP_""""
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
 ..S ONCLICKDIR=" onClick=""OnClickDirNeMenu(this,'"_K_"')"" "
 .
 .I MN1(I)["~" D  Q
 ..W "<tr>"
 .. W "<td colspan=""3"" style=""background-color:darkgrey; color:white ; text-align:center; color:white ;"_CURSORDIR_""" "_ONCLICKDIR_" >",!
 ..  W "<p style=""border:ridge 1px white;font-size:"_$$^W3FSZ(12)_""">"_$$^%W1DICT($TR(MN1(I),"~>",""))_"</p>"
 .. W "</td>"
 ..W "</tr>",!
 .
 .I $L(OPMN),OPMN'="ALL",OPMN'=K,I1>0 Q
 .
 .I 'ZERO S I1=I1+1
 .
 .W "<tr "
 . ;;I $G(CUR),I1=CUR W "style=""background-color:lightyellow"" "
 .W ">" 
 . W "<td >"
 . N HG,WD S (WD,HG)="20px" I $$1024^W4WDSCR S (WD,HG)="14px"
 . I PRARR W "<img src=""w3dir.jpg"" width="""_WD_""" height="""_HG_""" "_ONCLICK_" />"
 .W "</td>"
 . 
 . N FSZ S FSZ=$$FSZ-2
 . W "<td style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(FSZ)
 .  W ";color:brown;cursor:pointer"" "
 .  W ONCLICK
 . W ">"
 . I '$G(NOMENUCOUNT) W I1 ;;_"."
 .W "</td>"
 .
 .W "<td width=""92%"" "
 . I I1 D
 .. N IDEL S IDEL="WebMenu"_MENU_I1
 .. W " id="""_IDEL_""" "
 .. I $G(CUR),I1=CUR S IDCUREL=IDEL
 .
 . W " style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ($$FSZ)
 .  W ";color:"_$$FGFLD^W3CSS($$COLOR^W3IMG)
 .  W ";"_$$DRC^%W1DIR
 .  W $S(I1=CUR:";text-decoration:underline",1:"")_";cursor:pointer"
 . W """ " 
 .
 . I I>1 D
 .. W " onMouseOver=""OnMouseOverMenu(this)"" "
 .. W " onMouseOut=""OnMouseOutMenu(this)"" "
 .
 . I $G(NODICT) S MN1=$$H2U^%L1FRM(MN1(I))
 . E  S MN1=$$^%W1DICT(MN1(I))
 . W ONCLICK_" >"_MN1_"</td>"
 .W "</tr>",!
 .
 .I ZERO S I1=I1+1
 ;
 W "<tr><td colspan=""3"">&nbsp;</td></tr>",!
 W "</table>",!
 ;
 Q
 ;
 ;
MAINMENU(MENU) ;
 N (JB,MENU)
 I $G(MENU)="" S MENU="BO"
 S ZERO=0,CUR=0 ;;,NOMENUCOUNT=1
 D PREPMENU($P(MENU,"^"))
 S IM=$O(MN(999),-1)
 M MN1=MN
 D BODYMENU(MENU)
 Q
 ;
SIDEMENU(SIDE) ;
 N (JB,SIDE)
 S ZERO=1,CUR=0,NOMENUCOUNT=1
 S %ARG("SIDE")=1
 D PREPMENU(SIDE)
 S IM=$O(MN(999),-1)
 M MN1=MN
 D BOTTOMMENU(SIDE)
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
 ;
SCRIPT(MENU) ;
 W "<script>",!
  D RESETPOS
  ;
  D FINDTXT
  ;
  W "function FindTxtEnter(ev)",!
  W "{",!
   I $G(MENU)'="" D 
   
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
 Q $$PREPFINDALL^%W1WEBMN(SRC)
 ; 
 ;
ELPOS(MN) ; 
 I MN="ASHRAM"!(MN="ASHRSRV")!(MN="BO1")!(MN="LKH")!(MN="REPNET")!(MN?1"SIDE".E)!(MN="LKHSYS")!(MN["POP") Q 0
 Q 1 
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
   W "FindText(txtid,back)",!
  W "}",!
  Q 
   W "if ( typeof win == 'undefined' ) win=self;",!
   W "if ( typeof back == 'undefined' ) back=false;",!
   W "var txt=GetVl(txtid);",!
   W "if ( txt == """" ) return;",!
  W "}",!!
 Q
 ;
FSZ() ; 
 I $$1024^W4WDSCR Q 11
 Q 13 
 ;
VIP() ; 
 I $$MGR^W4OPT!($$GETP^%W1PRM("HDOPT")!$$GETP^%W1PRM("SISALL")) Q 1
 Q 0 
 ;
PRSNLPROC ; 
 N PROC S PROC=%ARG("PRSNLPROC")
 W "<div dir="""_$$^%W1DIR_""" style=""text-align:center;"_$$FONTFM^W4CSS1_";font-size:"_$$^W3FSZ($$FSZ)_""" >",!
 W "<p></p>",!
 W "<p>"_$$^%W1DICT("WAIT")_"</p>",!
 W "<script>",!
  W PROC,!
 W "</script>",!
 W "</div>",!
 Q
 ;
STYLE ; 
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
 Q
 ;
 ;
SHOWSIDEMENU ; ;
  N SIDEPRSN S SIDEPRSN=0
  ;
  I '$$PRSNLSET D
  .N MN,DARGA S MN=$$GETP^%W1PRM("MNL") S DARGA=""
  .I MN D
  ..D PUT^%W1PRM("CURMENU",MN)
  ..S DARGA=+$G(@$$^W4GL("W4PSWDRG")@(MN))
  .;
  .I $$VIP S DARGA=4
  .N LVL S LVL=$G(@$$^W4GL("W4OPT")@("BO",8,"PSWLVL")) ; -- REPORTS & QUERIES
  .;
  .I DARGA,DARGA<LVL D SIDEMENU("SIDE1") Q
  .I $$NOCHKPSW^W4CHKPSW(3)!$$US23^W4LVL!($$BO^W4LVL=3)!$$VIP D SIDEMENU("SIDE") Q
  .D SIDEMENU("SIDE1") Q
  ;
 Q
 ;
 ; 
BOTTOMMENU(MENU) ;
 N ONCLICK,ONCLICKDIR,CURSORDIR,CLSMN,WDT
 N I,CLSMN,HREF
 ;
 S CLSMN=$S($$^%W1DIR="RTL":"menuh",1:"menu")
 S WDT=IM*10 
 I WDT>100 S WDT=100
 ;
 W "<table align=""center"" class="""_CLSMN_""" width="""_WDT_"%"" border=""0"""
 W " cellpadding=""4px"" "
 W " dir="""_$$^%W1DIR_""""
 W " >",!
 ;
 N I1,K S I1=0,K=0
 ;
 W "<tr>"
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
 .I $$FUNC^%LCASE(MA(I))[".jsp" D
 ..S ONCLICK=" onClick="""_$S($L($G(MENU)):"SetCurMenu('"_MENU_"','"_IND_"')",1:"")_";self.location.replace(unescape('"_MA(I)_"'))"""
 .;
 .I ONCLICK="" S ONCLICK=" onClick="""_$S($L($G(MENU)):"SetCurMenu('"_MENU_"','"_I1_"');",1:"")_JSP_""""
 .
 .I $$PRSNLSET,'$G(PRARR),$G(MA(I))'="Back()",$G(MA(I))'="Exit()" S ONCLICK=""
 .
 .I MN1(I)["~" S K=K+1
 .
 .S CURSORDIR=";cursor:pointer"
 .
 .S ONCLICKDIR=""
 .
 .W "<td "
 . I I1 W "id=""WebMenu"_MENU_I1_""" "
 . W " style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ($$FSZ)
 . W ";color:brown;background-color:white;cursor:pointer;border:double 3px brown"
 . W """ "
 . D
 .. W " onMouseOver=""OnMouseOverMenu(this)"" "
 .. W " onMouseOut=""OnMouseOutMenu(this)"" "
 . 
 . I $G(NODICT) S MN1=$$H2U^%L1FRM(MN1(I))
 . E  S MN1=$$^%W1DICT(MN1(I))
 . W ONCLICK_" >"
 .  W MN1
 .W "</td>"
 ;
 W "</tr>",!
 W "</table>",!
 Q
 ;
IFR(ID,TO) ;
 S TO=$G(TO)
 W "<iframe id="""_ID_""" style=""border:none;width:100%;height:100%;overflow-y:auto;overflow-x:hidden"" "
  I $L(TO) W " src="""_TO_""" "
 W ">",! 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
