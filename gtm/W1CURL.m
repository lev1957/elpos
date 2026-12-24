W1CURL(URL,FLTO,RESP,Timeout,Type,Token)  ; [ 06.09.26 10:46 ] [ 24.08.26 16:39 ] [ 28.07.26 11:37 ] 
 I $G(URL)="" Q "NOTURL"
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N A,ER,SH,I S ER=""
 SET RESP=""
 S Type=$G(Type)
 I $G(Timeout)="" S Timeout=15
 N FLOU S FLOU=FLTO_".ou"
 C FLOU:(DELETE)
 ;
 N CMD S CMD="curl -m "_Timeout_" -N  -s -S "
 I $L(Type) S CMD=CMD_"-H ""Content-Type:"_Type_""" "
 I $L($G(Token)) S CMD=CMD_"-H 'Authorization: Bearer "_Token_"' "
 I $G(W1CURL("DOP"))'="" S CMD=CMD_" "_W1CURL("DOP")
 S CMD=CMD_" -X POST -d@"_FLTO_" """_URL_""" -w ""\n%{http_code}"""
 S CMD=CMD_" > "_FLOU
 ZSY CMD
 ;
 D PROT("CMD",CMD)
 I $ZSY S ER=-$ZSY D PROT("ER",ER) G END
 N A
 I '$$EXIST^%L1ZOS(FLOU) S ER="NOANS" D PROT("ER",ER) G END
 ;
 O FLOU:(REWIND:READONLY)
 F  U FLOU R A Q:$ZEOF  D
 .S RESP=RESP_A_$C(9)
 ;
 I '$G(@$$^W4PRM@("DEBCURL")) C FLOU:(DELETE)
 I $G(@$$^W4PRM@("DEBCURL")) C FLOU
 ;
 S RESP=$E(RESP,1,$L(RESP)-1)
 N LN9 S LN9=$L(RESP,$C(9))
 S ER=$P(RESP,$C(9),LN9)
 D PROT("RES",ER)
 S RESP=$P(RESP,$C(9),1,LN9-1)
 N I F I=1:1:$L(RESP,$C(9)) D
 .D PROT("RESP",$P(RESP,$C(9),I))
END ; 
 I '$G(@$$^W4PRM@("DEBCURL")) D
 .ZSY "rm "_FLTO
 .ZSY "rm "_FLOU
 Q ER
 ;
 ;
PROT(IND,VL) ;
 N GL,SH,H
 S GL=$$^W4GL("W1CURL")
 S H=+$H
 S SH=$O(@GL@(H,999999),-1)+1
 S @GL@(H,SH,IND)=$E(VL,1,2000)
 ;
 I $G(GLSNDPR)'="" D
 .S SH=$O(@GLSNDPR@(H,999999),-1)+1
 .S @GLSNDPR@(H,SH,IND)=$E(VL,1,2000)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
