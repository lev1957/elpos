W4ZICSND(HZM,HZMN,VT,NOM,ORD,TRID,SUM,SIBA1,MNL,NAME) ; [ 16.12.26 17:15 ] [ 14.12.26 15:37 ] [ 05.10.26 04:50 ] 
 N (JB,%ARG,%REM,HZM,HZMN,VT,NOM,ORD,TRID,SUM,SIBA1,MNL,NAME)
 D PROT("HZM",HZMN)
 ;
 S FL="/tmp/tmpzic"_+$H_"-"_$$^W4MYDVN_"-"_HZM_"-"_VT_NOM
 C FL:(DELETE)
 O FL:(REWIND:WRITE:NEWVERSION)
 U FL 
  W "{",!
   W """order_pos_id"":"""_ORD_""",",!
   W """payment_id"":"""_TRID_""",",!
   W """amount"":"_$J(SUM,2,2)_",",!
   W """reason"":"""_$$HB(SIBA1)_""",",!
   W """user"":"""_$$HB(NAME)_"""",!
  W "}",!
 C FL  
 ;
 D PROT("FL",FL)
 ;
 N Type S Type="application/json"
 N Timeout S Timeout=45
 N Token S Token=$G(@$$^W4PRM@("TRID","TOKEN"))
 ;
 N URL S URL=""
 I $$PAPJ^W4PRM D
 .S URL="https://www.papajohns.co.il/data_api/refunds/add_new" 
 ;
 I $G(URL)="" Q "0~NOTURL~NOTURL" 
 ;
 N RESP S RESP=""
 N W1CURL S W1CURL("DOP")="-A ""DimaRefundsApp/1.0"" "
 N RES S RES=$$^W1CURL(URL,FL,.RESP,Timeout,Type,Token)
 ;
 D PROT("RES",RES)
 ;
 D PROT("RESP",.RESP)
 ; 
 I RES'=0,RES'=200 Q "0~"_RES_"~! ERROR "_RES
 ;
 N OK,ER S OK=0,(ER,ER1,REFID)=""
 N END S END=0
 ;
 N J F J=1:1:$L(RESP,$C(9)) D  Q:END
 .N ST S ST=$P(RESP,$C(9),J) Q:ST=""
 .I ST["""success""",ST["true" S OK=1
 .I ST["""success""",ST["false" S OK=0
 .; 
 .I OK=0 D  S END=1 Q
 ..I ST["""reason""" S ER=$$RKV(ST,"reason")
 ..I ST["""reasonText""" S ER1=$$RKV(ST,"reasonText","U")
 .
 .I OK=1 D
 ..I ST["""refundId""" S REFID=$$RKV(ST,"refundId")
 ..I 'REFID S ER="NOREFID",ER1="REFUND ID NOT RECEIVED" S END=1,OK=0 Q
 ..S URLSTA="" ; ***
 ..I $$PAPJ^W4PRM D
 ...S URLSTA="https://www.papajohns.co.il/data_api/refunds/status" 
 ..H 2
 ..N FLSTA S FLSTA=FL_".sta" 
 ..C FLSTA:(DELETE)
 ..O FLSTA:(REWIND:WRITE:NEWVERSION)
 ..
 ..U FLSTA 
 ..W "{",!
 ..   W """refund_id"":"""_REFID_"""",!
 ..W "}",!
 ..C FLSTA
 ..
 ..D PROT("FLSTA",FLSTA)
 ..S SHSTA=0,ER="",ER1=""
CYCSTA ..K RESP
 ..S RESTA=$$^W1CURL(URLSTA,FLSTA,.RESP,Timeout,Type,Token)
 ..D PROT("CMD")
 ..D PROT("RESSTA",RESTA)
 ..D PROT("RESPSTA",.RESP)
 ..;
 ..S SHSTA=SHSTA+1
 ..
 ..I RESTA'=0,RES'=200 S ER=RESTA,ER1="STATUS HTTP ERROR "_RESTA S END=1 Q
 ..
 ..N J F J=1:1:$L(RESP,$C(9)) D
 ...N ST S ST=$P(RESP,$C(9),J) Q:ST=""
 ...I ST["status",ST["success" S OK=1,END=1 Q
 ...I ST["status",ST["failed" S OK=0,ER="",ER1="INTERNET REFUND FAILED",END=1 Q
 ...I ST["status",ST["pending",SHSTA<3 H 2 G CYCSTA
 ;
 N DZ S DZ=$$^W4DZ
 ;
 N NCA I $G(VT)="V" S NCA=$$GET^W4GTVCH(HZM,NOM,"V","NCA")
 ;
 I $G(ER1)'="" S ER1="! "_ER1_" : ERROR INTERNET REFUND "
 ;         1       2         3         4       5      6        7         8       9        10       11
 N ST S ST=OK_"\"_SUM_"\"_$G(NCA)_"\"_TRID_"\"_ER_"\"_ER1_"\"_REFID_"\"_MNL_"\"_NAME_"\"_SIBA1_"\"_$H
 ;
 S $P(ST,"\",12)=DZ
 S @$$^W4GL("W4ZICRES")@(DZ,HZMN,HZM,VT,NOM)=ST
 S @$$^W4GL("W4ZICRESI")@(HZMN,HZM,VT,NOM)=ST
 ;
 Q OK_"~"_ER_"~!"_ER1_"~"_REFID_"~~"_+SUM
 ;
 ;
HB(TX) ;
 I $G(TX)="" Q ""
 S TX=$$RPL^%L1FRM(TX,"%20"," ")
 S TX=$$INVH^%L1FRM(TX)
 Q $$D2U^%L1CNV(TX) ; -- 21/7/26
 ;
RKV(ST,TX,HB) ;
 N VL S VL=$P(ST,""""_TX_""":",2) 
 S VL=$P(VL,",") 
 S VL=$P(VL,"]") 
 S VL=$P(VL,"}") 
 I $E(VL)="""" S VL=$E(VL,2,$L(VL)-1) 
 I $G(HB)="U" S VL=$$U2H^%L1CNV(VL)
 Q VL 
 ;
 ;
PROT(IND,VL) ; 
 N ZICPR S ZICPR=$$^W4GL("W4ZICPR")
 N A,DT,SH
 S DT=+$H
 ;
 I IND="HZM" D  Q
 .S SH=$O(@ZICPR@(DT,999999),-1)+1
 .S @ZICPR@(DT,SH,IND)="<b>"_VL_" --> "_HZM_"</b><>"_HZMN_" --> "_HZM
 ;
 I $E(IND,1,2)="FL" D  Q
 .O VL:(REWIND:READONLY)  
 .F  U VL R A Q:$ZEOF  D
 ..S SH=$O(@ZICPR@(DT,999999),-1)+1
 ..S @ZICPR@(DT,SH,IND)=A_"<>"_HZMN_" --> "_HZM 
 .C VL
 ; 
 I $E(IND,1,4)="RESP" D  Q
 .I $D(VL)#2 D
 ..S SH=$O(@ZICPR@(DT,999999),-1)+1
 ..S @ZICPR@(DT,SH,IND)=VL_"<>"_HZMN_" --> "_HZM
 .N N S N="" F  S N=$O(VL(N)) Q:N=""  D
 ..S SH=$O(@ZICPR@(DT,999999),-1)+1
 ..S @ZICPR@(DT,SH,IND)=$G(VL(N))_"<>"_HZMN_" --> "_HZM
 ;
 I IND="CMD" D  Q
 .N OK S OK=0
 .N N S N="" F  S N=$O(@$$^W4GL("W1CURL")@(DT,N),-1) Q:N=""  D  Q:OK
 ..I $D(@$$^W4GL("W1CURL")@(DT,N,"CMD"))#2 D  S OK=1
 ...S SH=$O(@ZICPR@(DT,999999),-1)+1
 ...S @ZICPR@(DT,SH,IND)=@$$^W4GL("W1CURL")@(DT,N,"CMD")_"<>"_HZMN_" --> "_HZM
 ...
 ...I $D(@$$^W4GL("W1CURL")@(DT,N+1,"ER"))#2 D
 ....S SH=$O(@ZICPR@(DT,999999),-1)+1
 ....S @ZICPR@(DT,SH,"ER")=@$$^W4GL("W1CURL")@(DT,N+1,"ER")_"<>"_HZMN_" --> "_HZM 
 ;
 S SH=$O(@ZICPR@(DT,999999),-1)+1
 S @ZICPR@(DT,SH,IND)=VL_"<>"_HZMN_" --> "_HZM
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
