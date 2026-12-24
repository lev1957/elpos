W3RCVRM(MSDM) ; [ 24.07.16 07:16 ] [ 23.07.16 16:19 ] [ 20.07.16 18:50 ]
 N (JB,%ARG,MSDM)
 S DZ=+$H
 N MSDR
 D MSDRM
 ;
 S HG=1000
 S TOP=90
 S WD=630
 ;
 S WEBMSG="^[$$^W3MAIN]WEBMSG"
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 ;
 S MSDR="" F I=1:1 S MSDR=$O(@MSDRM@(MSDM,MSDR)) Q:MSDR=""  D
 .S COLORMSG(MSDR)=$G(@MSDRM@(MSDM,MSDR,"COLOR"))
 .S LEFT=WD*(I-1)+(5*(I-1))
 .W "<span style=""position:absolute;left:"_(LEFT+190)_";top:"_(TOP-90)_";font-size:"_$$^W3FSZ(18)_";width:250px;color:red"">"
 . S NM=$P($G(^[$$^W3MAIN]W3MSDR(MSDR)),"\")
 . W $$H2U^%L1FRM(NM),!
 .W "</span>",!
 .
 .W "<div id=""msg"_MSDR_""" "
 .W " style=""position:absolute;left:"_LEFT_";top:"_(TOP-60)_";font-size:"_$$^W3FSZ(12)_";width:"_WD_";height:30;color:black"" "
 .W ">"
 . W "<marquee id=""mrq"_MSDR_""" >",!
 . S MSD="" F  S MSD=$O(@WEBMSG@(MSD)) Q:MSD=""  D
 .. I '$D(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q
 .. S H=$H-1 F  S H=$O(@WEBMSG@(MSD,H)) Q:H=""  D
 ... I H=($H-1),$P($H,",",2)>20000 Q
 ... S H1="" F  S H1=$O(@WEBMSG@(MSD,H,H1)) Q:H1=""  D
 .... I H1<($P($H,",",2)-3600) Q
 .... S MSG=$G(^(H1)) Q:MSG=""
 .... W "<span style="";font-size:"_$$^W3FSZ(12)_";width:"_WD_";color:"_COLORMSG(MSDR)_""">"
 ....  W $$^%W1DICT("FROM")_"-"_$$H2U^%L1FRM($G(@WEBMSG@(MSD,H,H1,"WHO")))
 ....  W " "_$ZD(H_","_H1,"24:60")_" : "_$$^%W1DICT(MSG)
 ....  W "<span style=""color:black""> *** </span>"
 .... W "</span>",!
 . W "</marquee>",!
 .W "</div>",!
 ;
 S MSDR="" F I=1:1 S MSDR=$O(@MSDRM@(MSDM,MSDR)) Q:MSDR=""  D
 .S LEFT=WD*(I-1)+(5*(I-1))
 .W "<iframe name=""cwindow"" id=""ifr"_MSDR_""" class=""ifr"" ",!
 .W " style='width:"_WD_"px;left:"_LEFT_";height:"_HG_"px;top:"_TOP_";visibility:visible'",!
 .W " src='w3rcvord.jsp?JB="_JB_"&PC=1&MSDR="_MSDR_"&MEDAT="_DZ_"&ADDAT="_(DZ+30)_"&SHOW=2&NOPSW=1&FIRST=1'",!
 .W ">",!
 .
 .W "</iframe>",!
 W "</div>",!
 Q
 ;
MSDRM ;
 S MSDRM="^[$$^W3MAIN]W3MSDRM"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
