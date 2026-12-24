W4AIMAX(QN) ; [ 18.07.12 17:07 ] [ 25.06.12 10:26 ] [ 21.05.12 19:32 ]
 N (JB,%ARG,%REM,QN)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<span style=""color:red;font-size:"_$$^W3FSZ(12)_";font-weight:bold;"_$$FONTFM^W3CSS_""">"
  W $$^%W1DICT("REDUCESETQN")
 W "</span>",!
 W "<br><br>",!
 D AINMAIN^W4HZORD(QN)
 ;
 W " <table width=""90%"" style=""font-weight:bold"">",!
 ;
 W "  <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
     W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ(12)_""""
 W "  >"
 W "   <th width=""60%"">"_$$^%W1DICT("SETNAME")_"</th>"
 W "   <th width=""20%"">"_$$^%W1DICT("SETMX")_"</th>"
 W "   <th width=""20%"">"_$$^%W1DICT("QNREAL")_"</th>"
 W " </tr>",!
 ;
 I $$MXOVR(QN) D
 .S NSET="" F  S NSET=$O(M(NSET)) Q:NSET=""  D
 ..I $G(MX(NSET)),M(NSET)>MX(NSET) D
 ...W "<tr style=""font-size:"_$$^W3FSZ(12)_""">"
 ... W "<td>"_$$H2U^%L1FRM($G(M(NSET,"NM")))_"</td>"
 ... W "<td style=""color:green;text-align:center"">"_$G(MX(NSET))_"</td>"
 ... W "<td style=""color:red;text-align:center"">"_$G(M(NSET))_"</td>"
 ...W "</tr>",!
 ;
 W " </table>",!
 ;
 W "<br>"
 W "<input type=""button"" class=""btn"" value="""_$$^%W1DICT("CLOSE")_""" "_$$^W4TOUCH_"=""CloseMax()"" />",!
 W "</div>",!
 Q
 ;
 ;
MXOVR(QNMAIN) ;
 N (JB,%ARG,%REM,QNMAIN,M,MX) ;
 S NSET="",NMSET="" I $G(QNMAIN)<0 Q 0
 K M,MX
 S CDMAIN=$P($$GETP^%W1PRM("STPAR0"),"~",2)
 S N="" F  S N=$O(@$$^W4GL("P1SETA")@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S MAX=$P(A,"\",2) I 'MAX S MAX=999
 .S MX(N)=MAX*QNMAIN
 ;
 F I=1:1 Q:'$D(@$$^W4TMPORD@(I))  D
 .S A=$G(^(I))
 .I $$NSET(A) S NSET=$$NSET(A),NMSET=$P(A,"~",3) Q
 .Q:'NSET
 .I $$QNR^W3HZMST(JB,I)<0 Q
 .I $P(A,"~")=0 S M(NSET)=$G(M(NSET))+$$ITRAST^W3HZMST(JB,I)
 .S M(NSET,"NM")=NMSET
 ;
 S MXOVR=0
 S NSET="" F  S NSET=$O(M(NSET)) Q:NSET=""  D  Q:MXOVR
 .I $G(MX(NSET)),$G(M(NSET))>MX(NSET) S MXOVR=1
 ;
 Q MXOVR
 ;
 ;
NSET(A) ;
 N SET
 S SET=$P(A,"~",2)
 I SET'?1"A"1N.N Q ""
 Q $E(SET,2,6)
 ;
QN(A) ;
 N QN S QN=$P(A,"~",5)
 I QN["*" S QN=QN*$P(QN,"*",2)
 Q QN
