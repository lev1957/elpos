W4CMBBOX(TO,PRM) ; [ 13.06.23 16:54 ] [ 30.05.22 13:27 ] [ 17.05.22 05:01 ] 
 N (JB,%ARG,TO,PRM)
 N TMP,COLST
 D TMP
 S TO=$P(TO,";")
 S CUR=$G(@TMP@(TO))
 ;;S ^AA("W4CMBBOX",TO,"CUR")=CUR
 ;;S ^AA("W4CMBBOX",TO,"PRM")=PRM
 ;
 D PUT^%W1PRM("CMBBOXSH"_TO,+CUR)
 D PUT^%W1PRM("CMBBOXPRM"_TO,PRM)
 D INIT
 D ARG($G(PRM))
 ;;M ^AA("CMBBOX",TO,"ARG")=%ARG
 ;
 S COLST=$$COLST
 ;
 W "<table class=""w4cmbbox"" id=""divcmbbox"_TO_""" "
 W " cellpadding=""10"" cellspacing=""0"" "
 W "border=""0"" "
 W "style=""display:none;width:"_$$WIDTH_""" " 
 W "dir="""_$$^%W1DIR_""" >",!
 W $$CONT(TO_";;"_PRM) 
 W "</table>",!
 ;
 ;;D PUT^%W1PRM("CMBBOXSH"_TO,1)
 Q  ;
 ; 
 ;
CONT(TO)
 N TMP D TMP
 ;;S ^AA("W4CMBBOX-CONT","TO")=TO
 N DOWN S DOWN=$P(TO,";",2)
 N PRM S PRM=$P(TO,";",3)
 S TO=$P(TO,";")
 ;;S ^AA("W4CMBBOX-CONT","PRM")=PRM
 I PRM'?.P,PRM'["undefined" D PUT^%W1PRM("CMBBOXPRM"_TO,PRM)
 S PRM=$$GETP^%W1PRM("CMBBOXPRM"_TO)
 D ARG(PRM)
 ;
 N IND S IND=$G(@TMP@(TO))
 ;
 N COLST S COLST=$$COLST
 N ST S ST=""
 I $G(DOWN) D PUT^%W1PRM("CMBBOXSH"_TO,$$GETP^%W1PRM("CMBBOXSH"_TO)+1)
 I '$G(DOWN) D PUT^%W1PRM("CMBBOXSH"_TO,$$GETP^%W1PRM("CMBBOXSH"_TO)-1)
 ;
 N BG S BG=+$$GETP^%W1PRM("CMBBOXSH"_TO)
 I BG<0 S BG=0
 N N,VL
 I BG>0,$D(@TMP@(TO,BG-1)) D
 .S ST=ST_$$ARROW("up")
 I BG'>0!'$D(@TMP@(TO,BG-1)) D
 .S ST=ST_$$ARROW("")
 ;
 S N=BG-1 F I=1:1:COLST S N=$O(@TMP@(TO,N)) Q:N=""  D
 .S VL=$$H2U^%L1FRM($G(^(N)))
 .S ST=ST_"<tr "_$$^W4TOUCH_"=""ClickCmbBox(this,'"_TO_"','"_N_"','"_$$PROC(N)_"')""  "
 . I N=0 S ST=ST_"class=""tr0"" " 
 . S ST=ST_">"
 . S ST=ST_"<td width="""_$$WIDTH_""" "
 . I N,N=IND S ST=ST_" style=""text-decoration:underline"" "
 . S ST=ST_">"_VL_"</td></tr>"
 ;
 I N,$D(@TMP@(TO,N+1)) S ST=ST_$$ARROW("down")
 I N,'$D(@TMP@(TO,N+1)) S ST=ST_$$ARROW("")
 ;;S ^AA("W4CMBBOX-IND","ST")=ST
 Q ST
 ;
 ;
TMP ;
 S TMP=$$^W4MAIN("TMPBOX")
 Q
 ;
INIT ;
 Q
 D TMP
 S @TMP@(1)="``` `````"
 S @TMP@(2)="aaaaa aaa"
 S @TMP@(3)="bbbb bbb"
 S @TMP@(4)="ccccc ccc"
 S @TMP@(5)="ddddd ddd"
 S @TMP@(6)="eeeee eee"
 S @TMP@(7)="hhhhhh hhh"
 S @TMP@(8)="ggggg ggg"
 Q
 ;
COLST() ;
 N COLST
 I $G(%ARG("COLST")) D  Q COLST
 .S COLST=$G(%ARG("COLST"))
 .D PUT^%W1PRM("CMBBOXCOLST"_TO,COLST)
 ;
 I $$GETP^%W1PRM("CMBBOXCOLST"_TO) Q $$GETP^%W1PRM("CMBBOXCOLST"_TO) 
 ;
 S COLST=5
 D PUT^%W1PRM("CMBBOXCOLST"_TO,COLST)
 Q COLST
 ;
 ;
ARROW(PRM) ;
 N ST
 S ST="<tr id=""trcmb"_PRM_""" colspan=""2"">"
 S ST=ST_"<td id="""_TO_"cmb"_PRM_""" "
 S ST=ST_" width="""_$$WIDTH_""" "
 I $G(PRM)="" S ST=ST_">&nbsp;</td></tr>"  Q ST
 ;
 S ST=ST_$$^W4TOUCH_"=""ShowComb('"_TO_"','"_$S(PRM="down":1,1:0)_"')"" "
 S ST=ST_" onMouseDown=""MouseDownComb('"_TO_"','"_$S(PRM="down":1,1:0)_"')"" "
 S ST=ST_">"
 S ST=ST_"<img src=""w4boncmb"_PRM_".png"" >"
 S ST=ST_"</td></tr>"
 Q ST
 ;
 ;
WIDTH() ;
 I $L($G(%ARG("CMBBOXWIDTH"))) Q %ARG("CMBBOXWIDTH")
 Q "200px"
 ;
BORDER() ;
 I $L($G(%ARG("CMBBOXBORDER"))) Q %ARG("CMBBOXBORDER")
 Q "2px solid #b8cbef"
 ;
FONTSIZE() ;
 I $G(%ARG("CMBBOXFSZ")) Q %ARG("CMBBOXFSZ")
 I $$OPENHEBREW^W4BONCSS Q "20px"
 Q "26px"
 ;
PADDING()
 I $G(%ARG("CMBBOXPADDING")) Q %ARG("CMBBOXPADDING")
 Q "15"
 ;
LINEHEIGHT()
 I $G(%ARG("CMBBOXLINEHEIGHT")) Q %ARG("CMBBOXLINEHEIGHT")
 I $$OPENHEBREW^W4BONCSS Q "26px"
 Q "30"
 ;
HEIGHTARROW()
 I $G(%ARG("CMBBOXHEIGHTARROW")) Q %ARG("CMBBOXHEIGHTARROW")
 Q "35"
 ;
FONTFAMILY()
 I $$^W4ELPOS Q $$FONTFM^W3CSS
 Q "font-family: 'otzar'"
 ;
BG() ;
 I $L($G(%ARG("CMBBOXBG"))) Q %ARG("CMBBOXBG")
 Q "white"
 ;
BGARROW() ;
 I $L($G(%ARG("CMBBOXBGARROW"))) Q %ARG("CMBBOXBGARROW")
 Q "lightgrey"
 ;
ARG(TX) ;
 N N S N="" F  S N=$O(%ARG(N)) Q:N=""  I $E(N,1,6)="CMBBOX" K %ARG(N)
 N I,COUP,A,B F I=1:1:$L(TX,"&") D
 .S COUP=$P(TX,"&",I)
 .S A=$P(COUP,"=")
 .S B=$P(COUP,"=",2) 
 .I $E(A)?1U S %ARG("CMBBOX"_A)=B
 Q
 ;
SETCUR(PRM) ;
 N TO,IND
 S TO=$P(PRM,";") I TO="" Q "<NOCMBBOXTO"
 S IND=$P(PRM,";",2) I IND="" Q "<NOCMBBOXIND"
 D TMP
 S @TMP@(TO)=IND  
 D PUT^%W1PRM("CMBBOXSH"_TO,IND)
 N ST S ST=$G(@TMP@(TO,IND))
 Q $$CLWEB^%L1FRM($$H2U^%L1FRM(ST))
 ;
PROC(N) ;
 I $L($G(%ARG("CMBBOXPROC")))=0 Q "" 
 Q %ARG("CMBBOXPROC")_"()" ;;_"(\"""_N_"\"")"
 ;
UPDPRM(PRM) ; --- A=1&B=2&C=3,B=5 --> A=1&B=5&C=3
 S PRM=$G(PRM)
 N TO S TO=$P(PRM,";") I TO="" Q "<NOTO"
 S PRM=$P(PRM,";",2,200)
 N ST S ST=$$GETP^%W1PRM("CMBBOXPRM"_TO)
 I ST="" D PUT^%W1PRM("CMBBOXPRM"_TO,PRM) Q 1
 S ST=$$UPDPRM^%L1FRM(ST,PRM)
 D PUT^%W1PRM("CMBBOXPRM"_TO,ST)
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
