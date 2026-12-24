W4PRSMNU(SIDE) ; [ 09.09.26 10:57 ] [ 19.04.26 11:04 ] [ 21.02.24 15:36 ] 
 N (JB,%ARG,%REM,SIDE)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S CLSMN=$S($$^%W1DIR="RTL":"menuh",1:"menu")
 S CUR=+$$GETP^%W1PRM("PRSNLCUR")
 ;
 ;;W "Session "_JB_" [ "_$$^W4MYDVN_" ]",!
 W "<br>",!
 S ZERO=0
 S GLM=$$GL
 ;
 I '$$SIDE D
 .I $O(@GLM@(""))="" D  Q
 ..W "<script>",!
 .. W "Back()",!
 ..W "</script>",!
 ;
 I $O(@GLM@(""))=0,'$$SIDE S ZERO=1
 ;
 S N="",I=0
 F  S N=$O(@GLM@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S RKV=$P(A,";",1)
 .S FL=$P(A,";",2)
 .S PROC=$P(A,";",3)
 .S PRARR=+$P(A,";",4)
 .S I=I+1,MN(I)=RKV,MF(I)=FL,MA(I)=PROC,MR(I)=PRARR
 ;
 S IM=I
 ;
 I '$$SIDE D
 .W "<div "_$$^%W1ALIGN_""" dir="""_$$^%W1DIR_""" ",!
 . W " style=""color:brown;font-size:"_$$^W3FSZ(16,1)_""" "
 .W ">",!
 . D
 . .N MN S MN=$$GETP^%W1PRM("CURMENU")
 . .I $E(MN,1,7)="FINDALL" D  Q
 . ..N SRC S SRC=$G(@$$^W4GL("W4PRSMNU")@(MN))
 . ..W $$^%W1DICT("MENUOPTIONSBYWORD",SRC)
 . .W $$^%W1DICT("PERSONALAREA")
 .W "</div>"
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" ",!
 W ">",!
 ;
 W "<table class="""_CLSMN_""" width="""_$S(SIDE:80,1:40)_"%"" border=""0"""
 W " cellpadding="""_$$^W4KF(4+$$^W4TABLET)_"px"" "
 W " dir="""_$$^%W1DIR_""""
 W " >",!
 ;
 N I1,K S I1=0,K=0
 N ONCLICK,ONCLICKDIR,CURSORDIR
 ;
 M MN1=MN
 ;
 S I1=0
 F I=1:1:IM D
 .I I=1,$$SIDE Q
 .S MN1(I)=$$SPA^%L1FRM(MN1(I))
 .
 .I 'ZERO S I1=I1+1
 .
 .N JSP,PRM S JSP=$P(MA(I),"?")
 .S HREF="",ONCLICK=""
 .I $G(MF(I))'="",$G(MA(I))'="" D
 ..S ONCLICK=" onClick="""_$$ONCLICKMENU_"('"_I1_"','"_MF(I)_"','"_MA(I)_"')"" "
 .
 .S CURSORDIR=";cursor:pointer"
 .
 .I I1=(1-ZERO),'$$SIDE D  S:ZERO I1=I1+1 Q  ; --- BACK
 ..W "<tr>"
 ..W "<td width=""100%"" colspan=""2""><table width=""100%"">"
 ..N STYLE S STYLE=" style=""background-color:white;color:brown;text-align:center;cursor:pointer;border:ridge 1px brown;"
 .. W "<tr>" N WDP S WDP=0
 ..   W " <td width="""_(100-WDP)_"%"" "_STYLE_";font-size:"_$$^W3FSZ($$FSZ)_""""
 ..   W " onClick=""Back()"" >"
 ..   S MN1=$$^%W1DICT(MN1(I))
 ..   W MN1
 .. W "</td>",!
 ..W "</tr></table></td></tr>",!
 .
 .W "<tr>"
 . I '$$SIDE D
 . .W "<td style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ($$FSZ)
 . . W ";color:brown;cursor:pointer"" "
 . .W ">"
 . .I $G(MR(I)) W "<img src=""w3dir.jpg"">&nbsp;"
 . .E  W $$NBSP^%L1FRM(4)
 . .W I1_"."
 ..W "</td>" ; -- MENU NUMBER
 .
 .W "<td width=""90%"" "
 . W " style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ($$FSZ)
 .   I $$SIDE W ";background-color:white;border:2px brown solid"
 .   I '$$SIDE W ";color:"_$S(I1=(1-ZERO):"red",1:$$FGFLD^W3CSS($$COLOR^W4GETCLR))
 .   I I1=$G(CUR) W ";text-decoration:underline"
 .   W ";"_$$DRC^%W1DIR
 .   W ";cursor:pointer"""
 . I I>1 D
 .. W " onMouseOver=""OnMouseOverMenu(this)"" "
 .. W " onMouseOut=""OnMouseOutMenu(this)"" "
 . N PARENT S PARENT=$$PARENT(MN1(I))
 . I $$GETP^%W1PRM("CURMENU")'?1"FINDALL"1N.E S PARENT="" 
 . S MN1=$$^%W1DICT(MN1(I))
 . I PARENT'="" S MN1=MN1_" [ "_$$^%W1DICT(PARENT)_" ]"
 . W ONCLICK_" >"_MN1_"</td>"
 .W "</tr>",!
 .I ZERO S I1=I1+1
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
US(STAM) ;
 Q $$GETP^%W1PRM("PRSNLMENU")&$$MENU
 ;
MENU(STAM) ;
 Q ($D(@$$^W4GL("W4PRSMNU"))>9)
 ;
PROC(STAM) ;
 N ARG S ARG=$G(%ARG("PRSNLPROC"))
 S ARG=$$RPL^%L1FRM(ARG,"\'","'")
 Q $$RPL^%L1FRM(ARG,"'","\'")
 ;
GL(STAM) ;
 N CDMN
 S CDMN=$$GETP^%W1PRM("CURMENU")
 I CDMN="" S CDMN="MGR"
 Q $$^W4GL("W4PRSMNU")_"("""_CDMN_""")"
 ;
 ;
SHOWMENU ; 
 N (JB,%REM,%ARG)
 D TMP
 ; 
 W "<br>",!
 ;
 S N="",I=0
 F  S N=$O(@TMP@(N)) Q:N=""  I N>0 D
 .S A=$G(^(N))
 .S RKV=$P(A,";",1)
 .S FL=$P(A,";",2)
 .S PROC=$P(A,";",3)
 .S I=I+1,MN(I)=RKV,MF(I)=FL,MA(I)=PROC
 ;
 S IM=I
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" ",!
  W " style=""color:brown;font-size:"_$$^W3FSZ(16,1)_""" "
 W ">",!
  W $$^%W1DICT("PERSONALAREA")
 W "<p dir="""_$$^%W1DIR_""" style=""text-align:center;color:darkblue;font-size:"_$$^W3FSZ(9)_""">"
  W $$^%W1DICT("TOCHANGEORDERPRESS#")
 W "</p>",! 
 ;;W "<p>&nbsp;</p>",!
 ;
 ;
 W "<table id=""tbprsmnu"" border=""1"" cellspacing=""0"" width=""80%"" "
 W " cellpadding="""_$$^W4KF(4+$$^W4TABLET)_"px"" "
 W " style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ($$FSZ)_""" "
 W " dir="""_$$^%W1DIR_""""
 W " >",!
 ;
 N I1,K S I1=0,K=0
 ;
 M MN1=MN
 ;
 F I=1:1:IM D
 .S MN1(I)=$$SPA^%L1FRM(MN1(I))
 .S MN1=$$^%W1DICT(MN1(I))
 .
 .W "<tr>"
 . W "<td style=""color:brown"">"_I_"</td>"
 . W "<td style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ($$FSZ)_""" width=""75%"" >"
 .  W MN1
 . W "</td>"
 . W "<td>"  
 .  W "<input id=""nom"_I_""" type=""text"" size=""2"" onFocus=""this.select()"">" 
 .  W "&nbsp;" 
 .  W "<button onClick=""ChangeNom('"_I_"')"">#</button>",!  
 . W "</td>"  
 .W "</tr>",!  
 ;
 W "</table>",! 
 ;
 W "<p>&nbsp;</p>",!
 D ^W4SBMBCK
 W "</div>",!
 Q 
 ;
CHN(PRM) ;
 N TMP D TMP
 N TMP1 S TMP1=$$^W4MAIN("TMP1") K @TMP1
 N IO,IN
 S IO=$P(PRM,";")
 S IN=$P(PRM,";",2)
 I IO=IN Q 1
 N AO S AO=@TMP@(IO)
 N AN S AN=@TMP@(IN)
 N I,MAX
 S MAX=$O(@TMP@(99999),-1)
 I 'MAX Q 1
 K @TMP@(IO)
 I IN>IO D
 .D ADD^%L1GSEQ(TMP,IN+1,AO) ;
 I IN<IO D
 .D ADD^%L1GSEQ(TMP,IN,AO) ;
 ;
 N I,N S I=0
 S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
 .S I=I+1,@TMP1@(I)=@TMP@(N) 
 ;
 K @TMP
 M @TMP=@TMP1
 K @TMP1
 Q 1
 ;
 ;
SBM() ; 
 N TMP,GLM,N
 D TMP,GLM
 ;
 S N=0 F  S N=$O(@GLM@(N)) Q:N=""  K @GLM@(N)
 S N=0 F  S N=$O(@TMP@(N)) Q:N=""  D
 .S @GLM@(N)=@TMP@(N)
 K @TMP
 I '$D(@GLM@(0)) S @GLM@(0)="EXIT;w4bo.jsp;Back();"
 Q 1
 ;
INIT ; 
 N TMP,GLM,N
 D TMP,GLM K @TMP
 S N=0 F  S N=$O(@GLM@(N)) Q:N=""  D
 .S @TMP@(N)=@GLM@(N)
 Q 
 ;
TMP ; 
 S TMP=$$^W4MAIN("TMP") 
 Q 
 ; 
GLM ;
 S GLM=$$GL
 Q
 ;
SIDE() ;
 Q $G(SIDE)
 ;
ONCLICKMENU() ;
 I $$SIDE Q "OnClickPrsnlMenu" 
 Q "OnClickMenu" 
 ;
FSZ() ; 
 Q 14-$$1024^W4WDSCR
 ;
PARENT(TX) ; 
 N GL,OK,PARENT
 S GL=$$^W4GL("W4OPT"),OK=0,PARENT="" 
 N A,N,N1 S N="" F  S N=$O(@GL@(N)) Q:N=""  D  Q:$L(PARENT)
 .I N="LKH" Q
 .I N="ASHRAM" Q
 .I N["POP" Q
 .S N1="" F  S N1=$O(@GL@(N,N1)) Q:N1=""  D  Q:$L(PARENT)
 ..S A=$G(^(N1)) 
 ..I $P(A,";",2)=TX S PARENT=$P($G(@GL@(N)),";")
 Q PARENT
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
