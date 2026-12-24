W4GETHZ(HZM,TMPORD) ; [ 08.07.16 13:32 ] [ 25.05.16 19:31 ] [ 16.05.16 12:54 ] 
 ; -- $$^W4ORD --> ^TMPORD
 I $G(@$$^W4PRM@("NEWGETHZ")) D ^W4GETHZN
 N (HZM,JB,%ARG,%REM,TMPORD)
 ;
 I $G(%ARG("MSDFROM")) S MSDFROM=%ARG("MSDFROM")
 I $G(%ARG("MSDTO")) S MSDTO=%ARG("MSDTO")
 I $G(%ARG("MSD")) S MSD=%ARG("MSD")
 ;
 D CHKORD(HZM)
 ;
 D TMPORD,W4HZM
 I '$G(HZM) Q "00000"
 I '$D(@W4HZM) Q -1
 I $D(@W4HZM)'=11 Q -2
 K @TMPORD
 D ^W4IN
 D ^W4CALC(HZM)
 S ER=0
 ;
 D ^W4SETHN1(HZM) ; -- FOR OLD ^P1HZ
 ;
 D KOT
 ;
 N N2I
 S I=0,I0=0 S (CD,CDT,CDTO,NM)=""
 N TMPSET D TMPSET K @TMPSET
 ;
 D MN^W4MANA
 ;
 S N="" F  S:N N0=N S N=$O(@W4HZM@(N)) Q:N=""  I N?1N.E D
 .S C=$G(^(N))
 .I $D(@TMPSET)>9,I>0 D SETSET K @TMPSET
 .
 .S CD=$P(C,"\",1),NM=$$SPA^%L1FRM($P(C,"\",3))
 .S MH=$P(C,"\",4),CM=$P(C,"\",5)
 .S CMNT=$P(C,"\",8)
 .S CMNT=$$^W4CLRCMN(CMNT)
 .S GLIST=$P(C,"\",9)
 .S NOTSFMVC=$P(C,"\",12)
 .S TSF=0,SUM=MH*CM
 .I CD?1"-"1N.N.".".N1"%",I0 D  Q
 ..S $P(@TMPORD@(I0),"~",6)=+$E(CD,2,20)
 ..S $P(@TMPORD@(I0),"~",7)=CMNT
 ..S $P(@TMPORD@(I0),"~",8)=NOTSFMVC
 ..S $P(@TMPORD@(I0),"~",13)="HZ"
 .
 .S I=$$TMPI
 .S I0=I
 .S @TMPORD@(I)="0~"_CD_"~"_NM_"~"_MH_"~"_CM D NOMOD(C)
 .I $L(GLIST) S @TMPORD@(I,"GLIST")=GLIST
 .;
 .S CMNT=$$CLMANA(CMNT)
 .D SETMANA("CMNT",I)
 .S N2I(N)=I
 .
 .I $$LENCMNT(CMNT) D
 ..I CMNT["{" D  Q:CMNT?.P  ; -- ???
 ...S CMNT=$P(CMNT,"{",2)
 ...S $P(@TMPORD@(I),"~",7)=CMNT
 ...S $P(@TMPORD@(I),"~",13)="HZ"
 ...S CMNT=$P(CMNT,"{")_" "_$P(CMNT,"}",2)
 ..S I=$$TMPI
 ..S @TMPORD@(I)="1~"_CD_"-C"_$$CDCMNT(CD,CMNT)_"~"_$$CLR(CMNT)
 ..D NOMOD(C)
 .
 .D ^W4N2V(HZM,N)
 .;;S N1="" F  S N1=$O(@W4HZM@(N,N1)) Q:N1=""  I N1?1N.E D
 .S N2V="" F  S N2V=$O(@$$^W4MAIN("VRMHZ")@(N2V)) Q:N2V=""  I N2V?1N.E D
 ..S N1=$G(^(N2V)) Q:N1=""
 ..N NPSET,NP
 ..N T S T=$G(@W4HZM@(N,N1))
 ..N CDT,NMT,CMNT
 ..S NMT=$$SPA^%L1FRM($P(T,"\"))
 ..S CDT=N1 I $E(CDT,1,2)'="0-" S CDT=$P(CDT,"-")
 ..S MHT=$P(T,"\",2),CMT=$P(T,"\",3)
 ..S CMNTT=$P(T,"\",4)
 ..
 ..I $G(CM)>1!($G(CM)<-1),CMT'["*",CMT\CM*CM=+CMT,$$^W4MULTY!'$$^W4EZAT(CD) D
 ...S CMT=CM_"*"_(CMT\CM)_$$DOP^W4PIZZA(CMT)
 ..
 ..N STT S STT="1~"_CDT_"~"_NMT_"~"_MHT_"~"_CMT
 ..D SETNOMODT("STT",T)
 ..
 ..I $L(CD) S SET=$$SET(CD,CDT) I SET D  G LV2
 ...D SBORKA(CD,SET,STT_"~~"_CMNTT)
 ..
 ..I $D(@W4HZM@(N,N1))>9 G LV2 ; --- NEW !!! 13/02/13
 ..
 ..S I=$$TMPI
 ..S @TMPORD@(I)=STT D NOMOD(T)
 ..S N2I(N_"-"_CDT)=I
 ..
 ..I $L(CMNTT) D
 ...S CMNTT=$$CLMANA(CMNTT)
 ...D SETMANA("CMNTT",I)
 ..
 ..I $$LENCMNT(CMNTT) D
 ...N STT
 ...N LVO S LVO=$P($G(@TMPORD@(I-1)),"~") S:'LVO LVO=1
 ...S STT=LVO_"~"_CDT_"-C"_$$CDCMNT(CDT,CMNTT)_"~"_$$CLR(CMNTT)
 ...S $P(STT,"~",12)=$P(T,"\",10)
 ...S $P(STT,"~",13)="HZ"
 ...S I=$$TMPI
 ...S @TMPORD@(I)=STT
 ...S N2I(N_"-C"_CDT)=I
 ...D NOMOD(T)
 ..
LV2 ..N CMT,GLIST,ITM S ITM=""
 ..S N2="" F  S N2=$O(@W4HZM@(N,N1,N2)) Q:N2=""  D
 ...N T2,LV S T2=$G(^(N2))
 ...N CDT2,NMT2,CMNT2,CDT21,NMT21
 ...S CDT21=$P(T2,"\")
 ...I $E(CDT21,1,2)'="0-" S CDT21=$P(CDT21,"-")
 ...S NMT21=$P(T2,"\",2)
 ...S CDT2=$P($P(T2,"\",4),"-")
 ...I $E(CDT2,1,2)'="0-" S CDT2=$P(CDT2,"-")
 ...S NMT2=$$SPA^%L1FRM($P(T2,"\",5))
 ...S MHT2=+$P(T2,"\",7),QN2=$P(T2,"\",3)
 ...S CMNT2=$P(T2,"\",6),MANA=""
 ...
 ...I $L(CDT21) D  Q
 ....S LV=1
 ....N STT2 S STT2=LV_"~"_CDT21_"~"_NMT21_"~"_MHT2_"~"_QN2
 ....I $D(@W4HZM@(N,N1,N2,"HNT")) D
 .....N HNT S HNT=$G(^("HNT"))
 .....S $P(STT2,"~",4)=$P(HNT,";",2)
 .....S $P(STT2,"~",6)=+HNT
 ....S ITM=$$^W4ITM(STT2)
 ....I $L($G(CMNT2)) S $P(ITM,"^",7)=CMNT2
 ....D SETNOMODT("STT2",T2)
 ....S GLIST=$$SPA^%L1FRM($P(T2,"\",9))
 ....D SETORD2(LV,STT2,N2)
 ....S CMT=QN2
 ....D SETCMNT2(CDT21,CMNT2)
 ...
 ...I CDT2 D  Q
 ....S LV=2
 ....I QN2["*" S QN2=$P(QN2,"*",2)
 ....I $G(CMT) D
 .....N QN22 S QN22=QN2\CMT I QN22<0 S QN22=-QN22
 .....I QN22<1 S QN22=1
 .....S QN2=CMT_"*"_QN22_$$DOP^W4PIZZA(QN2)
 ....N STT2 S STT2=LV_"~"_CDT2_"~"_NMT2_"~"_MHT2_"~"_QN2
 ....I $L($G(ITM)) D SET^W4ITM("STT2",ITM)
 ....D SETNOMODT("STT2",T2)
 ....D SETORD2(LV,STT2,N2)
 ....D SETCMNT2(CDT2,CMNT2)
 .K @$$^W4MAIN("VRMHZ")
 ;
 I $D(@TMPSET)>9,I>0 D SETSET K @TMPSET ; -- ?
 ;
 N I,I1,A,CDT ;
 ;
 S SRV="" F  S SRV=$O(@W4HZM@(SRV)) Q:SRV=""  I SRV?1U.E D  ; -- SERVIS INFORMATION
 .I $D(@W4HZM@(SRV))#2 S @TMPORD@(SRV)=@W4HZM@(SRV)
 .N N1 S N1="" F  S N1=$O(@W4HZM@(SRV,N1)) Q:N1=""  D
 ..I $D(N2I(N1)),SRV'="PART",SRV'="TB",SRV'="CB" D  Q
 ...M @TMPORD@(SRV,N2I(N1))=@W4HZM@(SRV,N1)
 ...K @TMPORD@(SRV,N2I(N1),"O2T")
 ..M @TMPORD@(SRV,N1)=@W4HZM@(SRV,N1) Q
 ;
 D ^W4TMPHD
 Q 1  ;
 ;
 ;
TMPI(STAM) ;
 D TMPORD
 Q ($O(@TMPORD@(99999),-1)+1)
 ;
SETCMNT2(CDT2,CMNT2) ;
 N MANA
 ;
 I $L(CMNT2) D
 .S CMNT2=$$CLMANA(CMNT2)
 ;
 S MANA=$P(CMNT2,"\",2)
 S CMNT2=$P(CMNT2,"\")
 ;
 I MANA,'$G(NPSET) D
 .N I S I=$O(@TMPORD@(99999),-1)
 .S MANA=$$MANA($G(CD),MANA)
 .S @TMPORD@(I,"MANA")=MANA
 ;
 I $$LENCMNT(CMNT2),$G(LV) D
 .S STT2=LV_"~"_CDT2_"-C"_+$$CDCMNT(CDT2,CMNT2)_"~"_$$CLR(CMNT2)
 .D SETNOMODT("STT2",T2)
 .S CMNT2="" D SETORD2(LV,STT2,N2)
 Q
 ;
 ;
KOT ;
 D W4HZM
 N A,B,C,I S A=@W4HZM ; ------- !!!
 S $P(A,"\",60)=$P(A,"\",30)
 ;
 I $P(A,"\") D
 .N LK S LK=$$SPA^%L1FRM($P(A,"\"))
 .S $P(A,"\")=$TR(LK,"-","")
 ;
 S TIME=$P(A,"\",6)
 S $P(A,"\",42)=$P(TIME,":")
 S $P(A,"\",43)=$P(TIME,":",2)
 I $P(A,"\",21)=8 S $P(A,"\",21)=5
 S $P(A,"\",27)=$TR($P(A,"\",27),"-!","")
 S $P(A,"\",38)=$P(A,"\",22)
 I $P(A,"\",38),$P(A,"\",38)'["%" S $P(A,"\",38)=$P(A,"\",38)_"%"
 N HN S HN=$P(A,"\",8)
 ;
 ;;I $$ONLINE^W4DLVCSR,HN,HN'["%" D
 .S $P(A,"\",38)=$J(100*HN/($P(A,"\",11)-$P(A,"\",9)+HN),2,2)
 .S $P(A,"\",8)=""
 ;
 I $$ONLINE^W4DLVCSR,HN,HN'["%" D
 .S $P(A,"\",38)=""
 ;
 I $P(A,"\",8)["%" D
 .N AH S AH=$P(A,"\",8)
 .I AH["=" S AH=$P(AH,"=",2)
 .S $P(A,"\",38)=AH
 .I $P(A,"\",8)'["=" S $P(A,"\",8)=""
 .I $P(A,"\",8)["=" S $P(A,"\",8)=+$P(A,"\",8)
 ;
 ;
 S COMP=""
 I $L($P(A,"\",2)) D
 .S COMP=$P(A,"\",2)
 .S $P(A,"\",47)=COMP
 ;
 S B=$G(@W4HZM@("HR2"))
 S $P(A,"\",34)=$P(B,"\\",6) ; -- HEARA
 S $P(A,"\",31)=$P(B,"\\",4) ; IR
 S $P(A,"\",2)=$P(B,"\\",5)
 S $P(A,"\",32)=$P(B,"\\",7) ; PELE
 ;
 S CIBCARD=$G(@W4HZM@("CIBCARD"))
 I $L(CIBCARD) D
 .S $P(A,"\",46)=$$^W3ENCR(HZM_";"_CIBCARD)
 ;
 S CREDCARD=$G(@W4HZM@("CREDCARD"))
 I $L(CREDCARD) D
 .S $P(A,"\",48)=$$^W3ENCR(HZM_";"_$P(CREDCARD,"~"))
 .S $P(A,"\",49)=$P(CREDCARD,"~",2)
 .S $P(A,"\",50)=$$^W3ENCR(HZM_";"_$P(CREDCARD,"~",3))
 ;
 S $P(A,"\",55)=$$PSL^W4HZMST(HZM)
 ;
 S $P(A,"\",56)=$$EMAIL^W4HZMST(HZM)
 S $P(A,"\",57)=$$MIKUD^W4HZMST(HZM)
 S $P(A,"\",58)=$$FAX^W4HZMST(HZM)
 S $P(A,"\",59)=$$TELB^W4HZMST(HZM)
 ;
 ;
 S @TMPORD=$TR(A,"\","~")
 ;
 I $P(A,"\",6)?2N1":"2N S $P(@TMPORD,"~",35)=$P(A,"\",6) ; - ZMAN MEUSHAR
 Q
 ;
 ;
SETORD2(LV,STT2,N2) ;
 I $L($G(CMNT2)) S $P(STT2,"~",7)=CMNT2
 I $L($G(GLIST)) S $P(STT2,"~",9)=GLIST
 I $G(NPSET),$G(NP) D SBORKA2(NPSET,NP,STT2,N2) Q
 ;
 S I=$$TMPI
 S @TMPORD@(I)=STT2 D NOMOD(T2)
 ;
 I $L($G(GLIST)) D
 .S @TMPORD@(I,"GLIST")=GLIST
 ;
 S N2I(N_"-"_CDT_"-"_N2)=$$IND(I)
 Q
 ;
 ;
W4HZM I $D(%ARG("GLORD")) S W4HZM=%ARG("GLORD") Q
 N GLORD D GLORD^W4HZMST S W4HZM=GLORD
 Q
TMPORD I $G(TMPORD)="" S TMPORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
NOMOD(ST0)
 S $P(@TMPORD@(I),"~",12)=$P(ST0,"\",10)
 S $P(@TMPORD@(I),"~",13)="HZ"
 Q
 ;
CDCMNT(CD,CMNT) ;  CMNT --> CD
 I $G(CD)=""!($G(CMNT)="") Q ""
 N CDCMNT S CDCMNT=""
 N N S N="" F  S N=$O(@$$^W4GL("P1CODH")@(N)) Q:N=""  D  Q:$L(CDCMNT)
 .I $$SPA^%L1FRM($G(^(N)))=$$SPA^%L1FRM(CMNT) S CDCMNT=N
 I CDCMNT,'$D(@$$^W4GL("P1EZH")@(CD,CDCMNT)) D
 .N SUG S SUG=$$SUG^W4P(CD) I 'SUG S CDCMNT=0 Q
 .I '$D(@$$^W4GL("P1EZHK")@(SUG,CDCMNT)) S CDCMNT=0
 I CDCMNT="" S CDCMNT=0
 Q CDCMNT
 ;
 ;
CLMANA(CMNT) ;
 I '$L($G(CMNT)) Q ""
 N N,MANA S MANA=""
 I '$D(MN) D MN^W4MANA
 ;
 S N="" F  S N=$O(MN(N)) Q:N=""  I $L(MN(N)) D  Q:MANA
 .I CMNT[MN(N) D
 ..S MANA=N ;
 ..S CMNT=$$RPL^%L1FRM(CMNT,MN(N),"")
 Q CMNT_"\"_MANA
 ;
 ;
SET(CD,CDT) ;
 I $G(CD)=""!($G(CDT)="") Q 0
 N GL S GL=$$GLEZ(CD)
 I GL="" Q 0
 N SET,OK S OK=0 ;-- SET="A"+NSET
 S SET="" F  S SET=$O(@GL@(CD,SET)) Q:SET=""  D  Q:OK
 .Q:$E(SET)'="A"
 .N NSET S NSET=$E(SET,2,6) Q:NSET=""
 .I $D(@$$^W4GL("P1SETA")@(NSET,CDT)) S OK=NSET
 Q OK
 ;
SETNAME(SET) ;
 Q $P($G(@$$^W4GL("P1SETA")@(SET)),"\")
 ;
SETEXIST(I,SET) ;
 N TMPORD D TMPORD
 N A,OK S OK=0
 N I1 F I1=I:-1:1 S A=$G(@TMPORD@(I1)) Q:$P(A,"~")=0  D  Q:OK
 .I $P(A,"~",2)=("A"_SET) S OK=1
 Q OK
 ;
TMPSET S TMPSET="^[$$^W3MAIN]TMPSET($$^%W1JB)"
 Q
 ;
SBORKA(CD,SET,STT) ; --> NPSET,NP
 N TMPSET,CDT,CMNTT D TMPSET
 S CDT=$P(STT,"~",2) Q:CDT=""
 S NPSET=$$NPSET(CD,SET) Q:NPSET=""
 S NP=$G(@$$^W4GL("P1SETA")@(SET,CDT)) Q:NP=""
 I '$D(@TMPSET@(NPSET)) S @TMPSET@(NPSET)=SET
 S @TMPSET@(NPSET,NP)=STT
 S @TMPSET@(NPSET,NP,"IND")=N_"-"_$P(STT,"~",2)
 Q
 ;
NPSET(CD,SET) ;
 N GL S GL=$$GLEZ(CD) I GL="" Q ""
 I '$D(@GL@(CD,"A"_SET)) Q ""
 Q +$G(@GL@(CD,"A"_SET))
 ;
SBORKA2(NPSET,NP,STT2,N2)
 N IND S IND=$O(@TMPSET@(NPSET,NP,9999),-1)+1
 S @TMPSET@(NPSET,NP,IND)=STT2
 S @TMPSET@(NPSET,NP,IND,"IND")=N_"-"_$P($G(@TMPSET@(NPSET,NP)),"~",2)_"-"_N2
 Q
 ;
 ;
SETSET ;
 N SET,NP,NP2,STT,STT2,CDT,NPSET
 D TMPSET,TMPORD
 N LAST,IND
 S NPSET="" F  S NPSET=$O(@TMPSET@(NPSET)) Q:NPSET=""  D
 .S SET=$G(^(NPSET)) Q:SET=""
 .S I=$$TMPI,@TMPORD@(I)="1~A"_SET_"~"_$$SETNAME(SET) D SETNOMOD(I)
 .S NP="" F  S NP=$O(@TMPSET@(NPSET,NP)) Q:NP=""  D
 ..N STT S STT=$G(^(NP))
 ..I '$O(@TMPSET@(NPSET,NP,"")) D SETST(STT,1) D  Q
 ...S IND=$G(@TMPSET@(NPSET,NP,"IND"))
 ...I IND D
 ....S LAST=$O(@TMPORD@(9999),-1)
 ....S N2I(IND)=$$IND(LAST)
 ..S NP2="" F  S NP2=$O(@TMPSET@(NPSET,NP,NP2)) Q:NP2=""  I NP2 D
 ...N STT2 S STT2=$G(^(NP2)) D SETST(STT2,2)
 ...S IND=$G(@TMPSET@(NPSET,NP,NP2,"IND"))
 ...I IND D
 ....S LAST=$O(@TMPORD@(9999),-1)
 ....S N2I(IND)=$$IND(LAST)
 ;
 K @TMPSET
 Q
 ;
 ;
SETST(STT,UR) ;
 N GLIST
 S I=$$TMPI
 ;
 N ST S ST=$P(STT,"~",1,6)_"~~"_$P(STT,"~",8,13)
 S GLIST=$$SPA^%L1FRM($P(ST,"~",9))
 S $P(ST,"~",9)=""
 S $P(ST,"~",13)="HZ"
 ;
 I $P(ST,"~",2)["-C",$P($G(@TMPORD@(I-1)),"~",2)["-C" Q
 ;
 S @TMPORD@(I)=ST
 I $L(GLIST) S @TMPORD@(I,"GLIST")=GLIST
 ;
 N CMNTT S CMNTT=$P(STT,"~",7)
 S CMNTT=$$CLMANA(CMNTT)
 ;
 D SETMANA("CMNTT",I)
 ;
 I $$LENCMNT(CMNTT) D
 .N CDT S CDT=$P(STT,"~",2)
 .I $P($G(@TMPORD@(I)),"~",2)[(CDT_"-C") Q
 .S I=$$TMPI
 .S @TMPORD@(I)=$P(STT,"~")_"~"_CDT_"-C"_$$CDCMNT(CDT,CMNTT)_"~"_$$CLR(CMNTT)
 .S $P(^(I),"~",12)=$P(STT,"~",12)
 .S $P(^(I),"~",13)="HZ"
 ;
 Q
 ;
 ;
GLEZ(CD) ;
 N GL S GL=""
 I $D(@$$^W4GL("P1EZA")@(CD)) S GL=$$^W4GL("P1EZA")
 I $D(@$$^W4GL("P1EZT")@(CD)) S GL=$$^W4GL("P1EZT")
 Q GL
 ;
SETNOMOD(I) ;
 S $P(@TMPORD@(I),"~",12)="@@@+"
 S $P(@TMPORD@(I),"~",13)="HZ"
 Q
 ;
SETNOMODT(STR,T) ;
 S $P(@STR,"~",12)=$P(T,"\",10)
 ;;W "STR="_STR,!
 S $P(@STR,"~",13)="HZ"
 Q
 ;
CLR(TXT) ; -- DEL ; MEUTARIM
 N I,TXT1,FL
 S TXT1="",FL=0
 F I=1:1:$L(TXT) D
 .S FL=$S($E(TXT,I)=";":FL+1,1:0)
 .Q:FL>1
 .S TXT1=TXT1_$E(TXT,I)
 Q TXT1
 ;
 ;
CHKORD(HZM) ;
 N LAST,LAST0
 Q:$G(HZM)<1
 S LAST=$$COLSH0^W4HZMST(HZM)
 S LAST0=$$COLSH0^W4HZMST(HZM,$$^W4GL("P1HZ0"))
 I LAST<(LAST0-1) D
 .M @$$^W4GL("P1HZER")@(HZM)=@$$^W4ORD@(HZM)
 .S @$$^W4GL("P1HZER")@(HZM,"W4GETHZ")=$ZD($H,"DD.MM.YY  24:60")
 .M @$$^W4ORD@(HZM)=@$$^W4GL("P1HZ0")@(HZM)
 .K @$$^W4ORD@(HZM,"S")
 Q
 ;
SETMANA(%AAA,I) ;
 N MANA I $G(@%AAA)="" Q
 S MANA=$P(@%AAA,"\",2),@%AAA=$P(@%AAA,"\")
 S MANA=$$MANA($G(CD),MANA)
 S @TMPORD@(I,"MANA")=MANA
 Q
 ;
MANA(CD,MANA) ;
 ;
 I MANA D
 .I $$NOROMA^W4PRM,$G(CD),$$D^W4EZT(CD),MANA,MANA'["T" S MANA=MANA_"T"
 Q MANA
 ;
LENCMNT(CMNT) ;
 Q $L($TR($G(CMNT)," ",""))
 ;
IND(I) ;
 I $$CDSTC^W3HZMST(JB,I,TMPORD) S I=I-1
 Q I
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
