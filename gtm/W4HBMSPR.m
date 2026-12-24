W4HBMSPR(DAT,HB,ORDPR) ; [ 05.05.24 15:05 ] [ 30.04.24 15:17 ] [ 16.04.24 13:18 ] 
 N (JB,%ARG,DAT,HB,ORDPR)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I $G(%ARG("SHOW"))=0 Q
 I $G(JB)="" W "JB NOT DEFINED !" Q
 I $G(DAT)="" S DAT=+$H
 S DT=$$^%L1DC(DAT,3)
 ;
 W "<div dir=""LTR"" style=""font-family:Sans-Serif"">",! 
 W "<p style=""text-align:center;font-size:"_$$^W3FSZ(16)_""" >",!
  W $$^%W1DICT("HBMASPROT",$ZD(DT,"DD.MM.YY"))
 W "</p>",! 
 
 S GL=$$^W4GL("W4HBMASPR")
 S GL0=GL_"("_DT
 ;
 S PRVW=0 I '$G(ORDPR) S PRVW=1
 S N=GL0_")" F  S N=$Q(@N) Q:N=""  Q:N'[GL0  D
 .S IND=N I IND["|" S IND=$P(IND,"|",3)
 .S ST=$G(@N)
 .
 .S VUID=$P($P(ST,"\",4),";")
 .S HBVUID=$P(VUID,"_",5)
 .S HZVUID=$P(VUID,"_",6)
 .I ST["\----------" D
 ..
 ..I $G(ORDPR) S PRVW=(HZVUID=ORDPR)
 ..I $G(HB) S PRVW=(HBVUID=HB)
 ..I HZVUID S ST=ST_" <B>"_$$^%W1DICT("ORDER")_" : "_HZVUID_"</B>"
 ..I HBVUID S ST=ST_" <B>"_$$^%W1DICT("INVOICE")_" : "_HBVUID_"</B>"
 ..I PRVW W "<br>",!
 .
 .Q:'PRVW
 .
 .I ST?1"{""key"":".E!(ST?1"""value"":".E)!(ST?1"""report"":".E)!(ST?1"""result_msg"":".E) D
 .. S ST=$P(ST,":")_":"_$$H2U^%L1FRM($P(ST,":",2,200))
 .W IND," = ",ST,"<br>",!
 W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
