W4CIBPRT ; [ 16.08.23 10:35 ] [ 09.08.23 15:13 ] [ 08.08.23 19:30 ] 
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 I $$ENG S %W1LNG="E"
 I $$DB S HSBENG=""
 D ^%L1TS
 ;
 ;
 S LCOD=8
 S SM1=2,SM2=5,SM3=8,SM4=12
 ;
 S (OPGR,OPIT,OPSET,OPSET1,OPADD,FRSTADD,NP,WASFIG)=0
 S FRSTSET=""
 ;
 S W3PRTPC="DLV"
 D CRSUG^W3HZTFR ; ---> ^PARCAT
 ;
 S KVZ=$$^W4PARCAT
 ;
 D ^W3SIDKVZ ; ----------------> CREATE TMPTF(1) ( GROUPS )
 ;
 D TMPTF
 ;
 S IND=$P($H,",")_$TR($J($P($H,",",2),5)," ",0)
 S FL=$$FILEIN(+$H)
 ; 
 C FL:(DELETE)
 O FL:(REWIND:WRITE:NEWVERSION)
 U FL
 D HD 
 ;
BODY ;
 W "[",! S WASFIG=0 
 S FRSTGR=1
 ;
 S KVNP="" F I1=1:1 S KVNP=$O(@TMPTF@(1,KVNP)) Q:KVNP=""  D
 .S KV=$G(@TMPTF@(1,KVNP,"KV")) Q:'KV
 .I '$D(@$$^W4GL("PARSUG")@(KV)) Q
 .
 .D STRGR(KV)
 .
 .D PARSID(KV) ; ---------------> CREATE TMPTF(2) ( ITEMS )
 .
 .S FRSTIT=1
 .S PRTNP="" F I2=1:1 S PRTNP=$O(@TMPTF@(2,PRTNP)) Q:PRTNP=""  D
 ..N PRT S PRT=$G(^(PRTNP))
 ..I '$$^W4PRTVW(PRT) Q
 ..
 ..S PRTMAIN=PRT
 ..D STR(PRT)
 ..
 ..N UR S UR=3
 ..D CRTMP^W3HZTSF(PRT,$$^W3TMPTF) ; ------------> TMPTF(3) ( ADDS )
 ..N N,A
 ..S FRSTADD=1
 ..S N="" F I3=1:1 S N=$O(@$$^W4MAIN("TMPTF")@(3,N)) Q:N=""  D
 ...S A=$G(^(N))
 ...I $P(A,"~")["-C" Q
 ...
 ...D STRADD(PRT,A)
 ;
 D CLOSEIT
 D CLOSEGR
 W "]",!
 ;
 K @$$^W4MAIN("TMPTF")
 D FOOT
 C FL
 ;
 I '$$DB D
 .S FL1=FL_".w"
 .ZSY "iconv -c -f cp862 -t windows-1255 "_FL_" -o "_FL1
 ;
 D SEND
 Q
 ;
 ;
STRGR(KV)
 Q:$G(KV)=""
  I 'FRSTGR D CLOSEIT,CLOSEGR D ZPT(1)
  W "[",!
  ;
  W ?SM1+2,"{",!
   N NM0 S NM0=$$PREPNAME("dixebhw")
   N NM S NM=$G(@$$^W4GL("PARSUG")@(KV))
   S NM=$$PREPNAME(NM)
   W ?SM1+2,$$ST("elm_name",NM0)_",",!
   W ?SM1+2,$$STN("menu_order",NP)_",",!
   W ?SM1+2,$$ST("description",NM),!
  W ?SM1+2,"}",! S WASFIG=1 
  S NP=NP+1
  S FRSTGR=0
  S FRSTIT=1
 Q
 ;
 ;
STR(PRT,NX) ;
  N NM S NM=$$SHEM^W4P(PRT)
  N PRC S PRC=$$MH^W4P(PRT)
  S NM=$$PREPNAME(NM)
  ;
  I 'FRSTIT D CLOSEIT D ZPT(2)
  ;
  I FRSTIT D  S FRSTIT=0
  .W ",",!
  .W "[",!
  .W "[",!
  ;
  W ?SM2+2,"{",!
   W ?SM2+2,$$ST("elm_name",NM)_",",!
   W ?SM2+2,$$STN("menu_order",NP)_",",!
   W ?SM2+2,$$ST("description",NM)_",",!
   W ?SM2+2,$$STN("price",PRC)_",",!
   W ?SM2+2,$$ST("makat",PRT),!
  W ?SM2+2,"}",! S WASFIG=1
  S NP=NP+1
  S FRSTIT=0
  S OPIT=1
  S OPADD=0,OPSET1=0
  S FRSTSET=1 
 Q
 ;
 ;
STRADD(PRT,A) ;
 N SM
 S SM=$S(OPSET1:SM4,1:SM3)
 I $P(A,"~")["-C" Q
 ;
 ;
 I $E(A)="A" D  Q
 .D STRA(A)
 ;
 I $E(A)'="A" D
 .I 'OPSET1 D
 ..N A1 S A1="A~"_$$PREPNAME("zetqez") D STRA(A1) 
 ;
 I FRSTADD D
 .W ?SM3+2,",",!
 .W ?SM3+2,"[",!
 
 I 'FRSTADD D ZPT(4)
 
 N CDT S CDT=$P(A,"~")
 N NMT S NMT=$$SPA^%L1FRM($P(A,"~",2)) ; -- ITEMNAME
 S NMT=$$PREPNAME(NMT)
 N PRC S PRC=$$SPA^%L1FRM($P(A,"~",3))
 
 W ?SM+2,"{",!
 W ?SM+4,$$ST("elm_name",NMT)_",",!
 W ?SM+4,$$STN("menu_order",NP)_",",!
 W ?SM+4,$$ST("description",NMT)_",",!
 W ?SM+4,$$STN("price",PRC)_",",!
 W ?SM+4,$$ST("makat",CDT),!
 W ?SM+2,"}",! S WASFIG=1
 S NP=NP+1
 S FRSTADD=0
 S OPADD=1
 Q
 ;
 ;
STRA(A) ;
 N SET S SET=$P(A,"~")
 I $E(SET)="A" S SET=$E(SET,2,20)
 ;
 I 'FRSTSET D
 .W ?SM3,"]",!
 .D ZPT(3)
 .;;W ?SM3,"[",!
 ;
 I FRSTSET D  S FRSTSET=0  
 .W ?SM3,",",!
 .W ?SM3,"[",!
 .W ?SM3+2,"[",!
 .N NM S NM=$$PREPNAME("zetqez ly mihq")
 .W "{",!
 .W $$ST("elm_name",NM)_",",!
 .W $$STN("menu_order",NP),!
 .W "},",!
 .S NP=NP+1
 .W "[",!
 ;
  N NM S NM=$P(A,"~",2)
  S NM=$$PREPNAME(NM)
  N MUST,MAX1,SA
  ;
  I SET D
  .S SA=$G(@$$^W4GL("P1SETA")@(SET))
  .S MAX=$P(SA,"\",2),MUST=0
  .I MAX["!" S MUST=1
  .S MAX=+MAX
  ;
  I SET="" D
  .S SA=$G(@$$^W4GL("P1EZI")@(PRTMAIN))
  .S MAX=+SA
  .S MUST=$S($P(SA,"-",2)="-":0,1:1)
  ;
 W ?SM3+2,"{",!
  W ?SM3+2,$$ST("elm_name",NM),",",!
  W ?SM3+2,$$STN("menu_order",NP)_",",!
  W ?SM3+2,$$STN("is_mandatory",MUST)_",",!
  W ?SM3+2,$$STN("max_items",MAX),!
 W ?SM3+2,"}",! S WASFIG=1
 ;
 S OPSET1=1
 S FRSTADD=1
 S NP=NP+1
 Q
 ;
 ;
PARSID(N) ;
 N NP,PRT,MMM,I1,N2
 S I1=0  D TMPTF K @TMPTF@(2)
 ;
 I $D(@$$^W4GL("P1PARSID")@(N))>9 D
 .S NP="" F  S NP=$O(@$$^W4GL("P1PARSID")@(N,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(@$$^W4PARCAT@(N,N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 ;
 S N2="" F  S N2=$O(@$$^W4PARCAT@(N,N2)) Q:N2=""  I '$D(MMM(N2)) D CTF2
 Q
 ;
 ;
CTF2 S I1=I1+1
 S @TMPTF@(2,I1)=N2
 Q
 ;
TMPTF S TMPTF="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
 ;
 ;
PREPNAME(NM) ;
 S NM=$TR(NM,"""","'")
 ;
 S NM=$TR(NM,TS0,TSS)
 I $$DB=2!($$DB=3) S NM=$$H2U^%L1FRM(NM)
 Q NM
 ;
ENG(STAM) ;
 Q $$ENG^W4P
 ;
HL(NM) ;
 I $G(NM)="" Q " "
 S NM=$$SPA^%L1FRM(NM)
 S NM=$$FUNC^%UCASE($E(NM))_$$FUNC^%LCASE($E(NM,2,300))
 Q NM
 ;
ZPT(UR) ;
 N SM
 S SM=$G(@("SM"_UR))
 W ?SM+2,"," S WASFIG=0 W !
 Q
 ;
HD ;
 Q
 ;
FOOT ;
 Q
 ;
SEND ;
 Q
 ;
FILEIN(DT) ;
 Q "/tmp/pcib"_DT
 ;
FILEOU(DT) ;
 Q "/tmp/pcib"_DT_".out"
 ;
DB() ; 
 Q $G(^DB)
 ;
ST(RKV,VL)
 Q """"_RKV_""": """_VL_""""
 ;
STN(RKV,VL) 
 Q """"_RKV_""": "_VL
 ;
CLOSEIT ;
 I $G(OPADD) W ?SM4,"]",!
 I '$G(OPADD) W ?SM2,",",!?SM2,"[]",!
 I $G(OPSET1) W ?SM3,"]",!,"]",!,"]",!
 Q
 ;
CLOSEGR ; 
 I $G(OPIT) W ?SM1+4,"]",! 
 W ?SM1+2,"]",! 
 W ?SM1,"]",! 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
