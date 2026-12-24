W4LKWK ; [ 06.04.25 10:15 ] [ 04.04.25 04:04 ] [ 03.04.25 17:09 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I '$$CREATE G FILL
 ;
 D TMPNEW K @TMPNEW
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<p></p>",!
  W "<table dir="""_$$^%W1DIR_""" width=""80%"" border=""0"" cellspacing=""0"" cellpadding=""3"">",!
   W "<tr>"
     W "<td width="""_$S($$1024^W4WDSCR:92,1:94)_"%"" align=""center"" >"
      S DAYS=$G(%ARG("DAYS"))
      I '$$GIMA I DAYS="" S DAYS="1234567"
      D SHOWDAYS(DAYS)
     W "</td>" 
     W "<td>"
      I $G(%ARG("DAYS")) D
      .W $$^%W1DICT("CLEAR")_$$NBSP^%L1FRM(2)
      .W "<input type=""checkbox"" id=""clr"" checked=""checked"" onClick=""ClearV()""></td>"
      I '$G(%ARG("DAYS")) D
       .W "<input type=""button"" value="""_$$^%W1DICT("SHOW")_""" onClick=""Show()""/>"
     W "</td>"
   w "</tr>",!
  W "</table>",! 
  I '$G(%ARG("DAYS")) W "</div>",! Q
  ;
  W "<table id=""Tbl"" dir="""_$$^%W1DIR_""" width=""80%"" border=""1"" cellspacing=""0"" cellpadding=""3"">",!
   W "<tr>",!
    W "<th>"_$$^%W1DICT("CUSTOMNUMBER")_"</th>",!
    W "<th>"_$$^%W1DICT("CUSTOMNAME")_"</th>",!
    W "<th>"_$$^%W1DICT("LASTORD")_"</th>",!
    W "<th>"_$$^%W1DICT("LASTORDTIME")_"</th>",!
    W "<th>"_$$^%W1DICT("NEWORDDATE")_"</th>",!
    W "<th>"_$$^%W1DICT("NEWORDTIME")_"</th>",!
    W "<th>"_$$^%W1DICT("COPY")_"</th>",!
   W "</tr>",!
   ;
   S N="" F  S N=$O(@$$GL@(N)) Q:N=""  D
   .S LASTORD=$$LASTORD(N) Q:'LASTORD
   .N TRH,DT S TRH=$$TRH^W4HZMST(LASTORD) S DT=$$^%L1DC(TRH,8)
   .N SHAA S SHAA=$$SHAA^W4HZMST(LASTORD) I SHAA<$$SHAAZ^W4PRM S DT=DT-1
   .S:'DT DT=7
   .I DAYS,DAYS'[DT Q
   .W "<tr id=""tr"_N_""" >",!
   . W "<td>"_N_"</td>"
   . W "<td>"_$$H2U^%L1FRM($$LKH^W4L(N))_"</td>"
   . W "<td id=""ord"_N_""" style=""cursor:pointer;text-align:center;font-weight:bold"" onClick=""ShowOrd('"_LASTORD_"')"">"_LASTORD_"</td>" 
   . W "<td align=""center"">"_$$LASTTIME(LASTORD)_"</td>"
   . W "<td align=""center"">" D NEWDATE(N,LASTORD) W "</td>"
   . W "<td align=""center"" dir=""LTR"" >" D NEWTIME(N,LASTORD) W "</td>"
   . W "<td align=""center"">" D CHKCOPY(N) W "</td>"  
   .W "</tr>",!
  W "</table>",!
  W "<p>&nbsp;</p>",!  
  D ^W4SBM
 W "</div>",! 
 Q 
 ;
 ;
GL() ;
 Q $$^W4GL("W4LKWEEK")
 ;
LASTORD(LK);
 N ORD,MSD,OK,TRH,DT,SHAA
 S ORD="",MSD=$$MSD,OK=0
 F  S ORD=$O(@$$^W4GL("W4LINKI")@(LK,MSD,ORD),-1) Q:'ORD  I $$TSHL^W4HZMST(ORD)>0 D  Q:OK
 .S TRH=$$TRH^W4HZMST(ORD),DT=$$^%L1DC(TRH,3),SHAA=$$SHAA^W4HZMST(ORD)
 .I SHAA<$$SHAAZ^W4PRM S DT=DT-1
 .I $G(%ARG("DAYS")),%ARG("DAYS")[$$^%L1DC(DT,8) S OK=1
 Q ORD
 ;
LASTTIME(ORD) 
 I $G(ORD)<1 Q "" 
 N TRH S TRH=$$TRH^W4HZMST(ORD)
 N TIME S TIME=TRH_" "_$$SHAA^W4HZMST(ORD)
 S TIME=TIME_" "_$$H2U^%L1FRM($$^%L1DC(TRH,9))
 Q TIME
 ;
 ;
NEWDATE(LK,LASTORD) ;
 I $$FUTURE(LASTORD) W "&nbsp;"  Q
 N TRH S TRH=$S($G(LASTORD)<1:"",1:$$TRH^W4HZMST(LASTORD))
 N DNEW S DNEW=""
 I 'TRH G NEWDATE1
 N NDAY S NDAY=$$^%L1DC(TRH,8)
 N D F D=+$H+1:1:$H+100 Q:$$^%L1DC(D,8)=NDAY
 S DNEW=D
 N DATNEW S DATNEW=$ZD(D,"DD.MM.YY")
NEWDATE1 ;
 W "<select id=""newdat"_LK_""" onChange=""ChangeNewDat('"_LK_"')"" >",!
  F D=+$H+1:1:$H+100 D
  .W "<option value="""_D_""" "
  .I D=DNEW W " selected=""selected"" "
  .W ">"_$ZD(D,"DD.MM.YY")_" "_$$H2U^%L1FRM($$^%L1DC(D,9))_"</option>",!
 W "</select>",! 
 W "&nbsp;<span id=""newday"_LK_""">"_$$H2U^%L1FRM($$^%L1DC(DNEW,9))_"</span>"
 Q
 ;
 ;
NEWTIME(LK,LASTORD) ;
 I $$FUTURE(LASTORD) W "&nbsp;"  Q
 N SHAA S SHAA=$S($G(LASTORD)<1:"",1:$$SHAA^W4HZMST(LASTORD))
 N MIN S MIN=$P(SHAA,":",2)
 ;
 W "<select id=""newshaa"_LK_""">",!
 N I F I=0:1:23 D
 .W "<option "
 .I SHAA'="",+SHAA=I W " selected=""selected"" " 
 .W ">"_$TR($J(I,2)," ",0)_"</option>",!
 W "</select>",! 
 ;
 W "<select id=""newmin"_LK_""">",!
 F I=0:1:59 D
 .W "<option "
 .I MIN'="",+MIN=I W " selected=""selected"" " 
 .W ">"_$TR($J(I,2)," ",0)_"</option>",!
 W "</select>",! 
 ;
 Q
 ;
CHKCOPY(LK) ;
 I $$FUTURE(LASTORD) W "&nbsp;"  Q
 W "<input type=""checkbox"" id=""chk"_LK_""" checked=""checked"" >"
 Q
 ;
MSD() ;
 N MSD S MSD=+$$GETP^%W1PRM("MSD")
 I MSD<1 S MSD=1
 Q MSD
 ;
 ;
TMPNEW ;
 S TMPNEW=$$^W4MAIN("TMPNEW")
 Q
 ;
CREATE() ;
 Q +$G(%ARG("CREATE"))
 ;
FUTURE(LASTORD)
 I $G(LASTORD),$$^%L1DC($$TRH^W4HZMST(LASTORD),3)>+$H Q 1
 Q 0
 ;
 ;
SAVE(PRM) ;
 D TMPNEW
 N RES,HZ S HZ=0
 N LK S LK=$P(PRM,";")
 N LORD S LORD=$P(PRM,";",2) I 'LORD Q "NOTORD"
 N NEWDAT S NEWDAT=$P(PRM,";",3)
 N NEWSHAA S NEWSHAA=$P(PRM,";",4)
 N NEWMIN S NEWMIN=$P(PRM,";",5)
 ;
 I $D(@$$^W4ORD@(LORD))'=11 Q "ORDNOTEXIST"
 ;
 S RES=$$^W4GETHZ(LORD)
 ;
 I RES=1 D
 .D CLEARTMPORD^W4HZBIT
 .D TMPCOPY^W4TMPOP K @TMPCOPY
 .N TMPORD S TMPORD=$$^W4TMPORD
 .N I S I=0
 .D TMP2COPY^W4TMPOP
 .S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N K ^(N)
 .
 .N COPY2NMB S COPY2NMB=$$NMB^W4HZMST(LORD)
 .S N="" F  S N=$O(@TMPCOPY@(N)) Q:N=""  I N D
 ..S @TMPORD@(N)=$G(@TMPCOPY@(N))
 ..D UPDMH^W4MENU(N)
 .
 .K @TMPCOPY
 .N A S A=$G(@$$^W4TMPORD)
 .S $P(A,"~",5)=$ZD(NEWDAT,"DD.MM.YY")
 .S $P(A,"~",6)=$$DOP^%L1FRM(NEWSHAA)_":"_$$DOP^%L1FRM(NEWMIN)
 .I $$GETP^%W1PRM("MLZR") D
 ..S $P(A,"~",18)=$$GETP^%W1PRM("MLZR")
 .S @TMPORD=A
 .
 .S HZ=$$^W4NEWHZ(JB,-1,2)
 .I HZ'<1 S @TMPNEW@(HZ)="" 
 ;
 Q HZ
 ;
 ;
FILL ;
 D TMPNEW
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 S HZ="" F  S HZ=$O(@TMPNEW@(HZ)) Q:HZ=""  D FILLORD(HZ)
 ;
 W "<p>&nbsp;</p>",!
  D ^W4BTN("SUBMIT","SubmitOrds()","GREEN")
 
 W "</div>",!
 Q
 ;
 ;
FILLORD(HZ) ;
 N (JB,%ARG,HZ)
 S TMZ=$$LASTTIME(HZ)
 D KOTHZ
 W "<p></p>",!
 S I=0
 W "<table border=""1"" dir="""_$$^%W1DIR_""" "
  W "cellspacing=""0"" cellpadding=""2"" width=""40%"" "
 W ">",!
  W "<tr>"
   W "<th>"_$$^%W1DICT("ITEMCODE")_"</th>"
   W "<th>"_$$^%W1DICT("ITEMNAME")_"</th>"
   W "<th>"_$$^%W1DICT("PRICE")_"</th>"
   W "<th>"_$$^%W1DICT("QUANTITY")_"</th>"
   ;;W "<th>"_$$^%W1DICT("SUM")_"</th>"
  W "</tr>",!
  ;
  S N="" F  S N=$O(@$$^W4ORD@(HZ,N)) Q:N=""  I N D
  .S A=$G(^(N))
  .S CD=$P(A,"\")
  .S NM=$P(A,"\",3) 
  .S MH=$P(A,"\",4)
  .S QN=$P(A,"\",5)
  .S SUM=$J(QN*MH,2,2)
  .W "<tr>"
  . W "<td>"_CD_"</td>"
  . W "<td>"_$$H2U^%L1FRM(NM)_"</td>"
  . W "<td>"_$J(MH,2,2)_"</td>"
  . W "<td align=""center"" >"
  .  W "<input id=""qn"_HZ_"-"_N_"-"_CD_""" onClick=""this.select()"" "
  .  W "type=""text"" size=""5"" value="""_QN_""" />"
  . W "</td>"
  . ;;W "<td>"_$J(SUM,2,2)_"</td>"
  .W "</tr>",!
 W "</table>",!
 W "<p>&nbsp;</p>",! 
 Q
 ;
 ;
KOTHZ ;
  W "<table dir="""_$$^%W1DIR_""" align=""center"" width=""60%"">",!
  W " <tr>"
   W "<td width=""25%"">"_$$^%W1DICT("TIME")_" "_$$RKV(TMZ)_"</td>"
   W "<td width=""25%"" style=""cursor:pointer"" onClick=""ShowOrd('"_HZ_"')"" >"
    W $$^%W1DICT("ORDER")_" "_$$RKV(HZ)
   W "</td>"
   W "<td>"_$$^%W1DICT("CUSTOMER")_" "_$$RKV($$NMB^W4HZMST(HZ))_" "_$$RKV($$NAME^W4HZMST(HZ),"H")_"</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
RKV(VL,PRM)
 I $G(PRM)="H" S VL=$$H2U^%L1FRM(VL)
 Q "<span style=""font-weight:bold"">"_VL_"</span>"
 ;
UPDATE(PRM) ;
 N (JB,%ARG,PRM)
 S HZ0=""
 F I=1:1:$L(PRM,"~")-1 D
 .S PRMHZ=$P(PRM,"~",I)
 .S PRMHZ1=$P(PRMHZ,"^")
 .S QN=$P(PRMHZ,"^",2)
 .S HZ=$E($P(PRMHZ1,"-"),3,20) Q:'HZ
 .I $$HZM^W4MSD(HZ) Q
 .I $$CLOSE^W4HZMST(HZ) Q
 .S NP=$P(PRMHZ1,"-",2) Q:'NP
 .S CD=$P(PRMHZ1,"-",3)
 .S A=$G(@$$^W4ORD@(HZ,NP))
 .S ^AA("W4LKWK-UPDATE","PRMHZ1")=PRMHZ1
 .S ^AA("W4LKWK-UPDATE","QN")=QN
 .S ^AA("W4LKWK-UPDATE","A")=A
 .I $P(A,"\")'=CD Q
 .S QNO=$P($G(@$$^W4ORD@(HZ,NP)),"\",5)
 .S $P(@$$^W4ORD@(HZ,NP),"\",5)=QN
 .I $D(@$$^W4ORD@(HZ,NP))>9 D
 ..S KF=1
 ..I QNO,QNO'=QN S KF=QN/QNO
 ..S N1="" F  S N1=$O(@$$^W4ORD@(HZ,NP,N1)) Q:N1=""  I N1 D
 ...S A1=$G(^(N1))
 ...S QNOT=$P(A1,"\",3)
 ...S $P(^(N1),"\",3)=$J(QNOT*KF,0,0)
 .
 .I HZ'=HZ0,HZ0 D
 ..D ^W4CALC(HZ)
 .S HZ0=HZ
 Q 1
 ;
SHOWDAYS(DAYS) ;
 I $$GIMA D  Q
 .N DSBL S DSBL=""
 .I DAYS S DSBL="disabled=""disabled"" "
 .W $$^%W1DICT("DAY6")
 .W "<input type=""radio"" name=""days"" "_$S(DAYS=6:"checked=""checked""",1:"")_" "_DSBL_">",!
 .W $$^%W1DICT("DAY7")
 .W "<input type=""radio"" name=""days"" "_$S(DAYS=7:"checked=""checked""",1:"")_" "_DSBL_">",!
 ;
 ;
 N J F J=1:1:7 D
 .W $$^%W1DICT("DAY"_J)
 .W "<input type=""checkbox"" name=""days"" id=""day"_J_""" "
 . I $E(DAYS,J)'=0 W "checked=""checked"" "
 . W "onClick=""ShowDayOrds()"""
 . I $G(%ARG("DAYS")) W " disabled=""disabled"" "
 .W "/>"
 .W $$NBSP^%L1FRM(3)
 Q
 ;
 ;
GIMA() Q $G(@$$^W4PRM@("GIMA"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
