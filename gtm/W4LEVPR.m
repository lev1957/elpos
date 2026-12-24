W4LEVPR ;           [ 27.07.26 15:38 ] [ 09.06.26 06:55 ] [ 04.06.26 11:02 ] 
 ;
GET0(OVED) N I,T,RKV,NM1,IND
 F I=1:1 S T=$T(TBL+I) Q:T=""!(T["Q  ;")  D
 .S RKV=$P(T,";",2),IND=$P(T,";",3),NM1=$P(T,";",5) I $L(RKV),IND D
 ..S @RKV="" I $G(SUGMS),$P(T,";",4),SUGMS'=$P(T,";",4) Q
 ..S @RKV=$G(@$$^W4GNAME@(OVED,IND))
 ;
 S KVZ=$$KVZ(OVED)
 S KVZ1=$$KVZ1(OVED)
 S SUGMS=$$SUGMS(OVED)
 S SUGMS1=$$SUGMS1(OVED)
 Q
 ;
 ;
PUT ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;;S ^AA("W4LEVPR-PUT","OVED")=$G(OVED)
 ;;S ^AA("W4LEVPR-PUT","SHEM")=$G(SHEM)
 ;;S ^AA("W4LEVPR-PUT","KVZ")=$G(KVZ)
 ;
 K @$$^W4GNAME@(OVED)
 F I=1:1 S T=$T(TBL+I) Q:T=""!(T["Q  ;")  D
 .S RKV=$P(T,";",2),IND=$P(T,";",3)
 .;
 .I $D(@RKV),$L(RKV),IND D
 ..S @$$^W4GNAME@(OVED,IND)=$G(@RKV)
 ;
 I $G(KVZ) S $P(@$$^W4GNAME@(OVED),"\")=KVZ
 ;
 I $G(SHEM)'?.P D SETSL(OVED,SHEM)
 Q
 ;
 ;
KVZ(OVED) ;
 S OVED=$$DOP^W4NAME(OVED)
 Q $P($G(@$$^W4GNAME@(OVED)),"\")
 ;
KVZ1(OVED) ;
 N KVZ S KVZ=$$KVZ(OVED) I KVZ="" Q ""
 Q $$KV1(KVZ)
 ;
KV1(KVZ) ;
 N KVZ1
 S KVZ1="" I KVZ S KVZ1=$G(@$$^W4GL("LEVKVZ")@(KVZ))
 Q KVZ1
 ;
SL(OVED) ;
 Q $$^W4COUR(OVED,$G(KVZ))
 ;
SLKV(KV) ;
 N KV1 S KV1=$$KV1(KV)
 Q $$COUR^W4COUR(KV1)
 ;
SETSL(OVED,VL)
 ;;S ^AA("W4LEVPR-SETSL","OVED")=$G(OVED)
 ;;S ^AA("W4LEVPR-SETSL","TEL")=$G(TEL)
 ;;S ^AA("W4LEVPR-SETSL","KVZ")=KVZ
 N PRSL S PRSL=$$^W4COUR(OVED,$G(KVZ))
 ;;S ^AA("W4LEVPR-SETSL","PRSL")=PRSL
 I $$SLAU^W4PRM,PRSL D SETSLAU(OVED,VL,$G(TEL))
 Q
 ;
SETSLAU(OVED,VL,TEL) 
 N GLSL S GLSL=$$^W4GL("P1SL")
 N SL S SL=$$OV2SL(OVED)
 ;;S ^AA("W4LEVPR-SETSLAU","SL0")=SL
 ;;S ^AA("W4LEVPR-SETSLAU","TEL")=TEL
 I 'SL,'$D(@GLSL@(+OVED)) S SL=+OVED
 I 'SL,$D(@GLSL@(+OVED)) S SL=$O(@GLSL@(9999),-1)+1
 ;;S ^AA("W4LEVPR-SETSLAU","SL")=SL
 ;;S ^AA("W4LEVPR-SETSLAU","VL")=VL
 ;;S ^AA("W4LEVPR-SETSLAU","OVED")=OVED
 S @GLSL@(SL)=VL
 S $P(@GLSL@(SL,1),"\")=OVED
 S $P(@GLSL@(SL,1),"\",2)=$G(TEL)
 Q:$D(NOSLTV)
 I $$TEAV^W4PRM,$L($G(TEL))>6 S RES=$$CRSLTV(OVED,VL,TEL)
 Q
 ;
OV2SL(OVED) ;
 N OK S OK=0
 N GLSL S GLSL=$$^W4GL("P1SL")
 N N S N="" F  S N=$O(@GLSL@(N)) Q:N=""  D  Q:OK
 .I $P($G(@GLSL@(N,1)),"\")=OVED S OK=N
 ;
 I OK Q OK
 ;
 N OV,NMOV,NMSL
 S NMOV=$$SPA^%L1FRM($$^W4NAME(OVED))
 S N="" F  S N=$O(@GLSL@(N)) Q:N=""  D  Q:OK
 .S NMSL=$G(^(N))
 .I $$SPA^%L1FRM(NMSL)=NMOV S OK=N 
 ;
 Q OK
 ;
 ;
SUGMS0 I '$G(SUGMS) S SUGMS=$$SUGMS^W4LEVSUG(OVED)
 Q
 ;
SCRN(SUGMS) ;
 Q "LEV"_SUGMS
 ;
GET1(OVED,NAME) ;
 N OK,OUT,I,RKV,T,IND S OK=0,OUT=""
 S OVED=$$DOP^W4NAME(OVED)
 F I=1:1 S T=$T(TBL+I) Q:T=""!(T["Q  ;")  D  Q:OK
 .S RKV=$P(T,";",2),IND=$P(T,";",3)
 .I $G(SUGMS),$P(T,";",4),SUGMS'=$P(T,";",4) Q
 .I $L(RKV),RKV=NAME,IND S OUT=$G(@$$^W4GNAME@(OVED,IND)),OK=1 Q
 Q $S(OK:OUT,1:"")
 ;
PUT1(OVED,NAME,VL) ;
 N OK,OUT,I,T S OK=0
 F I=1:1 S T=$T(TBL+I) Q:T=""!(T["Q  ;")  D  Q:OK
 .S RKV=$P(T,";",2)
 .S IND=$P(T,";",3)
 .I $G(SUGMS),$P(T,";",4),SUGMS'=$P(T,";",4) Q
 .;;S ^AA("W4LEVPR-PUT1","RKV")=RKV
 .;;S ^AA("W4LEVPR-PUT1","OVED")=OVED
 .;;S ^AA("W4LEVPR-PUT1","NAME")=NAME
 .;;S ^AA("W4LEVPR-PUT1","VL")=VL
 .I $L(RKV),RKV=NAME,IND D  Q
 ..S @$$^W4GNAME@(OVED,IND)=VL,OK=1
 ..D
 ...I IND=1,VL?.E1A.E S @$$^W4GL("NAME0")@(OVED,IND)=VL Q
 ...S @$$^W4GL("NAME0")@(OVED,IND)=VL Q
 ..I IND=1 D SETSL(OVED,VL)
 Q
 ;
NMRKV(OVED,NAME) ;
 N OK,OUT,I,RKV,T,IND S OK=0,OUT=""
 S OVED=$$DOP^W4NAME(OVED)
 F I=1:1 S T=$T(TBL+I) Q:T=""!(T["Q  ;")  D  Q:OK
 .S RKV=$P(T,";",2)
 .I $L(RKV),RKV=NAME S OUT=$P(T,";",5),OK=1
 Q $S(OK:OUT,1:"")
 ;
TBL ;
 ;SHEM;1;;caer my;
 ;KTV;2;;zaezk;
 ;TZ;3;;zedf 'z;
 ;TEL;4;;oetlh;
 ;DATS;5;;dcear zligz jix`z;
 ;KUPH;12;;mileg ztew;
 ;JOMH;13;;dcil jix`z;
 ;DATF;14;;dcear meiq jix`z;
 ;TFK;15;;ciwtz;
 ;HRA;16;;dxrd;
 ;MSHAA;6;1;(1) dryl zxekyn;
 ;MSHAA0;6;2;(1) dryl zxekyn;
 ;MSHAA1;7;2;(1) dryl zxekyn;
 ;MSHAA2;8;2;(2) dryl zxekyn;
 ;MSHAAS;9;;(zay) dryl zxekyn;
 ;MSHAAM1;6;3;(1) dryl zxekyn;
 ;MSHAAM2;7;3;(2) dryl zxekyn;
 ;MSHAAM3;8;3;(3) dryl zxekyn;
 ;MSHAAMV1;17;3;(1) 'e meia dryl zxekyn;
 ;MSHAAMV2;18;3;(2) 'e meia dryl zxekyn;
 ;MSHAAMV3;19;3;(3) 'e meia dryl zxekyn;
 ;MJOM;10;4;inei zxekyn;
 ;MJOMV;17;4;'e mei zxekyn;
 ;MJOMS;18;4;zay mei zxekyn;
 ;MHODESH;10;5;iyceg zxekyn;
 ;MTIP;11;;dpnfd zgwl i`yx;
 ;MSHAAV;17;1;'e meia dryl zxekyn;
 ;MSHAAV0;17;2;(qiqa) 'e meia dryl zxekyn;
 ;MSHAAV1;18;2;(1) 'e meia ztqep dryl zxekyn;
 ;MSHAAV2;19;2;(2) 'e meia ztqep dryl zxekyn;
 ;AHPENS;20;;diqpt %;
 ;PAIL;21;;lirt;
 ;NESIOT;22;;zeriqp;
 ;ATMADA;23;;dcnzd;
 ;REHEV;24;;akx ze`ved;
 ;ADDS;25;;d`xad;
 ;BIGUD;26;cebias;
 ;MAKESURE;27;`ceel dyxen;
 ;EMAIL;28;l"`ec;
 ;DRVLCN;29;dbidp oeiyix 'qn
 Q  ;
MSUGMS ;
 S @$$^W4SUGMS@(1)="zery itl"
 S @$$^W4SUGMS@(2)="zetqep+qiqa zery"
 S @$$^W4SUGMS@(3)="zexnyn itl"
 S @$$^W4SUGMS@(4)="mini itl"
 S @$$^W4SUGMS@(5)="dxyn"
 I $$PAPJ^W4PRM K @$$^W4SUGMS@(1)
 Q  ;
 ;
SUGMS(OVED) ;
 I '$G(OVED) Q ""
 Q $P($G(@$$^W4GNAME@(OVED)),"\",2)
 ;
SUGMS1(OVED)
 N SUGMS,SUGMS1
 S SUGMS=$$SUGMS(OVED) I SUGMS="" Q ""
 S SUGMS1=$G(@$$^W4SUGMS@(SUGMS))
 Q SUGMS1
 ;
SLEXIST(OV,NM) ; 
 I $$SLAU^W4PRM Q 0
 ;
 N GLSL S GLSL=$$^W4GL("P1SL")
 I $D(@GLSL@(+OV)) Q 1
 ;
 S NM=$$SPA^%L1FRM(NM)
 N OK S OK=0
 N N S N="" F  S N=$O(@GLSL@(N)) Q:N=""  D  Q:OK
 .N NMSL S NMSL=$$SPA^%L1FRM($G(@GLSL))
 .I NM=NMSL,N'=OV S OK=1
 I OK Q 1
 Q 0 
 ;
 ;
CRSLTV(OV,NM,TEL) 
 N (JB,%ARG,%REM,OV,NM,TEL) D ^%L1TS
 ;
 S NM=$$INVH^%L1FRM(NM)
 ;
 I TEL["," S TEL=$P(TEL,",")
 I $E(TEL)=0 S TEL="+972"_$E(+TEL,2,20)
 S TEL=$TR(TEL,"-","")
 S FILE=$$DIR_"tvcr"_$$DT_"_"_OV_"_"_JB
 I $$EXIST^%L1ZOS(FILE) C FILE:(DELETE)
 O FILE:(REWIND:NEWVERSION):2
 U FILE
  W "{",! 
  W """name"": """_$TR(NM,TS0,TS1)_""",",!
  W """phone"": """_TEL_"""",!
  W "}",!
 C FILE
 ;
 S FLUTF=FILE_".utf8"
 ZSY "iconv -c -f cp1255 -t utf-8 "_FILE_" -o "_FLUTF
 D PROTCONT(FILE,"CRSL")
 ;
 S TOKEN=$G(@$$^W4PRM@("TEAV","TOKEN"))
 S CONNECT=$G(@$$^W4PRM@("TEAV","CONNECT"))
 ;
 S URL=$G(@$$^W4PRM@("TEAV","URLCOUR"))
 S URL=URL_"?token="_TOKEN_"&connection="_CONNECT
 ; 
 S AUTH="Authorization: Bearer "_TOKEN
 S HD="Content-Type: application/json"
 S FLOU=$P(FILE,".")_".ou"
 ;
 S ST="curl "
 S ST=ST_" -H """_HD_""" -L -X POST -s -m 30 '"_URL_"'"
 S ST=ST_" -d@"_FLUTF
 S ST=ST_" > "_FLOU
 ;
 S FLCMD=$P(FILE,".")_".cmd"
 ;
 O FLCMD:(NEWVERSION:REWIND) U FLCMD
  W ST
 C FLCMD
 ;
 S H=$$DT
 S NP=$O(@$$^W4GL("W4TVPR")@(H,99999),-1)+1
 S @$$^W4GL("W4TVPR")@(H,NP,"CRSL")=OV_" \ "_$ZD($H,"DD.MM.YY 24:60")_" "_$TR($J("",30)," ","-")
 S @$$^W4GL("W4TVPR")@(H,NP,"CRSL","A-ST")=ST
 ;
 S CMD="/bin/sh "_FLCMD
 S @$$^W4GL("W4TVPR")@(H,NP,"CRSL","CMD")=CMD
 ZSY CMD
 S @$$^W4GL("W4TVPR")@(H,NP,"CRSL","CMD-ZSY")=$ZSY
 I $ZSY Q $ZSY_"CMD"
 ;
 ;;ZSY "rm -f "_FLCMD ; -- *** ZMANY
 ;
 ;------------------- RESPONSE ---------------
 C FLOU
 O FLOU:(REWIND:READONLY)
 U FLOU
  R A
 C FLOU
 ;
 S NP=$O(@$$^W4GL("W4TVPR")@(H,99999),-1)+1
 S @$$^W4GL("W4TVPR")@(H,NP,"CRSL","RESP")=A
 S STAT=$P($P(A,"""status"":",2),",")
 S ERR=$P($P(A,"""error"":",2),",")
  ;
 S RES=$S(STAT="true"&'ERR:"OK",ERR:+ERR,1:"NOK")
 ;
 ;;S ^AA("W4LEVPR")=1
 I $$PAPJ^W4PRM D
 .S OV=$$DOP^W4NAME(OV)
 .;;S ^AA("W4LEVPR","OV")=OV
 .N DATL,DTL S DATL=$$^W4DATL(OV)
 .;;S ^AA("W4LEVPR","DATL")=DATL
 .S DTL=$$^%L1DC(DATL,4)
 .;;S ^AA("W4LEVPR","DTL")=DTL
 .I DTL=+$H,$G(@$$^W4GL("FILE")@(OV,"CIO"))="I" D
 ..;;S ^AA("W4LEVPR")=2
 ..N RS S RS=$$SETTM^W4CLKVW(OV,"O",1)
 ..;;S ^AA("W4LEVPR","RS1")=RS
 ..S RS=$$SETTM^W4CLKVW(OV,"I",1)
 ..;;S ^AA("W4LEVPR","RS2")=RS
 ;
 Q RES
 ;
 ;
PROTCONT(FILE,IND) ; 
 N H,NP
 S H=$$DT
 S NP=$O(@$$^W4GL("W4TVPR")@(H,99999),-1)+1
 ;
 O FILE:(REWIND:READONLY)
 U FILE
 N A,SH S SH=0
 F  R A Q:$ZEOF  D
 .S SH=SH+1
 .S @$$^W4GL("W4TVPR")@(H,NP,IND,"CONT",SH)=A
 C FILE
 Q
 ;
 ;
DIR() Q $$DIR^W4TVORD
DT() Q $$DT^W4TVORD
 ; 
CHKOVED ;
 I $$RESERVED^W4LEVPR(OVED) S %SC("ER")="1~NUMBERRESERVED"
 I $L(OVED)>5!(OVED'?1N.N) S %SC("ER")="1~INVALIDNUMBER"
 Q
 ;
CHKDRV ; 
 S %SC("ER")=0
 ;;;S ^AA("W4LEVPR-CHKDRV","OVED")=$G(OVED)
 ;;;S ^AA("W4LEVPR-CHKDRV","KVZ")=$$KVZ(+$G(OVED))
 ;
 I $$PAPJ^W4PRM D
 .I 'DRVLCN,$$KVZ(OVED)=2 S %SC("ER")="1~DRVLCNMUST" Q
 .N N S N="" F  S N=$O(@$$^W4GL("NAME")@(N)) Q:N=""  D  Q:$G(%SC("ER"))
 ..I $G(OVED)'=N,DRVLCN,DRVLCN=$$GET1(N,"DRVLCN"),$$GET1(N,"PAIL") D
 ...S %SC("ER")="1~DRVLCNINUSE::"_N
 ;;;M ^AA("W4LEVPR-CHKDRV","ER")=%SC("ER")
 Q
 ;
 ;
CHKTZ ; 
 S %SC("ER")=0
 I $L(TZ),'$$^W4TZ(TZ) S %SC("ER")="1~TZMUST" Q
 ;
 I $$PAPJ^W4PRM D  Q
 .I 'TZ S %SC("ER")="1" Q
 .N N S N="" F  S N=$O(@$$^W4GL("NAME")@(N)) Q:N=""  D  Q:$G(%SC("ER"))
 ..I $G(OVED)'=N,TZ,TZ=$$GET1(N,"TZ"),$$GET1(N,"PAIL") D
 ...S %SC("ER")="1~TZINUSE::"_N
 Q
 ;
 ;
CHKTEL ; 
 S %SC("ER")=0
 I $L(TEL)<7 S %SC("ER")=1 
 Q 
 ;
CHKMAIL(EMAIL) ; 
 S %SC("ER")=0
 I $$PAPJ^W4PRM D
 .I $L(EMAIL)<5!($P(EMAIL,"@")?.P) S %SC("ER")=1
 .I $P(EMAIL,"@",2)?.P!($P(EMAIL,"@",2)'[".") S %SC("ER")=1
 .I $P($P(EMAIL,"@",2),".",2)?.P S %SC("ER")=1
 Q
 ;
RESERVED(OV) ; 
 I OV="" Q 0 
 I +$G(@$$^W4PRM@("WEB","MKBL"))=+OV Q 1
 I +$G(@$$^W4PRM@("PSW"))=+OV Q 1 
 Q 0 
 ;
CHKAGE(JOMH) ; 
 N DZ,DT S DZ=$$^W4DZ
 S DT=$$^%L1DC(JOMH,3) 
 S GIL=(DZ-DT)\365 
 I GIL<14 S %SC("ER")="1~AGETOOSMALL" 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
