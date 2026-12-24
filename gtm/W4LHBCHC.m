W4LHBCHC ; [ 05.07.23 18:48 ] [ 31.01.19 10:55 ] [ 02.08.18 16:20 ] 
 N (JB,%ARG,%REM,W4LHBNEW)
 N LKH S LKH=$G(%ARG("LKH"))
 S DAT=$G(%ARG("DAT"))
 ;
 D KOTHSB($G(%ARG("NOM")),LKH,DAT)
 ;
 D PUT^%W3DEB("W4LHBCHC","%ARG=[%ARG")
 ;
 D DEFTEMPL
 K @TEMPL
 S IT=0
 ;
 D HSBL(LKH)
 ;
 I $D(@$$^W4GL("P1EZLI")@(LKH)),$G(^(LKH))'=0 D  G BDK ;----- IHUD LAKOHOT
 .N LKHR S LKHR=LKH N LKH S LKH=""
 .F  S LKH=$O(@$$^W4GL("P1EZLI")@(LKHR,LKH)) Q:LKH=""  I LKH'=LKHR D HSBL(LKH)
 ;
BDK I '$D(@TEMPL) D  Q
 .W "<script>",!
 .W "MsgA('NODATA!');",!
 .W " Back()",!
 .W "</script>",!
 ;
 D DAF
 ;
 W "<br/>",!
 W "<div id=""divbut"">",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit('"_LKH_"')","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
KOTHSB(NOM,LKH,DAT) ;
 D ^W4KOTHSB(NOM,LKH,DAT,"HB")
 Q
 ;
TD W "<td width=""30%"">"
 Q
 ;
 ;
DAF ;
 ;-- INPUT IT, SHUM
 ;         ^TEMPL
 ;  1       2      3      4      5     6      7
 ; ORDER ; CUST ; NAME ; DATE ; TIME ; SUM ; AUTH ;
 D DEFTEMPL
 ;
 W "<span style=""color:black;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("ORDERSLIST")_"</span>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""70%"" border=""0"" cellspacing=""0"">",!
 W " <tr><td colspan=""8"" "_$$INV^%W1ALIGN_" >"
  W $$^%W1DICT("SIGNALL")_"&nbsp;&nbsp;"
  W "<input type=""checkbox"" id=""SignAll"" checked=""checked"" onClick=""SignOrDeleteAll(this)"">",!
 W " </td></tr>",!
 W "</table>",!
 ;
 W "<table id=""TblOrd"" dir="""_$$^%W1DIR_""" width=""70%"" border=""1"" cellspacing=""0"">",!
 W "<tr>"
  W "<th>"_$$^%W1DICT("ORDER")_"</th>"
  W "<th>"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
  W "<th>"_$$^%W1DICT("CUSTOMNAME")_"</th>"
  W "<th>"_$$^%W1DICT("DATE")_"</th>"
  W "<th>"_$$^%W1DICT("TIME")_"</th>"
  W "<th>"_$$^%W1DICT("SUM")_"</th>"
  W "<th>"_$$^%W1DICT("DELIVERYDOC")_"</th>"
  W "<th>"_$$^%W1DICT("AUTHORITY")_"</th>"
  W "<th>"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 ;
 N IT,SHUM S IT=0,SHUM=0
 N ORD,LK,LK1,DAT,SHAA,SUM,ASM,TM
 F I=1:1 Q:'$D(@TEMPL@(I))  D
 .S IT=IT+1
 .N A S A=$G(^(I))
 .D PRS^%L1FRM(A,"ORD\LK\LK1\DAT\SHAA\SUM\ASM\TM","\")
 .W "<tr>"
 .W " <td " D STYLE W ">"_$$RKV(ORD)_"</td>"
 .W " <td " D STYLE W ">"_$$RKV(LK)_"</td>"
 .W " <td " D STYLE W ">"_$$RKV(LK1,"H")_"</td>"
 .W " <td align=""center"" " D STYLE W ">"_$$RKV(DAT)_"</td>"
 .W " <td align=""center"" " D STYLE W ">"_$$RKV(SHAA)_"</td>"
 .W " <td dir=""LTR"" align=""right"" " D STYLE W ">"_$$RKV(SUM,"N")_"</td>"
 .S SHUM=SHUM+SUM
 .W " <td " D STYLE W ">"_TM_"</td>"
 .W " <td " D STYLE W ">"_$$RKV(ASM,"H")_"</td>"
 .W " <td><input type=""checkbox"" id=""chk"_I_""" checked=""checked"" onClick=""Sign(this,'"_I_"')"" /></td>"
 .W "</tr>",!
 ;
 W "<tr style=""font-weight:bold"">"
  W "<td colspan=""3"" id=""it"">"_$$^%W1DICT("TOTALORDERS")_" : <span style=""color:black;font-size:"_$$^W3FSZ(12)_""">"_IT_"</span></td>"
  W "<td colspan=""2"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
  W "<td id=""sum"" dir=""LTR"" style=""color:black;font-size:"_$$^W3FSZ(12)_";text-align:right"">"_$$RKV(SHUM,"N")_"</td>"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
 W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
RKV(VL,PR) ;
 I $G(VL)="" Q "&nbsp;"
 I $G(PR)="H" Q $$H2U^%L1FRM(VL)
 I $G(PR)="N" Q $S(VL<0:"<span style=""color:red"">",1:"")_$J(VL,2,2)_$S(VL<0:"</span>",1:"")
 Q VL
 ;
HSBL(LKH) ;--- POISK HAZM I FORM-E HESHB
 N DATF,DF
 S DATF=DAT,DF=$$^%L1DC(DATF,3)
 S ITS=0,SHUM=0
 D GLHB
 D DEFTEMPL
 N N,FLST,HZM,TRH,ZMANK,SHAA,SHULA,ASR
 ;
 D P1HL1,P1HL2,P1HL3,P1HL4
 ;
 I $G(%ARG("VD"))'="HBZ" D
 .S N="" F  S N=$O(@P1HL2@(LKH,N)) Q:N=""  D
 ..I $G(@P1HL2@(LKH,N))'>DF S HZM=N I $$^W4ISORD(HZM) D HSBHZM(LKH,HZM) ;
 .;
 .S N="" F  S N=$O(@P1HL3@(LKH,N)) Q:N=""  D
 ..I $G(@P1HL3@(LKH,N))'>DF D HSBHZM3(LKH,N) ;
 ;
 I $G(%ARG("VD"))="HBZ" D
 .S N="" F  S N=$O(@P1HL4@(LKH,N)) Q:N=""  D
 ..I $G(@P1HL4@(LKH,N))'>DF D HSBHZM4(LKH,N) ;
 Q
 ;
 ;
HSBHZM(LKH,HZM) ;
 ;INP: LKH,HZM, LKHO,FLST
 ;OUT: HZMS,HZMF
 ;-------------------------
 N (JB,%ARG,%REM,LKH,HZM,LKHO,FLST,LKHR,HZMS,HZMF,KAMHZM,IT,ITS,SHUM,W4LHBNEW)
 D P1HL1
 S A=0 D ^W4IN
 ;
 D GA^W4SCREF(HZSCR,$$^W4ORD_"(HZM)") Q:'SHULA
 I $$ITRA^W4HZMST(HZM)>.05!($$ITRA^W4HZMST(HZM)<-.05),'$$^W4CLOSE(HZM) Q
 I '$$^W4CLOSE(HZM) D SETCLOSE^W4HZMST(HZM)
 ;
 ;
 I 'TRH S TRH=$P(ZMANK," "),SHAA=$P(ZMANK,"  ",2)
 N PR0 S PR0=0
 I $G(@$$^W4GL("P1EZLI")@(LKH))=0,$D(^(LKH))=11 S PR0=1
 D
 .N N1 S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"CB","ASR",N1)) Q:N1=""  D
 ..N STAS S STAS=$G(^(N1))
 ..N LKHZ S LKHZ=$P(STAS,"*")
 ..I 'PR0,LKHZ'=LKH Q
 ..I PR0,LKHZ'=LKH,$$LKHR^W4L(LKHZ)'=LKH Q
 ..I $$^W4ISCDLK($G(LKH)),$D(@$$^W4GL("P1HL1")@(LKH,HZM,N1,"HSB")) Q
 ..I $$^W4ISCDLK($G(LKHR)),$D(@$$^W4GL("P1HL1")@(LKHR,HZM,N1,"HSB")) Q
 ..S ASR=$P(STAS,"*",4)
 ..I $P(@$$^W4ORD@(HZM,"CB","ASR",N1),"*",7) D
 ...S HZMLAK=$P(@$$^W4ORD@(HZM,"CB","ASR",N1),"*",7) ; ASM
 ..D TEMPL
 Q
 ;
HSBHZM3(LKH,HZM) ;  ------ P1HL3 -- HAZMANOT MI SNIF AHER
 ;INP: LKH,HZM, LKHO,FLST
 ;OUT: HZMS,HZMF,SHUM
 ;----------------------------
 N (JB,%ARG,%REM,LKH,HZM,LKHO,FLST,LKHR,HZMS,HZMF,KAMHZM,IT,ITS,SHUM)
 D P1HL1,P1HL3
 I $D(@P1HL1@(LKH,HZM,1,"HSB")) Q
 I $$^W4ISCDLK($G(LKHR)),$D(@$$^W4GL("P1HL1")@(LKHR,HZM,1,"HSB")) Q
 Q:'($D(@P1HL3@(LKH,HZM))#2)
 S A=0 D ^W4IN
 N HL3 S HL3=$G(@P1HL3@(LKH,HZM))
 ;
 S ASR=$P(HL3,"*",2)
 S TRH=$P(HL3,"*",3)
 S SHAA=$P(HL3,"*",4)
 S HZMLAK=$P(HL3,"*",5)
 S LKH1=$P(HL3,"*",6)
 ;
 D TEMPL
 ;
 Q
 ;
 ;
HSBHZM4(LKH,HZM) ;  ------ P1HL4 -- HAZMANOT MI SNIF AHER
 ;INP: LKH,HZM, LKHO,FLST
 ;OUT: HZMS,HZMF,SHUM
 ;----------------------------
 N (JB,%ARG,%REM,LKH,HZM,LKHO,FLST,LKHR,HZMS,HZMF,KAMHZM,IT,ITS,SHUM)
 D P1HL1,P1HL4
 I $D(@P1HL1@(LKH,HZM,1,"HSB")) Q
 I $$^W4ISCDLK($G(LKHR)),$D(@$$^W4GL("P1HL1")@(LKHR,HZM,1,"HSB")) Q
 Q:'($D(@P1HL4@(LKH,HZM))#2)
 S A=0 D ^W4IN
 N HL4 S HL4=$G(@P1HL4@(LKH,HZM))
 ;
 S ASR=$P(HL4,"*",2)
 S TRH=$P(HL4,"*",3)
 S SHAA=$P(HL4,"*",4)
 S HZMLAK=$P(HL4,"*",5)
 S LKH1=$P(HL4,"*",6)
 ;
 D TEMPL
 ;
 Q
 ;
 ;-------------------- PERUT HAZMANOT -----------------
TEMPL ; INP: LKH,LKHO,HZM,IT,TRH,ASR,HZMLAK           ;
 ;      OUT: SHUM,IT,HZMS,  ^TEMPL($P,IT)        ;
 ;-----------------------------------------------------
 D DEFTEMPL
 ;
 I HZM'["-" S LKH1="" N NMB,LKH1
 S NMB=LKH
 I $D(@$$^W4ORD@(HZM)) D
 .S NMB=$$NMB^W4HZMST(HZM),LKH1=$$NAME^W4HZMST(HZM)
 I $L(NMB)<4 S LKH1=$$LKH^W4L(LKH)
 I $L(NMB)>3,$G(LKH1)="" S LKH1=$$LKH^W4L(NMB)
 S IT=IT+1
 S @TEMPL@(IT)=$P(HZM,"-",1,2)_"\"_$S($L(NMB)>3:NMB,1:LKH)_"\"_LKH1_"\"_TRH
 S @TEMPL@(IT)=@TEMPL@(IT)_"\"_$$^%L1CLRTM(SHAA)_"\"_ASR_"\"_$G(HZMLAK)_"\"_$G(TM)
 I $$^W4ISORD(HZM) S SHUM=SHUM+ASR
 Q
 ;
 ;
GLHB ;
 S GLHB=$$^W4GL("P1LHB")_"(LKH)"
 Q
P1HL1 ;
 S P1HL1=$$^W4GL("P1HL1")
 Q
P1HL2 ;
 S P1HL2=$$^W4GL("P1HL2")
 Q
P1HL3 ;
 S P1HL3=$$^W4GL("P1HL3")
 Q
P1HL4 ;
 S P1HL4=$$^W4GL("P1HL4")
 Q
DEFTEMPL ;
 S TEMPL=$$^W4MAIN("TEMPL")
 Q
 ;
CRVRM(PRM) ;
 D PUT^%W3DEB("W4LHBCHC-CRVRM","PRM=PRM")
 S HZ=$P(PRM,";")
 S FLAG=$P(PRM,";",2)
 I FLAG S @$$^W4MAIN("VRM")@(HZ)=""
 I 'FLAG K @$$^W4MAIN("VRM")@(HZ)
 Q
 ;
CRALL(TZ) ;
 N FUNC S FUNC=$P(TZ,";",2)
 S TZ=$P(TZ,";")
 N A,I,TEMPL,HZ
 D DEFTEMPL
 ;
 K @$$^W4MAIN("VRM")
 ;
 S @$$^W4MAIN("VRM")=TZ
 I 'FUNC G CRALLE
 F I=1:1 Q:'$D(@TEMPL@(I))  S A=$G(^(I)) D
 .S HZ=$P(A,"\") I HZ<0!(HZ="") Q
 .S @$$^W4MAIN("VRM")@(HZ)=""
CRALLE Q
 ;
STYLE ;
 W " style=""cursor:pointer"" onClick=""ShowOrder('"_ORD_"','ifr','1')"" "
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
