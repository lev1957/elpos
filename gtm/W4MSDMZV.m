W4MSDMZV ; [ 26.02.26 14:00 ] [ 18.02.26 15:32 ] [ 17.02.26 16:47 ] 
 N (JB,%ARG,%REM,MCV)
 ;
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S DT=+$H
 I $P($H,",",2)<(3600*6) S DT=DT-1
 I $G(%ARG("DAT")) S DT=$$^%L1DC(%ARG("DAT"),3)
 S DAT=$ZD(DT,"DD.MM.YY")
 D VRM K @VRM
 ;
 I $G(%ARG("NET"))=2,'$G(%ARG("MSDR")) D  Q
 .W "<p align=""center"">MSDR NOT DEFINED !</p>",!
 I $G(%ARG("NET"))=2,'$G(%ARG("USR")) D  Q
 .W "<p align=""center"">USER NOT DEFINED !</p>",!
 I $G(%ARG("NET"))=2,'$G(%ARG("PSW")) D  Q
 .W "<p align=""center"">PASSWORD NOT DEFINED !</p>",!
 ;
 I $G(%ARG("USR")) D
 .N USR S USR=%ARG("USR")
 .N GL S GL="^|$$^W3MAIN|W4MNLNET"
 .N N S N="" F  S N=$O(@GL@(MSDR,N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..I USR'=$P(A,"\") Q
 ..S PSWM=$P(A,"\",2)
 ..I PSWM'=$G(%ARG("PSW")) Q
 ..S MSDM=$P(A,"\",3) Q:'MSDM
 ..S MMSD(MSDM)=""
 ; 
 I $G(%ARG("USR")),$D(MMSD)<10 D  Q
 .W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 .W "<br><br><br>",!
 .W "<p style=""font-size:"_$$^W3FSZ(16)_""">"_$$^%W1DICT("PSWINVALID")_"</p>",!
 .D BACK 
 .W "</div>",!
 ;
 I $$PAPJ(MSDR) D
 .W "<div dir="""_$$^%W1DIR_""" align=""center"">",! 
 .W "<table width=""80%"" style=""color:brown;text-align:center"" dir="""_$$^%W1DIR_""">",!
 . W "<tr>",!
 .  W "<td>"
 .   W $$^%W1DICT("GENERALSTATUS")
 .   W "<input type=""radio"" name=""tbsug"" onClick=""TbSug()"" "_$S($G(%ARG("TBSUG"))<2:"checked=""checked"" ",1:"")_" >"
 .  W "</td>"
 .  W "<td>"
 .  W $$^%W1DICT("MKLINESTATUS")
 .  W "<input type=""radio"" name=""tbsug"" onClick=""TbSug()"" "_$S($G(%ARG("TBSUG"))=2:"checked=""checked"" ",1:"")_" >"
 .  W "</td>"
 .  W "<td>"
 .   W $$^%W1DICT("DELIVERYSTATUS")
 .   W "<input type=""radio"" name=""tbsug"" onClick=""TbSug()"" "_$S($G(%ARG("TBSUG"))=3:"checked=""checked"" ",1:"")_" >"
 .  W "</td>"
 .  W "<td>"
 .   W $$^%W1DICT("TIMEAVRGPREP")
 .   W "<input type=""radio"" name=""tbsug"" onClick=""TbSug()"" "_$S($G(%ARG("TBSUG"))=4:"checked=""checked"" ",1:"")_" >"
 .  W "</td>"
 .  W "<td>"
 .   W $$^%W1DICT("SUPPLIEDTIME")
 .   W "<input type=""radio"" name=""tbsug"" onClick=""TbSug()"" "_$S($G(%ARG("TBSUG"))=5:"checked=""checked"" ",1:"")_" >"
 .  W "</td>"
 .  W "<td>"
 .   W $$^%W1DICT("HOURSTATE")
 .   W "<input type=""radio"" name=""tbsug"" onClick=""TbSug()"" "_$S($G(%ARG("TBSUG"))=6:"checked=""checked"" ",1:"")_" >"
 .  W "</td>"
 . W "</tr>",!  
 .W "</table>",!
 .W "</div>",!
 .W "<p></p>",!
 ;
 I $G(%ARG("TBSUG"))=2 D ^W4MKLINE Q
 I $G(%ARG("TBSUG"))=3 D ^W4MSLMZV Q
 I $G(%ARG("TBSUG"))=4 D ^W4PREPNT Q
 I $G(%ARG("TBSUG"))=5 D ^W4TMSPNT Q
 ;
 F I=1:1 S T=$T(CV+I) Q:T["Q  ;"  D
 .S MCV(I)=$P(T,";",2)
 ;
 S TOT=0,QND=0
 K MST
 S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q:MSD=""  D
 .I '$$US(MSD) Q
 .K MT
 .D GET^W4MZVM(MSD,DT)
 .S QND=QND+$G(QNORD("D"))
 .S TOT=TOT+$$SUM
 .M MST(MSD)=MT
 ;
 D
 .N MST1,N,N1
 .S N="" F  S N=$O(MST(N)) Q:N=""  D
 ..S N1="" F  S N1=$O(MST(N,N1)) Q:N1=""  D
 ...M MST1(N1,N)=MST(N,N1)
 .K MST M MST=MST1 K MST1
 ;
 ;;M ^AA("W4MSDMZV","MST")=MST
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  W "<span style=""font-size:"_$$^W3FSZ(16)_""" >"
   W $$^%W1DICT("RESTSSTATUS",DAT)
  W "</span>",!
  W "<br>"
  W "<span style=""font-size:"_$$^W3FSZ(11)_""" >"
   W $$^%W1DICT("SHOWTIME",$ZD($H,"DD.MM.YY")_"<>"_$ZD($H,"24:60"))
  W "</span>",!
 W "<br><br>",!
 ;
 D TBMAM
 W "<p></p>",!
 D TBLPRM
 W "<br>"
 ;
 D SORT
 W "<p></p>",!
 ;
 W " <table border=""1"" cellpadding=""5"" cellspacing=""0"" >"
 W "<tr>"
  W "<th>"_$$^%W1DICT("RESTNAME")_"</th>"
  W "<th>"_$$^%W1DICT("ORDERQN")_"</th>"
  W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
  W "<th>"_$$^%W1DICT("AVRGORD")_"</th>"
  W "<th>%</th>"
  ;
 W "</tr>",!
 ;
 I $G(%ARG("TBSUG"))=6 G TBHOUR; ------------------------------------ !!!
 ;
 S K=0
 S (SQN,STOT,SQNHZ1,SQNHZ2,SQNHZ3,SQNRDY)=0
 N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q:MSD=""  D
 .I '$$US(MSD) Q
 .S K=K+1
 .S FDB=$G(^[$$^W3MAIN]W4MSDMZV(MSD,DT)) D
 ..D GET^W4MZVM(MSD,DT)
 ..S QN=$$QNORD
 ..S SUM=$J($$SUM,2,2)
 ..S AVRG="" I QN S AVRG=$J(SUM/QN,2,2)
 ..I $G(%ARG("SORT"))<2 S IND=MSD
 ..I $G(%ARG("SORT"))=2 S IND=$J(QN*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=3 S IND=$J(SUM*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=4 S IND=$J(AVRG*100,7)_$J(MSD,7)
 ..
 ..I $G(%ARG("SORT"))=5 S IND=$J(QNHZ1*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=6 S IND=$J(QNHZ2*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=7 S IND=$J(QNHZ3*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=8 S IND=$J((QNHZ1+QNHZ2+QNHZ3)*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=9 S IND=$J(QNRDY*100,7)_$J(MSD,7)
 ..
 ..S @TMP@(IND)=MSD_"\"_QN_"\"_SUM_"\"_AVRG_"\"_FDB
 ;
 D BODY
 ;
 W "</table>",!
 ;
 W "<br><br>",!
 D ^W4BTN("GRAPH","Graph('"_DAT_"')")
 I $G(%ARG("USR")) W $$NBSP^%L1FRM(5) D BACK Q
 ;
 W "</div>",!
 Q
 ;
 ;
TBLPRM ;
 W "<table id=""TblPrm"" >"
  I $G(%ARG("TBSUG"))'=6 D
  .W "<tr>"
  . W "<td>"_$$^%W1DICT("OPENORDERS")_"</td>"
  . W "<td>"
  .  W "<input type=""checkbox"" id=""open"" "_$S($G(%ARG("OPEN")):" checked=""checked"" ",1:"")_""" "
  .   W " onClick=""ReView('open','OPEN')"" "
  .  W "/>"
  . W "</td>"
  . ;
  . W "<td>"_$$^%W1DICT("CLOSEDORDERS")_"</td>"
  . W "<td>"
  .  W "<input type=""checkbox"" id=""closed"" "_$S($G(%ARG("CLOSE")):" checked=""checked""",1:"")_""" "
  .   W " onClick=""ReView('closed','CLOSE')"" "
  .  W " />"
  . W "</td>"
  .W "</tr>",!
  ;
  I QND D
  .W "<tr>"
  . W "<td>"_$$^%W1DICT("RESTAURANT")_"</td>"
  . W "<td>"
  .  W "<input type=""checkbox"" id=""prmsd"" "_$S($G(%ARG("PRMSD")):" checked=""checked""",1:"")_""" "
  .   W " onClick=""ReView('prmsd','PRMSD')"" "
  .  W " />"
  . W "</td>"
  . ;
  . W "<td>"_$$^%W1DICT("DELIVERY")_"</td>"
  . W "<td>"
  .  W "<input type=""checkbox"" id=""prmsl"" "_$S($G(%ARG("PRMSL")):" checked=""checked""",1:"")_""" "
  .   W " onClick=""ReView('prmsl','PRMSL')"" "
  .  W " />"
  . W "</td>"
  .W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
TRSP ;
 W "<tr>"
  W "<td>&nbsp;</td><td>&nbsp;</td>"
 W "</tr>",!
 Q
 ;
SUMA(FDB) ;
 Q ($P(FDB,"~",6)+$P(FDB,"~",16))
 ;
INIT ;
 D PUT^%W1PRM("SMALL",1)
 I $G(%ARG("NOSMALL")) D PUT^%W1PRM("SMALL",0)
 D ^W4BGBODY
 I $G(%ARG("SIMUL"))'="" D PUT^%W1PRM("SIMUL",%ARG("SIMUL"))
 Q
 ;
QNORD(STAM) ;
 N QN S QN=0
 I $$PRMSL,$$OPEN S QN=QN+QNORD("D")
 I $$PRMSD,$$OPEN S QN=QN+QNORD("R")
 I $$PRMSL,$$CLOSE S QN=QN+QNORDS("D")
 I $$PRMSD,$$CLOSE S QN=QN+QNORDS("R")
 Q QN
 ;
LMAM()
 Q $G(%ARG("LMAM"))
 ;
SUM(STAM) ;
 N SUM S SUM=0
 N AHMAM S AHMAM=^|$$^W3MAIN|P1PRM("MAM")
 ;;S ^AA("W4MSDMZV","AHMAM")=AHMAM
 I $$PRMSL,$$OPEN S SUM=SUM+$S($$LMAM:SSUM("D")*100/(100+AHMAM),1:SSUM("D"))
 I $$PRMSD,$$OPEN S SUM=SUM+$S($$LMAM:SSUM("R")*100/(100+AHMAM),1:SSUM("R"))
 I $$PRMSL,$$CLOSE S SUM=SUM+$S($$LMAM:SSUMS("D")*100/(100+AHMAM),1:SSUMS("D"))
 I $$PRMSD,$$CLOSE S SUM=SUM+$S($$LMAM:SSUMS("R")*100/(100+AHMAM),1:SSUMS("R"))
 Q SUM
 ;
PRMSL(STAM) ;
 Q $G(%ARG("PRMSL"))
 ;
PRMSD(STAM) ;
 Q $G(%ARG("PRMSD"))
 ;
OPEN(STAM) ;
 Q $G(%ARG("OPEN"))
 ;
CLOSE(STAM) ;
 Q $G(%ARG("CLOSE"))
 ;
CV ; 
 ;rgba(255, 0, 0,;
 ;rgba(0, 0, 255,;
 ;rgba(0, 255, 0,;
 ;rgba(255, 255, 0,;
 ;rgba(0, 255, 255,;
 ;rgba(255, 0, 255,;
 ;rgba(255, 106, 0,;
 ;rgba(47, 106, 0,;
 ;rgba(128, 128, 128,;
 ;rgba(192, 192, 192,;
 ;rgba(0, 0, 0,;
 Q  ;
 ;
VRM ; 
 S VRM=$$^W4MAIN("VRM")
 Q 
 ;
TBMAM ;
 W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("AFTERTAX")_"&nbsp;&nbsp;"
    W "<input type=""radio"" name=""mam"" "_$S('$$LMAM:"checked=""checked"" ",1:"")_" onClick=""ClickMam('0')"" >"
   W "</td>"
   W "<td>"
    W $$^%W1DICT("BEFORETAX")_"&nbsp;&nbsp;"
    W "<input type=""radio"" name=""mam"" "_$S($$LMAM:"checked=""checked"" ",1:"")_" onClick=""ClickMam('1')"" >"
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
SORT ; 
 W $$^%W1DICT("SORT")_"&nbsp;"
 W "<select id=""sort"" onChange=""Sort()"" >",! 
  W "<option value=""1"" "_$$SELECTED(1)_">"_$$^%W1DICT("SNIFNUMBER")_"</option>",!
  W "<option value=""2"" "_$$SELECTED(2)_">"_$$^%W1DICT("ORDQN")_"</option>",!
  W "<option value=""3"" "_$$SELECTED(3)_">"_$$^%W1DICT("SUM")_"</option>",!
  W "<option value=""4"" "_$$SELECTED(4)_">"_$$^%W1DICT("AVRGORD")_"</option>",!
  ;
 W "</select>",!
 Q 
 ;
SELECTED(SORT) ; 
 I SORT=1,$G(%ARG("SORT"))<2 Q "selected=""selected"" " 
 I SORT>1,$G(%ARG("SORT"))=SORT Q "selected=""selected"" " 
 Q ""
 ;
US(MSD) ;
 N OK S OK=1
 I $D(MMSD)>9,$G(MSD),'$D(MMSD(MSD)) S OK=0
 Q OK 
 ;
BACK ; 
 D ^W4BTN("BACK","parent.location.reload()","red")
 Q
 ;
PAPJ(MSDR) ; 
 I MSDR=10222 Q 1 
 Q 0 
 ;
 ; 
BODY ; 
 N INV,IND,K,MSD,FDB,QN,SUM,AVRG,NAME,AHUZ,DAT
 S INV=1 I $G(%ARG("SORT"))>1 S INV=-1
 S K=0
 ;
 ;;I $G(SHAA)'="" S ^AA("W4MSDMZV-BODY",SHAA,"TOT")=$G(TOT)
 S IND="" F  S IND=$O(@TMP@(IND),INV) Q:IND=""  D
 .S K=K+1
 .S FDB=$G(@TMP@(IND))
 .;;I $G(SHAA) D
 ..S ^AA("W4MSDMZV-BODY",SHAA,IND,"FDB")=FDB
 .S MSD=$P(FDB,"\") Q:MSD=""
 .S QN=$P(FDB,"\",2)
 .S SUM=$P(FDB,"\",3)
 .S AVRG=$P(FDB,"\",4)
 .S FDB=$P(FDB,"\",5,255)
 .S NAME=$$MSD^W3R(MSD)
 .S AHUZ="&nbsp;"
 .I TOT S AHUZ=$J(SUM*100/TOT,2,2)_"%"
 .S DAT=$ZD(DT,"DD.MM.YY")
 .
 .N QNO S QNO=QN ;;$$QNORD 
 .S SQN=SQN+QNO
 .S STOT=STOT+SUM
 .S ^[$$^W3MAIN]AA("MSDMZV",MSD)=SUM_"\"_STOT
 .
 .D
 ..I '$G(SHAA) D PCPROST Q
 ..I $G(LSHAA)'="",+SHAA=+LSHAA D PCPROST Q
 ..I $G(%ARG("OPNSHAA"))'="",+SHAA=+%ARG("OPNSHAA") D PCPROST Q
 .
 .S @VRM@(MSD)=NAME
 .S @VRM@(MSD,"VL")=SUM
 .S @VRM@(MSD,"CV")=$G(MCV(K))
 ;
 W "<tr style=""background-color:lightyellow;font-weight:bold"">"
  W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
  W "<td>"_SQN_"</td>"
  W "<td>"_$J(STOT,2,2)_"</td>"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
  ;
 W "</tr>"
 Q
 ;
 ;
TBHOUR ; 
 N SHAA,MSD,K,QN,SUM
 S K=0
 N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 S (SSQN,SSTOT)=0
 K QN,SUM,LSHAA
 N SHAA S SHAA="" F  S SHAA=$O(MST(SHAA)) Q:SHAA=""  D
 .S LSHAA=SHAA
 .S MSD="" F  S MSD=$O(MST(SHAA,MSD)) Q:MSD=""  D
 ..S K=K+1
 ..D
 ...I $$PRMSD D
 ....S QN(SHAA)=$G(QN(SHAA))+$G(MST(SHAA,MSD,"QR"))
 ....S SUM(SHAA)=$G(SUM(SHAA))+$G(MST(SHAA,MSD,"SR"))
 ....S QN(SHAA,MSD)=$G(QN(SHAA,MSD))+$G(MST(SHAA,MSD,"QR"))
 ....S SUM(SHAA,MSD)=$G(SUM(SHAA,MSD))+$G(MST(SHAA,MSD,"SR"))
 ...
 ...I $$PRMSL D
 ....S QN(SHAA)=$G(QN(SHAA))+$G(MST(SHAA,MSD,"QD"))
 ....S SUM(SHAA)=$G(SUM(SHAA))+$G(MST(SHAA,MSD,"SD"))
 ....S QN(SHAA,MSD)=$G(QN(SHAA,MSD))+$G(MST(SHAA,MSD,"QD"))
 ....S SUM(SHAA,MSD)=$G(SUM(SHAA,MSD))+$G(MST(SHAA,MSD,"SD"))
 ;
 ;;M ^AA("W4MSDMZV-TBHOUR","MST")=MST
 ;
 N SHAA S SHAA="" F  S SHAA=$O(MST(SHAA)) Q:SHAA=""  D
 .W "<tr>"
 . W "<td colspan=""5"" onClick=""ClickShaa('"_SHAA_"')"" style=""cursor:pointer;text-align:center;background-color:brown;color:yellow;font-size:"_$$^W3FSZ(12)_""" >"  
 .  W SHAA_" - "_(SHAA+1)
 . W "</td>" 
 .W "</tr>",!
 .
 .S MSD="" F  S MSD=$O(MST(SHAA,MSD)) Q:MSD=""  D
 ..S K=K+1
 ..N Q,S S Q=$G(QN(SHAA,MSD)),S=$G(SUM(SHAA,MSD))
 ..N AVRG S AVRG="" I Q S AVRG=$J(S/Q,2,2)
 ..D
 ...I $G(%ARG("SORT"))=2 S IND=$J(Q*100,7)_$J(MSD,7) Q
 ...I $G(%ARG("SORT"))=3 S IND=$J(S*100,7)_$J(MSD,7) Q
 ...I $G(%ARG("SORT"))=4 S IND=$J(AVRG*100,7)_$J(MSD,7) Q
 ...S IND=MSD
 ..
 ..S @TMP@(IND)=MSD_"\"_Q_"\"_S_"\"_AVRG
 .
 .S (SQN,STOT)=0 
 .N TOT S TOT=$G(SUM(SHAA))
 .I $G(%ARG("OPN"))
 .D BODY
 .K @TMP
 .S SSQN=SSQN+SQN,SSTOT=SSTOT+STOT
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"">"
  W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
  W "<td>"_SSQN_"</td>"
  W "<td>"_$J(SSTOT,2,2)_"</td>"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
 W "</tr>"
 W "</table>",!
 Q 
 ;
PCPROST ; 
 W "<tr id=""tr"_MSD_""" style=""cursor:pointer"" onClick=""ShowMsd('"_MSD_"','"_DAT_"')"">"
  W "<td id=""name"_MSD_""" >"
   W $$H2U^%L1FRM(NAME)
  W "</td>"
  W "<td>"_QNO_"</td>"
  W "<td>"_$J(SUM,2,2)_"</td>"
  W "<td>"_$S(QNO:$J(SUM/QNO,2,2),1:"&nbsp;")_"</td>"
  W "<td>"_AHUZ_"</td>"
 W "</tr>",! 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
