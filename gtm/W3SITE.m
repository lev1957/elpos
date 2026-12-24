W3SITE ; [ 03.02.12 14:26 ] [ 29.01.12 07:17 ] [ 11.04.09 18:36 ]
 N BGH,NMB S BGH="CC0000"
 S PR800=$$GET^%W1PRM("PR800")
 ;;S $ZGBLDIR=$$^W3MAIN
 D KILL^%W3DEB("W3SITE")
 W "<div align='center'>",!
 S LNG=$G(%W1LNG) I LNG="H" S LNG=""
 D CHAPTER("1"_LNG,"ABOUTUS","w3sint.jpg")
 W "<br><br>",!
 D CHAPTER("2"_LNG,"ABOUTPRODUCT","w3sdisk.jpg")
 W "<br><br>",!
 D CHAPTER("3"_LNG,"DEMO","w3skb.jpg")
 W "<br><br>",!
 I $G(%W1LNG)'="E" D
 .D CHAPTER("4"_LNG,"FAQ","w3slsn.jpg")
 .W "<br><br>",!
 D CHAPTER("5"_LNG,"CONTACTUS","w3scnt.jpg")
 W "<br><br>",!
 W "</div>",!
 Q
CHAPTER(NMB,HEADER,PIC) ;
 N BGCV S BGCV=$P($$BGBODY^W3CSS($$COLOR^W3CSS),":",2)
 W "<a name='C"_+NMB_"'></a>",!
 W "<table width='98%' style='background-color:white;color:"_BGH_";font-size:"_$$^W3FSZ_";border:2px solid #cc0000' dir='"_$$^%W1DIR_"' border=0 cellpadding=10>",!
 W "<tr>",!
 W "<td colspan=2 style='background-color:"_BGH_";color:white;font-size:"_$$^W3FSZ(18)_"' >",$$^%W1DICT(HEADER),"</td>",!
 W "</tr>",!
 W !
 W "<tr><td style='color:black' width=""60%"">",!
 D PUT^%W3DEB("W3SITE","NMB=NMB")
 N I F I=1:1 Q:'$D(^[$$^W3MAIN]SHP("SITE"_NMB,I))  D
 .N A S A=$$H2U^%L1FRM(^[$$^W3MAIN]SHP("SITE"_NMB,I))
 .S A=$$RPL^%L1FRM(A,"<N>","&nbsp;")
 .S A=$$RPL^%L1FRM(A,"<S1>","<span>")
 .S A=$$RPL^%L1FRM(A,"<S2>","</span>")
 .I A["LEV1957@GMAIL.COM" S A=$$FUNC^%LCASE(A)
 .W A,"<br>",!
 I HEADER="DEMO" D
 .W "<br><br>",!
 .W "<input type=""button"" style=""font-size:"_$$^W3FSZ(16)_";background-color:"_BGH_";color:white"" value=""&nbsp;&nbsp;"_$$^%W1DICT("DEMO")_"&nbsp;&nbsp;"" onClick=""ToDemo()""/>"
 ;
 W "</td>",!
 W "<td align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">"
 I HEADER="DEMO" W "<a href=""#C"_NMB_""" onClick=""ToDemo()"">"
 S WD=400,HG=600
 I PR800 S WD=300,HG=450
 W "<img src='"_PIC_"' width='"_WD_"' height='"_HG_"' />",!
 I HEADER="DEMO" W "</a>"
 W "</td></tr>",!
 W "</table>",!
 Q
