W3SOMENU(RESTID) ; [ 29.04.15 09:40 ] [ 27.10.14 13:39 ] [ 23.01.14 19:51 ]
 N (JB,%ARG,%REM,M,RESTID,SOER)
 D ^%L1TS
 D GETMENU^W3SOFUNC(RESTID)
 D GL^W3SOCON
 I $G(SOER) W $G(SOER1),! D ^W3SOER(RESTID,"W3SOMENU",SOER,SOER1) G END
 S GL0=GL
 S GLTMP="^[$$^W3MAIN]TMPMENU($J)"
 K @GLTMP
 S (IT4,IT5,IT6,IT7)=0
 ;
 F  S GL0=$Q(@GL0) Q:GL0=""  D
 .;W GL0,"=",$G(@GL0),!
 .S UR=$L(GL0,",")
 .S GL00=$P(GL0,",",1,$L(GL0,",")-1)_")"
 .S PTR=$P($G(@GL00),",") S:PTR="" PTR=" "
 .S A=$G(@GL0)
 .
 .I UR=4 S IT4=0,IDIT="" I A["items" S IT4=1
 .I UR=5 S IT5=0,IDIT="" I A["items" S IT5=1
 .I UR=6,A["id" S IT6=0 I IT4,IT5 D
 ..S:A["=" A=$P(A,"=",2,20)
 ..S ITID=$$GET(A,"id") Q:ITID=""
 ..S IT6=1
 .I UR=7,A["title",A["he_IL" S IT7=0 I IT4,IT5,IT6,ITID D
 ..;
 ..S ITNM=$$GET(A,"he_IL") Q:ITNM=""
 ..S @GLTMP@(ITID)=ITNM
 .I UR=7,A["externalIds" I A["il.co.rsd",IT4,IT5,IT6,ITID D
 ..S ITEXT=$$GET(A,"externalIds=il.co.rsd")
 ..I ITEXT?.P S ITEXT=$$GET(A,"il.co.rsd")
 ..S @GLTMP@(ITID,"EXT")=ITEXT
 ;
END K @GL Q
 ;
 ;
GETRKV(PTR,A) ;
 N T S T=""
 I A["=" S T=$$CLRQ($P(A,"=")),A=$P(A,"=",2,40)
 N J F J=1:1:$L(A,",") D
 .S COUPLE=$P(A,",",J) Q:COUPLE=""  Q:COUPLE'[":"
 .S IND=$P(COUPLE,":") Q:IND=""
 .S IND=$$CLRQ(IND)
 .S PTR=$$CLRQ(PTR)
 .S:PTR="" PTR=" " Q:IND=""
 .S CONT=$P(COUPLE,":",2)
 .S CONT=$$FUNC^%UCASE(CONT)
 .S CONT=$$CLRQ(CONT)
 .I T'="" S IND=T_"="_IND
 .I $D(HD(PTR,IND)) D
 ..N J1 F J1=1:1 Q:'$D(HD(PTR,$P(IND,"-")_"-"_J1))
 ..S IND=$P(IND,"-")_"-"_J1
 .S HD(PTR,IND)=CONT
 Q
 ;
GET(A,RKV) ;
 Q $$GET^W3SORD(A,RKV)
 ;
CLRQ(TXT) ;
 Q $$CLRQ^W3SORD(TXT)
 ;
W2L(TXT) ;
 Q $$W2L^W3SORD(TXT)
 ;
 ;
ZAP ;
 ;
 D SENDOK
 Q
 ;
SENDOK ;
 Q
 ;
UPD(RESTID) ;
 N GLTMP,COUNT
 S GLTMP="^[$$^W3MAIN]TMPMENU($J)"
 K @GLTMP
 D ^W3SOMENU(RESTID)
 S COUNT=$O(^[$$^W3MAIN]W3SOM(RESTID,+$H,999999),-1)+1
 M ^[$$^W3MAIN]W3SOM(RESTID,+$H,COUNT)=@GLTMP
 Q
