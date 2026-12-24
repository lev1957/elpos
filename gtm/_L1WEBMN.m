%L1WEBMN(MENU) ; [ 16.09.16 14:41 ] [ 05.06.09 14:55 ] [ 09.05.09 18:25 ] 
 N (MENU,JB,%ARG,%REM)
 N I,N,MN,IM,A
 S N="",I=0 F  S N=$O(^[$$^W3MAIN]W4OPT(MENU,N)) Q:N=""  D
 .S A=$G(^(N))
 .S US=$P(A,";") Q:'@US
 .S RKV=$P(A,";",2)
 .S PROC=$P(A,";",3)
 .S I=I+1,MN(I)=$$^%W1DICT(RKV),MA(I)=PROC
 S IM=I
 ;
 D WMN(.MN,.MA)
 Q
 ;
WMN(MN,MA) ;
 N MN1,MA1
 M MN1=MN
 N I,CLSMN,HREF,IM
 S IM=$O(MN(999),-1)
 S CLSMN=$S($$^%W1DIR="RTL":"menuh",1:"menu")
 ;
 W "<p></p>",!
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<table class="""_CLSMN_""" width=""50%"""
 W " dir="""_$$^%W1DIR_""""
 W " >",!
 N I1 S I1=0
 F I=1:1:IM D
 .S MN1(I)=$$SPA^%L1FRM(MN1(I))
 .N JSP,PRM S JSP=$P(MA(I),"?")
 .S PRM=$P(MA(I),"?",2,25)
 .S MA1(I)=$$FUNC^%LCASE(JSP) I PRM'="" S MA1(I)=MA1(I)_"?"_PRM
 .S HREF="<a href="""_MA1(I)_""" target=""_self"">"
 .I MN1(I)["~" D  Q
 ..W "<tr><td colspan=""2"" style=""background-color:brown; text-align:center; color:white"">"
 ..W "<p style=""border-style:ridge"">"_$$H2U^%L1FRM($TR(MN1(I),"~",""))_"</p>"
 ..W "</td></tr>",!
 .
 .S I1=I1+1
 .W "<tr><td>"_I1_".<td width=""90%"">"_HREF_$$H2U^%L1FRM(MN1(I))_"</a></td></tr>",!
 W "</table>",!
 W "</div>",!
 W "<p></p>",!
 Q
 
 
