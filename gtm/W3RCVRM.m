W3RCVRM(MSDM) ; [ 25.09.18 11:42 ] [ 01.10.17 13:33 ] [ 20.12.16 12:50 ] 
 N (JB,%ARG,MSDM)
 S DZ=+$H
 ;D ^%W1ARG
 D ^W4BGBODY
 N MSDRM
 D MSDRM
 S COLX=$G(%ARG("COLX"))
 S:'$G(COLX) COLX=2
 S TOP0=60
 S WD0=1880
 S HG=$$HG(COLX)
 S WD=$$WD(COLX)
 ;
 D WEBMSG
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 ;
 S MSDR="" F I=1:1 S MSDR=$O(@MSDRM@(MSDM,MSDR)) Q:MSDR=""  D
 .S COLORMSG(MSDR)=$G(@MSDRM@(MSDM,MSDR,"COLOR"))
 .D COORD(I)
 .W "<span style=""position:absolute;left:"_(LEFT+(WD\3)-30)_";top:"_(TOP-TOP0+28)_";font-size:"_$$^W3FSZ(18)_";width:250px;color:red"">"
 . S NM=$P($G(^[$$^W3MAIN]W3MSDR(MSDR)),"\")
 . W $$H2U^%L1FRM(NM),!
 .W "</span>",!
 .
 S MSDR="" F I=1:1 S MSDR=$O(@MSDRM@(MSDM,MSDR)) Q:MSDR=""  D
 .D COORD(I)
 .W "<iframe name=""cwindow"" id=""msg"_MSDR_""" class=""ifr"" ",!
 .W " style='background-color:white;width:"_WD_"px;left:"_LEFT_";height:28px;top:"_(TOP-TOP0)_";visibility:visible'",!
 .W " src='w3webmsg.jsp?JB="_JB_"&MSDM="_MSDM_"&MSDR="_MSDR_"'"
 .W ">",!
 .
 .W "</iframe>",!
 ;
 S MSDR="" F I=1:1 S MSDR=$O(@MSDRM@(MSDM,MSDR)) Q:MSDR=""  D
 .D COORD(I)
 .W "<iframe name=""cwindow"" id=""ifr"_MSDR_""" class=""ifr"" ",!
 .W " style='width:"_WD_"px;left:"_LEFT_";height:"_HG_"px;top:"_TOP_";visibility:visible'",!
 .W " src='w3rcvord.jsp?JB="_JB_"&PC=1&MSDR="_MSDR_"&MEDAT="_DZ_"&ADDAT="_(DZ+30)_"&SHOW=2&NOPSW=1&FIRST=1&SORT=1&TMOUT=30000'"
 .W ">",!
 .
 .W "</iframe>",!
 W "</div>",!
 Q
 ;
MSDRM ;
 S MSDRM="^[$$^W3MAIN]W3MSDRM"
 Q
 ;
HG(COLX) ;
 I COLX=3 Q 1000
 Q 480
 ;
WD(COLX) ;
 Q WD0\COLX-20
 ;
LEFT(I) ;
 N LEFT
 N I1 S I1=I#COLX I 'I1 S I1=COLX
 S LEFT=WD*(I1-1)+(5*(I1-1))
 Q WD0-LEFT-WD-20
 ;
TOP(I) ;
 N I1 S I1=(I-1)\COLX
 Q TOP0*(I1+1)+(HG*I1)
 ;
COORD(I) ;
 S LEFT=$$LEFT(I)
 S TOP=$$TOP(I)
 Q
 ;
MSG(MSDM,MSDR) ;
 N MSD,H,H1,MSG,COLORMSG
 Q:$G(MSDM)=""
 Q:$G(MSDR)=""
 ;
 W "<div dir="""_$$^%W1DIR_""" "_$$^%W1ALIGN_" background-color=""lightyellow"">",!
 D MSDRM,WEBMSG
 S COLORMSG(MSDR)=$G(@MSDRM@(MSDM,MSDR,"COLOR"))
 ;;W "<marquee direction="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >",!
 S MSD="" F  S MSD=$O(@WEBMSG@(MSD)) Q:MSD=""  D
 . I '$D(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q
 . S H=$O(@WEBMSG@(MSD,99999),-1) Q:H=""  D
 .. I H=($H-1),$P($H,",",2)>20000 Q
 .. S H1=$O(@WEBMSG@(MSD,H,99999),-1) Q:H1=""  D
 ... ;;I H1<($P($H,",",2)-3600) W " " Q
 ... S MSG=$G(^(H1)) Q:MSG=""
 ... W "<span style="";font-size:"_$$^W3FSZ(14)_";width:100%;color:"_COLORMSG(MSDR)_""">"
 ...  W $$^%W1DICT("FROM")_$$H2U^%L1FRM($G(@WEBMSG@(MSD,H,H1,"WHO")))
 ...  W " "_$ZD(H_","_H1,"24:60")_" : "_$$^%W1DICT(MSG)
 ... W "</span>",!
 ;;W "</marquee>",!
 W "</div>",!
 Q
 ;
WEBMSG ;
 S WEBMSG="^[$$^W3MAIN]WEBMSG"
 Q
 
 
 
 
