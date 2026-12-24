W4MMPSL ; [ 20.07.20 16:57 ] [ 03.05.20 14:25 ] [ 18.12.18 18:38 ] 
 N (JB,%ARG,%REM)
 S DT=$$^W4DZ
 N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 N TMP1 S TMP1=$$^W4MAIN("TMP1") K @TMP1
 ;
 S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  D
 .S PSL=$P($G(@$$^W4ORD@(N,"TM")),"\") Q:'PSL
 .S TIMEHZ=$$TIMEHZ(N)
 .S @TMP@(PSL,TIMEHZ_$J(N,10))=N
 ;
 ; --- FORM-E SPISKA SHLIHIM
 S PSL="" F  S PSL=$O(@TMP@(PSL)) Q:PSL=""  D
 .S IND="" F  S IND=$O(@TMP@(PSL,IND)) Q:IND=""  D
 ..N HZ S HZ=$G(^(IND)) Q:HZ<1
 ..I $O(@TMP@(PSL,IND))'="",$D(@$$^W4ORD@(HZ,"SUPPLIED")) K @TMP@(PSL,IND)
 ;
 S PSL="" F  S PSL=$O(@TMP@(PSL)) Q:PSL=""  D ;
 .S IND="" F I=1:1 S IND=$O(@TMP@(PSL,IND)) Q:IND=""  D
 ..S HZ=$G(^(IND)) I I=1 S HZ0=HZ
 ..
 ..I $D(@$$^W4ORD@(HZ,"SUPPLIED")) D  Q
 ...S SUPPLIED=$P($G(^("SUPPLIED")),"\")
 ...N A1 S A1=$G(@TMP1@(PSL)) I A1,$P(A1,"\",3)'=HZ Q
 ...S @TMP1@(PSL)="0\"_SUPPLIED_"\"_HZ ; -- COURIER FREE
 ..;--- WHEN WILL FREE
 ..S @TMP1@(PSL)="1\"_$$PLUS^%L1TIME($$TIMEHZ(HZ),$$LATE(HZ)*60)_"\"_HZ0
 ;
 S OV="" F  S OV=$O(@$$^W4GL("NAME")@(OV)) Q:OV=""  D
 .I $G(@$$^W4GL("FILE")@(OV,"CIO"))'="I" Q
 .S PSL=$$PSL(OV)
 .I '$D(@$$^W4GL("P1SL")@(PSL)) Q
 .I $D(@TMP1@(PSL)) Q
 .S TIMEIN=$$TIMEIN(OV) Q:TIMEIN=""
 .S @TMP1@(PSL)="0\"_TIMEIN
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<table border=""1"" cellspacing=""0"" cellpadding=""0"" >",!
   W "<tr>"
    W "<th>"_$$^%W1DICT("FREECOURIERS")_"</th>"
    W "<th>"_$$^%W1DICT("WILLFREECOURIERS")_"</th>"
   W "</tr>",!
   W "<tr>"
    W "<td width=""50%"">"
      D FREECOUR
    W "</td>",!
    ;
    W "<td>"
      D WILLFREECOUR
    W "</td>",!
   W "</tr>"
  W "</table>",!
  ;
  W "<br><br>"
  D ^W4BTN("CLOSE","Close()","red",,16)
 W "</div>",!
 Q
 ;
TIMEHZ(N) ;
 Q $$TIMEHZ^W4MMTIME(N)
 ;
 ;
TIMEIN(OV) ;
 N FILE S FILE=$$^W4GL("FILE")
 N DAT,SEC,TIMEIN
 S DAT=$ZD($$^W4DZ-1,"YYMMDD")
 ;
 F  S DAT=$O(@FILE@(OV,DAT)) Q:DAT=""  D
 .S SEC="" F  S SEC=$O(@FILE@(OV,DAT,SEC)) Q:SEC=""  D
 ..I $G(^(SEC))="I" S TIMEIN=DAT_"\"_SEC
 ..I $G(^(SEC))'="I" K TIMEIN
 ;
 I '$D(TIMEIN) Q ""
 ;
 S SEC=$P(TIMEIN,"\",2)
 S TIMEIN=$$^%L1DC($P(TIMEIN,"\"),4)_","_SEC
 Q TIMEIN
 ;
 ;
LATE(N) ;
 ;  LATE=FAX LATE OR TAKED LATE 
 N (JB,%ARG,%REM,N)
 S (DIF1,DIF2,DIF3,DIF4)=0
 ;
 S ENDTIME=$$TIME("FAXTIME",N)
 S CURTIME=$$CURTIME("FAXTIME",N)
 ;
 I ENDTIME'<1 S DIF1=$$DIF^%L1TIME(CURTIME,ENDTIME)
 I DIF1>0,'$$TAKED^W4HZMST(N) Q DIF1
 ;
 S ENDTIME=$$TIME("TAKED",N)
 S CURTIME=$$CURTIME("TAKED",N)
 I ENDTIME'<1 S DIF2=$$DIF^%L1TIME(CURTIME,ENDTIME) S:DIF2<0 DIF2=0 Q DIF2
 ;
 I DIF1<0 S DIF1=0
 Q DIF1
 ;
 ;
TIME(KIND,N)
 Q $$TIME^W4MMTIME(KIND,N) ;
 ;
CURTIME(KIND,N)
 Q $$CURTIME^W4MMTIME(KIND,N) ;
 ;
FREECOUR ;
 N A,PSL,DIF,HZ
 D COURTB
  S PSL="" F  S PSL=$O(@TMP1@(PSL)) Q:PSL=""  D
  .S A=$G(^(PSL))
  .Q:A
  .W "<tr>"
  .  D COURNM(PSL)
  .  D SHOWDIF(1)
  .W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
WILLFREECOUR ;
 N A,PSL,DIF,HZ
 D COURTB
  S PSL="" F  S PSL=$O(@TMP1@(PSL)) Q:PSL=""  D
  .S A=$G(^(PSL))
  .Q:'A
  .W "<tr>"
  . D COURNM(PSL)
  .
  . D SHOWDIF(2)
  .
  . S HZ=$P(A,"\",3)
  . D COURADR(HZ)
  .W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
COURTB ;
 W "<table>",!
 Q
 ;
COURNM(PSL) ;
 W "<td style=""font-weight:bold"" >"
  W $$NMH2U^W4SL(PSL)
 W "</td>"
 Q
 ;
SHOWDIF(PR) ;
  N DIF
  W "<td style=""font-weight:bold;color:green"" >"
   I $G(PR)=2 S DIF=$$DIF^%L1TIME($P(A,"\",2),$H)
   I $G(PR)=1 S DIF=$$DIF^%L1TIME($H,$P(A,"\",2))
   I DIF'>1 S DIF=1
   W " ~ "_DIF_" "_$$^%W1DICT("MINUT")
  W "</td>"
 Q  ;
 ;
COURADR(HZ) ;
 W "<td>"
  W $$H2U^%L1FRM($$KTVM^W4HZMST(HZ))
 W "</td>"
 Q
 ;
DTIME(H) ;
 Q $$DTIME^W4MMTIME(H)
 ;
PSL(OV) ; 
 N CDOV,OK S OK=0 
 N N S N="" F  S N=$O(@$$^W4GL("P1SL")@(N)) Q:N=""  D  Q:OK
 .S CDOV=$$OV^W4SL(N)
 .I CDOV,CDOV=OV S OK=N
 I OK Q OK
 Q +OV 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
