W4EMVNPR(DAT,ORDPR) ; [ 10.12.25 14:10 ] [ 10.07.25 07:45 ] [ 20.06.25 19:45 ] 
 N (JB,%ARG,DAT,ORDPR)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I $G(%ARG("SHOW"))=0 Q
 I $G(JB)="" W "JB NOT DEFINED !" Q
 I $G(DAT)="" S DAT=+$H
 S DT=$$^%L1DC(DAT,3)
 ;
 W "<div dir=""LTR"" style=""font-family:Sans-Serif"">",! 
 W "<p style=""text-align:center;font-size:"_$$^W3FSZ(16)_""" >",!
  W $$^%W1DICT("EMVNPR",$ZD(DT,"DD.MM.YY"))
 W "</p>",! 
 ;
 I $$EMV^W4PRM<4 G OLDPROT 
 ;
 S GL=$$^W4GL("W4EMVNPR")
 S GL0=GL_"("_DT
 ;
 S PRVW=0 I '$G(ORDPR) S PRVW=1
 S N=GL0_")" F  S N=$Q(@N) Q:N=""  Q:N'[GL0  D
 .S IND=N I IND["|" S IND=$P(IND,"|",3)
 .S ST=$G(@N)
 .
 .I ST["\----------" D
 ..I $G(ORDPR) S PRVW=($P(ST,"\",5)=ORDPR)
 ..S ST=$P(ST,"\",1,2)_"\<B>"_$P(ST,"\",3)_"</B>"_"\"_$P(ST,"\",4,20)
 ..I $P(ST,"\",5) S ST=$P(ST,"\",1,4)_" <B>"_$$^%W1DICT("ORDER")_" : "_$P(ST,"\",5)_"</B>"
 ..I PRVW W "<br>",!
 .
 .Q:'PRVW
 .
 .I ST?1"{""key"":".E!(ST?1"""value"":".E)!(ST?1"""report"":".E)!(ST?1"""result_msg"":".E) D
 .. S ST=$P(ST,":")_":"_$$H2U^%L1FRM($P(ST,":",2,200))
 .
 .I (IND["""RESMSG")!(IND["NMCARD") D  ;!(IND["""OUT-ANS""") D
 ..S ST=$$H2U^%L1FRM(ST)
 .
 .W IND," = ",ST,"<br>",!
 W "</div>",!
 Q
 ;
 ;
OLDPROT ; 
 N (JB,%ARG,DT)
 S GL=$$^W4GL("LV")
 S GL0=GL_"("_DT
 S ORD=$G(%ARG("ORD"))
 ;
 I 'ORD D  Q
 .S N=GL0_")" F  S N=$Q(@N) Q:N=""  Q:N'[GL0  D
 ..S IND=N I IND["|" S IND=$P(IND,"|",3)
 ..S ST=$G(@N)
 ..I ST["-------" W "<hr>" Q
 ..I IND["MSG" S ST=$$H2U^%L1FRM(ST) 
 ..I IND["RESPJSON" S ST=$$U2D^%L1CNV(ST,1) 
 ..I IND["""HZM""" S ST="<b>"_ST_"</b>"
 ..W IND," = ",ST,"<br><br>",!
 ;
 ; ---------------------------- ORD -----------------------
 N A,BG,END S BG="",END=0
 S N=GL0_")" F  S N=$Q(@N) Q:N=""  Q:N'[GL0  D  Q:END
 .S A=$G(@(N))
 .I A["-------" S BG0=N
 .S IND=N I IND["|" S IND=$P(IND,"|",3)
 .I IND[",""HZM""",$P(A,"\")=ORD S BG=BG0,M(BG)="" 
 ;
 I $D(M)>9'="" D
 .S BG="" F  S BG=$O(M(BG)) Q:BG=""  D
 ..W "<hr>",!
 ..S N=BG,END=0 F  S N=$Q(@N) Q:N=""  D  Q:END
 ...S IND=N I IND["|" S IND=$P(IND,"|",3)
 ...S A=$G(@(N))
 ...I A["-------" S END=1 Q
 ...I IND["MSG" S A=$$H2U^%L1FRM(A) 
 ...I IND["RESPJSON" S A=$$U2D^%L1CNV(A,1) 
 ...W IND," = ",A,"<br><br>",!
 ;
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
