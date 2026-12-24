W4QUE ; [ 06.08.26 13:47 ] [ 06.08.25 08:36 ] [ 27.05.25 13:26 ] 
 N (JB,%ARG,%REM)
 S DZ=$$^W4DZ
 S VRM=$$^W4MAIN("VRM") K @VRM
 ;
 W "<p>&nbsp;</p>",! 
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style="""_$$FONTFM^W3CSS_""">",!
  ;
  I $$QUESMS D
  . W "<button style=""font-size:"_$$^W3FSZ(20)_";color:red;font-weight:bold;padding:8px"" "
  .  W $$^W4TOUCH_"="_$S($$AGAIN:"Back2Normal()",1:"SendAgain()")
  . W ">"
  .  W $$^%W1DICT($S($$AGAIN:"BACK2NORMAL",1:"SENDAGAIN"))
  . W "</button>",! 
  . W $$NBSP^%L1FRM(10)
  . W "<button style=""font-size:"_$$^W3FSZ(20)_";color:green;font-weight:bold;padding:8px"" "
  .  W $$^W4TOUCH_"=ShowTel('"_$$SHOWTEL_"')"
  . W ">"
  .  W $$^%W1DICT($S($$SHOWTEL:"HIDETEL",1:"SHOWTEL"))
  . W "</button>",! 
  . W "<p>&nbsp;</p>",!
  ;
  I $$AGAIN D SENDAGAIN W "</div>",! Q
  ;
  S WD=60 I $$^W4TABLET S WD=80
  W "<table id=""TblQue"" border=""0"" width="""_WD_"%"" cellpadding=""10"" cellspacing=""0"" "
   W " style=""text-align:center;font-size:"_$$^W3FSZ(22)_";background-color:white;"_$$FONTFM^W3CSS_""" "
  W ">",!
  S SP=2
  W "<tr>"
   W "<th>"_$$^%W1DICT("ORDER")_"<br>ORDER </th>"
   W "<th>"_$$^%W1DICT("TIME")_"<br>TIME</th>"
   ;
   I $$QUESMS D
   .W "<th>"_$$^%W1DICT("NAME")_"<br>NAME</th>"
   ;
   W "<th>"_$$^%W1DICT("STATUS")_"<br>STATUS</th>"
  W "</tr>",!
  ;
  S N="" F  S N=$O(@$$^W4REF@(DZ,N)) Q:N=""  S MSPYOM=$G(^(N))  I MSPYOM D
  .I $G(@$$^W4GL("W4ORDRDY")@(DZ,MSPYOM)) Q
  .I $$DEL^W4DEL(N) Q
  .I $$QUESMS,$$NOQUE(N) Q
  .W "<tr id=""tr"_MSPYOM_""" "
  .I $$NOQUE(N) W " style=""background-color:red;color:yellow"" "
  .W ">"
  . W "<td width=""30%"" style=""cursor:pointer;font-weight:bold;font-size:"_$$^W3FSZ(20)
  . I $$GETP^%W1PRM("QUEORD"),N=$$GETP^%W1PRM("QUEORD") D
  . .W ";border:2px solid brown"
  . W """ "
  . W $$^W4TOUCH_"=""ShowOrd('"_N_"')"" "
  . W ">"
  . N HZMLAK S HZMLAK=$$HZMLAKNOM^W4HZMST(N)
  . I '$$TAIMAN^W4PRM!'HZMLAK W MSPYOM
  . I $$TAIMAN^W4PRM,HZMLAK D
  ..N KSKN S KSKN=$E(HZMLAK,$L(HZMLAK)-2,$L(HZMLAK))
  ..W " <span style=""color:"_$S($$NOQUE(N):"yellow",1:"green")_";font-size:"_$$^W3FSZ(24)_""" >"_KSKN_" "_$$^%W1DICT("KIOSK")_"</span>"
  . W "</td>",!
  . 
  . S HD=$G(@$$^W4ORD@(N))
  . S DATCB=$$DATCB^W4HZMST(N) 
  . S SHAA=$P(DATCB,"  ",2)
  . W "<td style=""color:black;font-size:"_$$^W3FSZ(16)_""" >"_SHAA_"</td>",!
  .
  .I $$QUESMS D
  ..W "<td>"
  .. W $$H2U^%L1FRM($$MAZMIN^W4HZMST(N)) 
  .. I $$SHOWTEL D SHOWORDTEL(N)
  ..W "</td>",!
  .
  . W "<td>"
  .  I $$QUESMS D
  .  .D BTN(N,MSPYOM,1)
  .  .W $$NBSP^%L1FRM(2)
  .  D BTN(N,MSPYOM,0)
  . W "</td>",!
  .W "</tr>",! 
  .S @VRM@(MSPYOM)=""
  W "</table>",!
 W "</div>",!
 Q
 ;
SETREADY(PRM) ;
 N DZ,MSPYOM,PELE,ORD,AGAIN
 S DZ=$P(PRM,";") 
 S MSPYOM=$P(PRM,";",2)
 S PELE=$P(PRM,";",3)
 S ORD=$P(PRM,";",4)
 S AGAIN=$P(PRM,";",5)
 I 'DZ Q "NODZ"
 I 'MSPYOM Q "NOMSPYOM"
 S @$$^W4GL("W4ORDRDY")@(DZ,MSPYOM)=$H_"\"_PELE_"\"_ORD_"\"_AGAIN
 I '$$WRONGPELE(PELE) D SNDSMS(PELE)
 Q 1
 ;
RDYLIST() ;
 N DZ,FL S DZ=$$^W4DZ 
 N VRM S VRM=$$^W4MAIN("VRM")
 N ST S ST=""
 N N S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .I $D(@$$^W4GL("W4ORDRDY")@(DZ,N)) S ST=ST_N_";"
 Q ST 
 ;
NOQUE(ORD) ;
 N OK S OK=1
 I $G(@$$^W4PRM@("RTSRSMS")) D  Q OK  ; -- ROTISARY
 .I $$HZM^W4MSL(ORD),$$MKRDLV^W4HZMST(ORD)=76!($$MKRDLV^W4HZMST(ORD)=77) S OK=0 Q
 .I $$HZM^W4MSD(ORD) S OK=0 Q
 ;
 N CD,N,ST S N="" F  S N=$O(@$$^W4ORD@(ORD,N)) Q:N=""  I N D  Q:'OK
 .S ST=$G(^(N)) 
 .S CD=$P(ST,"\")
 .I '$$QUESMS,CD,'$G(@$$^W4GL("W4NOQUE")@(CD)) S OK=0 
 .I $$QUESMS,CD,$$PRINTIG^W4DEFPRN(CD) S OK=0
ENOQUE Q OK
 ;
 ;
BTN(ORD,MSPYOM,SMS) ;
 N PELE,TX
 S SMS=+$G(SMS)
 S PELE=$$PELE(ORD)
 ;
 I '$G(SMS),$L(PELE)>9 S PELE="!"_PELE
 ;
 W "<button id=""btn"_MSPYOM_"_"_SMS_""" "
    W "style="""
    I '$G(SMS) W "color:darkgreen;"
    I $G(SMS) D
    .I '$$WRONGPELE(PELE) D
    .. W "background-color:darkgreen;color:white;font-weight:bold;" Q
    .W "color:lightgrey;font-weight:bold;" Q
     ;
    W "font-size:"_$$^W3FSZ(18)_";padding:8px"" "
    I $G(SMS),$$WRONGPELE(PELE) W "disabled=""disabled"" "
    W $$^W4TOUCH_"=""ClickReady('"_MSPYOM_"','"_DZ_"','"_PELE_"','"_ORD_"')"" "
   W ">" 
     S TX="NEXT" 
     I SMS S TX="SMS"
     W $$^%W1DICT(TX)
 W "</button>",!
 Q
 ;
 ;
QUESMS(STAM) ; 
 I $G(%ARG("QUESMS")) Q 1
 I $$QUESMS^W4PRM Q 1
 Q 0
 ;
WRONGPELE(PELE) 
 S PELE=$TR(PELE," -",PELE) 
 I $L(PELE)<10 Q 1
 I $TR(PELE,"+","")'?1N.N Q 1 
 I $E(PELE,1,4)'="+972",$E(PELE,1,2)'="05" Q 1
 Q 0 
 ;
SNDSMS(PELE) ; 
 N TXT,PRM
 S TXT=$G(@$$^W4PRM@("SMSCONT"))Q:TXT=""
 S TO=PELE
 S PRM=""
 D SNDSMS^W4SNDSMS(TO,TXT,PRM) ;
 Q 
 ;
 ;
SENDAGAIN ; 
 N (JB,%ARG,%REM)
  W "<table id=""TblAgain"" border=""0"" width=""60%"" cellpadding=""10"" cellspacing=""0"" "
   W " style=""text-align:center;font-size:"_$$^W3FSZ(22)_";background-color:white;"_$$FONTFM^W3CSS_""" "
  W ">",!
  W "<tr>"
   W "<th>"_$$^%W1DICT("ORDER")_"<br>ORDER </th>"
   W "<th>"_$$^%W1DICT("TIME")_"<br>TIME</th>"
   W "<th>"_$$^%W1DICT("NAME")_"<br>NAME</th>"
   W "<th>"_$$^%W1DICT("STATUS")_"<br>STATUS</th>"
  W "</tr>",!
  ;
  S DZ=$$^W4DZ
  S GL=$$^W4GL("W4ORDRDY")_"("_DZ_")"
  S SMS=1
  ;
  S N="" F  S N=$O(@GL@(N)) Q:N=""  D
  .S A=$G(^(N)) S PELE=$P(A,"\",2) Q:PELE=""  Q:$E(PELE)'="!"
  .S PELE=$E(PELE,2,$L(PELE))
  .S PELE=$TR(PELE,"- ","")
  .S AGAIN=$P(A,"\",4) Q:AGAIN
  .S MSPYOM=N
  .S HZM=$P(A,"\",3) Q:'HZM
  .W "<tr id=""tr"_MSPYOM_""" >"
  . W "<td width=""30%"" style=""cursor:pointer"
  . I $$GETP^%W1PRM("QUEORD"),N=$$GETP^%W1PRM("QUEORD") D
  . .W ";border:2px solid brown"
  . W """ "
  . W $$^W4TOUCH_"=""ShowOrd('"_HZM_"')"" "
  . W ">"_MSPYOM_"</td>",!
  . 
  . S HD=$G(@$$^W4ORD@(HZM))
  . S DATCB=$$DATCB^W4HZMST(HZM) 
  . S SHAA=$P(DATCB,"  ",2)
  . W "<td style=""color:grey"" >"_SHAA_"</td>",!
  .
  .W "<td>"
  . W $$H2U^%L1FRM($$MAZMIN^W4HZMST(HZM)) 
  . I $$SHOWTEL D SHOWORDTEL(HZM)
  .W "</td>",!
  .
  . W "<td> "
  .  W "<button id=""btn"_MSPYOM_"_"_SMS_""" "
  .  W "style=""color:green;font-weight:bold;cursor:pointer;"
  .  W "font-size:"_$$^W3FSZ(18)_";padding:8px"" "
  .  W $$^W4TOUCH_"=""ClickReady('"_MSPYOM_"','"_DZ_"','"_PELE_"','"_HZM_"','1')"" "
  . W ">" 
  .   W $$^%W1DICT("SENDAGAIN")
  .  W "</button>",!
  . W "</td>"
  .W "</tr>",!
  W "</table>",! 
 Q
 ;
AGAIN() ;
 Q +$G(%ARG("AGAIN"))
 ;
SHOWTEL() ;
 Q +$G(%ARG("SHOWTEL"))
 ;
PELE(ORD) ; 
 S PELE=$$SPA^%L1FRM($G(@$$^W4ORD@(ORD,"MZMNPHONE")))
 S PELE=$TR(PELE," -","") 
 I 'PELE S PELE=$$PELE^W4HZMST(ORD)
 I 'PELE S PELE=$$TELB^W4HZMST(ORD)
 I 'PELE S PELE=$$LKHN^W4HZMST(ORD)
 Q PELE
 ;
 ; 
SHOWORDTEL(N) ;
 W "<br>",! 
 W "<span style=""color:grey;font-size:"_$$^W3FSZ(16)_""">"_$$PELE(N)_"</span>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
