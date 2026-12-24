W3ASKORD(NMBORD,BGOI) ; [ 17.09.18 06:15 ] [ 15.09.17 13:37 ] [ 14.09.17 12:02 ] 
 N (JB,%ARG,%REM,NMBORD,BGOI)
 ;
 S MYDVN=$$^%L3MYDVN
 D GL,GL1
 S WEBORD="^W3ORD"
 ;
 D INITTAG^W3ASK
 ;
 S FINORD=$$FINDEND(BGOI,Order,ListOrd)
 I 'FINORD S I=$$FINDEND(BGOI,Order,"") S ER="NOTFINORD" G ENDORD
 ;
 S HD=$$GET(BGOI,Header,Order)
 I HD="" S ER="NOTHD" G ENDORD
 ;
 I '$G(NMBORD) S ER="NOTNMBORD" G ENDORD
 ;
 K @WEBORD@(NMBORD)
 S @WEBORD@(NMBORD)=HD
 ;
 S BGOI=$$FIND(BGOI,Content,Order)
 ;
 S FINCONT=$$FINDEND(BGOI,Content,Order)
 I 'FINCONT S ER="NOTFINCONT" G ENDORD
 ;
 F I=BGOI+1:1:FINCONT-1 D
 .S A=$G(@GL@(I)) Q:A=""
 .S IND=$P(A,"|") Q:IND=""
 .S IND1=$P(A,"|",2)
 .I IND1="" S @WEBORD@(NMBORD,IND)=$P(A,"||",2,200) Q
 .S @WEBORD@(NMBORD,IND,IND1)=$P(A,"|",3,200) Q
 ;
 I $D(@WEBORD@(NMBORD,"F")) G ENDORD ; -- WAS FAX
 ;
 S HZM=$$^W3NEWHZN(NMBORD)
 I HZM<0 S ERR=HZM G ENDORD
 ;
 D OKORD(HZM)
 ;
ENDORD S I=FINORD
END Q
 ;
 ;
GET(I,EL,PARENT)
 N IND
 S IND=$$FIND(I,EL,PARENT)
 I 'IND Q ""
 Q $$GETVL(+IND,EL)
 ;
FIND(I,EL,PARENT,PR) ;
 N OK,A,J S OK=0 D GL
 F J=I+1:1 Q:'$D(@GL@(J))  S A=$G(^(J)) Q:A[("</"_PARENT_">")  D  Q:OK
 .I '$G(PR)!($G(PR)=2),A[("<"_EL_">") S OK=J
 .I $G(PR),A[("<"_EL_" ") S OK=J
 ;;W "FIND: I="_I_"  EL="_EL_"  PARENT="_PARENT_"  OK="_OK,!
 Q OK
 ;
FINDEND(I,EL,PARENT) ;
 N OK,J S OK=0 D GL
 F J=I+1:1 Q:'$D(@GL@(J))  S A=$G(^(J)) Q:A[("</"_PARENT_">")  I A[("</"_EL_">") S OK=J Q
 ;;W "FINDEND: I="_I_"  EL="_EL_"  PARENT="_PARENT_"  OK="_OK,!
 I 'OK Q 99999
 Q OK
 ;
GETVL(I,EL) ;
 N A,ZN
 S A=$G(@GL@(I))
 I A="" Q ""
 S ZN=$P(A,"<"_EL_">",2)
 S ZN=$P(ZN,"</"_EL_">")
 Q $$SPA^%L1FRM(ZN)
 ;
OKORD(HZM) ;
 S @GL1@(NMBORD)=HZM
 Q
 ;
GL ;
 D GL^W3ASK
 Q
GL1 ;
 D GL1^W3ASK
 Q
 
 
 
 
 
 
