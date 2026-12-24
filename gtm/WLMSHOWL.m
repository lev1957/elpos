WLMSHOWL ; [ 28.09.25 06:19 ] [ 26.09.25 09:20 ] [ 21.09.25 13:46 ] 
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 D CLOSE
 W "<br><br>",!
 ;
 W "<table border=""1"" style=""font-size:"_$$^W3FSZ(12)_";width:80%"" "
 W " cellpadding=""8"" cellspacing=""0"">",!
 ;
 S VRM=$$^WLMVRM
 ;
 D CRVRM
 ;
 W "<tr style=""height:35px;font-size:"_$$^W3FSZ(12)_""">"
  W "<th>"_$$^%W1DICT("CARDNUMBER")_"</th>"
  W "<th>"_$$^%W1DICT("CUSTOMNAME")_"</th>"
  W "<th>"_$$^%W1DICT("PHONE")_"</th>"
  W "<th>"_$$^%W1DICT("PAIL")_"</th>"
 W "</tr>",!
 ;
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S A=$G(^(N))
 .W "<tr style=""cursor:pointer"" "_$$^W4TOUCH_"=""Click('"_N_"')"">"
 . I $$^WLMPARAM="ACT",'$$PAIL^WLMVRM(N) Q
 . I $$^WLMPARAM="DEACT",$$PAIL^WLMVRM(N) Q
 . W "<td>"_$$CARD^WLMVRM(N)_"</td>"
 . W "<td>"_$$H2U^%L1FRM($$NAME^WLMVRM(N))_"</td>"
 . W "<td>"_$$TEL^WLMVRM(N)_"</td>"
 . S ACT=$$PAIL^WLMVRM(N)
 . S ACT=$S(ACT:"lirt",1:"lirt `l")
 . S ACT=$$H2U^%L1FRM(ACT)
 . W "<td>"_ACT_"</td>"
 . ;;W "<td>"_$$TOKEF^WLMVRM(N)_"</td>"
 .W "</tr>",!
 W "</table>",!
 ;
 W "<br><br>",!
 D CLOSE
 W "</div>",!
 Q
 ;
 ;
CLICK(INDEX) ;
 N A S A=$G(@$$^WLMVRM@(INDEX)) I A="" Q "NOTCUST"
 N CARD S CARD=$$CARD^WLMVRM(INDEX)
 ;
 D SETCARD^WLMCARD(CARD)
 D ^WLMGET(CARD,1,.WLMGET,.LKMER)
 I LKMER=0 Q 1
 Q LKMER
 ;
 ;
CLOSE ;
 N PROC
 S PROC="WlmClose()"
 I $$^WLMPARAM="ORD" S PROC="BackHref('HRFHZ',parent)"
 D ^W4BTN("CLOSE",PROC,"red")
 Q
 ;
 ; 
CRVRM ;
 N (JB,%ARG,%REM)
 S VRM=$$^WLMVRM K @VRM
 N PRM 
 S PRM=$$^WLMPARAM("SRCH")
 D ARG^%L1FRM(PRM)
 D ^%W1ARG
 S TEL=$TR($G(TEL),"-","")
 ;
 I '$$LKMLOCAL^W4PRM G GET4SERV
 ;
 S GL=$$GL^WLKM
 ;
 S OK=0
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S GLNAME=$$LKH^W4L(N,GL)
 .S GLTZ=$$TZ^W4L(N,GL)
 .S GLTEL1=$TR($$TEL^W4L(N,GL),"-","")
 .S GLTEL2=$TR($$PELE^W4L(N,GL),"-","")
 .
 .I $L($G(NAME)),'$$SRCH^W1SRCH(GLNAME,NAME,1) Q
 .I $G(TZ),+TZ'=+GLTZ Q
 .
 .I TEL,TEL'=GLTEL1,TEL'=GLTEL2 Q
 .S PAIL='$$CLOSED^W4L(N,GL)
 .S @VRM@(N)=N_"\"_GLNAME_"\"_TEL_"\"_PAIL
 G ENDV
 ;
GET4SERV ;
 S DLM="<>"
 K WLMGET
 S TO="LKH="_$G(NAME)_DLM_"TEL="_$G(TEL)_DLM
 S TO=TO_"TZ="_$G(TZ)
 ; 
 D ^W4SNDSRV("SRCH","w3anslkm",TO,.STANS,.ER)
 ;
 S STANS=$P(STANS,"<SearchResult>",2)
 S STANS=$P(STANS,"</SearchResult>",1)
 I STANS="" G ENDV
 S PAIL=1; ***
 F I=1:1:$L(STANS,"^") D
 .N ST S ST=$P(STANS,"^",I)
 .S LK=$$GET^W3ANSLKM(ST,"CODE",DLM) Q:LK=""
 .S LKMNAME=$$GET^W3ANSLKM(ST,"LKMNAME",DLM)
 .S TELOU=$$GET^W3ANSLKM(ST,"TEL",DLM)
 .S PELEOU=$$GET^W3ANSLKM(ST,"PELE",DLM)
 .I $G(TEL)="" S TEL=$S(TELOU:TELOU,1:PELEOU)
 .S @VRM@(LK)=LK_"\"_LKMNAME_"\"_TEL_"\"_PAIL
 ;
ENDV Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
