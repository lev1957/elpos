W4MSLMZV ; [ 16.01.25 18:37 ] [ 09.06.24 13:33 ] [ 07.06.24 02:05 ] 
 N (JB,%ARG,%REM,MSDR,DT,DAT,VRM)
 G BG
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
BG ;
 S TOT=0,QND=0
 S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q:MSD=""  D
 .I '$$US(MSD) Q
 .D GET^W4MZVM(MSD,DT)
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  W "<span style=""font-size:"_$$^W3FSZ(16)_""" >"
   W $$^%W1DICT("DELIVERYSTATUS",DAT)
  W "</span>",!
  W "<br>"
  W "<span style=""font-size:"_$$^W3FSZ(11)_""" >"
   W $$^%W1DICT("SHOWTIME",$ZD($H,"DD.MM.YY")_"<>"_$ZD($H,"24:60"))
  W "</span>",!
 W "<br><br>",!
 ;
 ;;D TBMAM
 ;;W "<p></p>",!
 ;;D TBLPRM
 ;;W "<br>"
 ;
 D SORT
 W "<p></p>",!
 ;
 W " <table border=""1"" cellpadding=""5"" cellspacing=""0"" >"
 W "<tr>"
  W "<th>"_$$^%W1DICT("RESTNAME")_"</th>"
  W "<th>"_$$^%W1DICT("UNTILMIN",20)_"</th>"
  W "<th>"_$$^%W1DICT("UNTILMIN",30)_"</th>"
  W "<th>"_$$^%W1DICT("UNTILMIN",60)_"</th>"
  W "<th>"_$$^%W1DICT("OVERMIN",60)_"</th>"
  W "<th>"_$$^%W1DICT("OPENORDERS")_"</th>"
  W "<th>"_$$^%W1DICT("SENDEDORDS")_"</th>"
  W "<th>"_$$^%W1DICT("COURIERS")_"</th>"
 W "</tr>",!
 ;
 S K=0
 S (SQNHZ1M,SQNHZ2M,SQNHZ3M,SQNHZ4M,SQNSEND,SSHL)=0
 N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q:MSD=""  D
 .I '$$US(MSD) Q
 .S K=K+1
 .S FDB=$G(^[$$^W3MAIN]W4MSDMZV(MSD,DT)) D
 ..D GET^W4MZVM(MSD,DT)
 ..S IND=MSD
 ..I $G(%ARG("SORT"))=2 S IND=$J(QNHZ1M*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=3 S IND=$J(QNHZ2M*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=4 S IND=$J(QNHZ3M*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=5 S IND=$J(QNHZ4M*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=6 S IND=$J((QNHZ1M+QNHZ2M+QNHZ3M+QNHZ4M)*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=7 S IND=$J(QNSEND*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=8 S IND=$J(SHL*100,7)_$J(MSD,7)
 ..
 ..S @TMP@(IND)=MSD_"\"_FDB
 ;
 S INV=1 I $G(%ARG("SORT"))>1 S INV=-1
 S IND="" F  S IND=$O(@TMP@(IND),INV) Q:IND=""  D
 .S K=K+1
 .S FDB=$G(@TMP@(IND))
 .S MSD=$P(FDB,"\")
 .S NAME=$$MSD^W3R(MSD)
 .S DAT=$ZD(DT,"DD.MM.YY")
 .
 .W "<tr id=""tr"_MSD_""" style=""cursor:pointer"" onClick=""ShowMsd('"_MSD_"','"_DAT_"')"">"
 . W "<td id=""name"_MSD_""" >"
 .  W $$H2U^%L1FRM(NAME)
 . W "</td>"
 . S QNHZ1M=$P(FDB,"~",31)
 . S QNHZ2M=$P(FDB,"~",32)
 . S QNHZ3M=$P(FDB,"~",33)
 . S QNHZ4M=$P(FDB,"~",34)
 . S QNSEND=$P(FDB,"~",36)
 . S SHL=$P(FDB,"~",37)
 . S SQNHZ1M=SQNHZ1M+QNHZ1M
 . S SQNHZ2M=SQNHZ2M+QNHZ2M
 . S SQNHZ3M=SQNHZ3M+QNHZ3M
 . S SQNHZ4M=SQNHZ4M+QNHZ4M
 . S SQ=QNHZ1M+QNHZ2M+QNHZ3M+QNHZ4M
 . S SQNSEND=SQNSEND+QNSEND
 . S SSHL=SSHL+SHL
 .
 . W "<td >"_QNHZ1M_"</td>"
 . W "<td >"_QNHZ2M_"</td>"
 . W "<td >"_QNHZ3M_"</td>"
 . W "<td "_$S(QNHZ4M:"style=""color:yellow;background-color:red;text-align:center""",1:"")_">"_QNHZ4M_"</td>"
 . I 'SQ S SQ=""
 . W "<td >"_SQ_"</td>"
 . W "<td >"_QNSEND_"</td>"
 . W "<td >"_SHL_"</td>"
 .
 . S @VRM@(MSD)=NAME
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"">"
  W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
  W "<td>"_SQNHZ1M_"</td>"
  W "<td>"_SQNHZ2M_"</td>"
  W "<td>"_SQNHZ3M_"</td>"
  W "<td>"_SQNHZ4M_"</td>"
  W "<td>"_(SQNHZ1M+SQNHZ2M+SQNHZ3M+SQNHZ4M)_"</td>"
  W "<td>"_SQNSEND_"</td>"
  W "<td>"_SSHL_"</td>"
 W "</tr>"
 ;
 W "</table>",!
 ;
 W "<br><br>",!
 I $G(%ARG("USR")) W $$NBSP^%L1FRM(5) D BACK Q
 ;
 W "</div>",!
 Q
 ;
 ;
TRSP ;
 W "<tr>"
  W "<td>&nbsp;</td><td>&nbsp;</td>"
 W "</tr>",!
 Q
 ;
 ;
INIT ;
 D PUT^%W1PRM("SMALL",1)
 I $G(%ARG("NOSMALL")) D PUT^%W1PRM("SMALL",0)
 D ^W4BGBODY
 I $G(%ARG("SIMUL"))'="" D PUT^%W1PRM("SIMUL",%ARG("SIMUL"))
 Q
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
SORT ; 
 W $$^%W1DICT("SORT")_"&nbsp;"
 W "<select id=""sort"" onChange=""Sort()"" >",! 
  W "<option value=""1"" "_$$SELECTED(1)_">"_$$^%W1DICT("SNIFNUMBER")_"</option>",!
  W "<option value=""2"" "_$$SELECTED(2)_">"_$$^%W1DICT("UNTILMIN",20)_"</option>",!
  W "<option value=""3"" "_$$SELECTED(3)_">"_$$^%W1DICT("UNTILMIN",30)_"</option>",!
  W "<option value=""4"" "_$$SELECTED(4)_">"_$$^%W1DICT("UNTILMIN",60)_"</option>",!
  W "<option value=""5"" "_$$SELECTED(5)_">"_$$^%W1DICT("OVERMIN",60)_"</option>",!
  W "<option value=""6"" "_$$SELECTED(6)_">"_$$^%W1DICT("OPENORDERS")_"</option>",!
  W "<option value=""7"" "_$$SELECTED(7)_">"_$$^%W1DICT("SENDEDORDS")_"</option>",!
  W "<option value=""8"" "_$$SELECTED(8)_">"_$$^%W1DICT("COURIERS")_"</option>",!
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
