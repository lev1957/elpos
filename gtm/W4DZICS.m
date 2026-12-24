W4DZICS ; -- DOH ZICUIM MI ATAR LE KUPA [ 17.09.26 12:29 ] [ 
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 K %L1PC
 S %REPN("TRH","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 ;
 K @$$^%W1GLPRM
 S @$$^%W1GLPRM@("BEGIN")=1
 S @$$^%W1GLREP@("MIUN","PROG")="PREP^W4DZICS"
 M @$$^%W1GLPRM@("REPN")=%ARG("REPN")
 Q
 ;
 ;
PREP ;
 N (JB,%ARG,%REM,METRH,ADTRH,%L1PC,%REPN,PRTN)
 D VRM K @VRM
 S MEDATH=$$^%L1DC(METRH,3)
 S ADDATH=$$^%L1DC(ADTRH,3)
 ;
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 S GL=$$^W4GL("W4ZICD")
 ;
 F DT=MEDATH:1:ADDATH D
 .I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) Q
 .S HZM="" F  S HZM=$O(@GL@(DT,HZM)) Q:HZM=""  I $D(@$$^W4ORD@(HZM)) D
 ..D SETVRM(DT,HZM)
 ;
 Q
 ;
 ;
SETVRM(DT,N) ;
 I $$HZM^W4MSD(N) Q
 I $$^W4HZMH(N) Q
 I $$I^W4PIZUL(N) Q
 ;
 N A,B,ER,ER1,OK,SUM,REFID,HZMBIT
 D VRM
 ;
 N GLC S GLC=$$^W4ORD_"("_N_",""CB"")"
 ;
 I $D(@$$^W4GL("W4ZICER")@(N)) D  Q
 .N B,HZMBIT,SUM
 .S B=$G(^(N))
 .S OK=0,ER=$P(B,"\")
 .S HZMBIT=$P(B,"\",2)
 .S SUM=$P(B,"\",3)
 .I ER'="" S ER1=$$TV^%W1DICT($$^%W1LNG,ER) 
 .S REFID=$G(@$$^W4ORD@(N,"TRIDMZ"))_";"_$G(@$$^W4ORD@(N,"TRIDCA"))
 .I $E(REFID)=";" S REFID=$E(REFID,2,255)
 .I $E(REFID,$L(REFID))=";" S REFID=$E(REFID,1,$L(REFID)-1)
 .S B="0\["_SUM_"]\"_REFID_"\"_ER_"\"_ER1_"\"_HZMBIT
 .S VT="-",NOM=1
 .S @VRM@(DT,N,VT,NOM)=B
 ;
 N VT S VT="" F  S VT=$O(@GLC@(VT)) Q:VT=""  D
 .S NOM="" F  S NOM=$O(@GLC@(VT,NOM)) Q:NOM=""  I NOM D
 ..N A S A=$G(^(NOM))
 ..S (ER,ER1)=""
 ..N OK S OK=1
 ..
 ..S (REFID,HZMBIT)=""
 ..S HZMBIT=$G(@$$^W4GL("W4ZICI")@(N))
 ..I HZMBIT S REFID=$$GET^W4GTVCH(HZMBIT,NOM,VT,"TRID")
 ..S SUM=$P(A,"*",$S(VT="V":7,VT="ASR":4,1:1))
 ..S SUM=$J(SUM,2,2)
 ..S B=OK_"\"_SUM_"\"_REFID_"\"_ER_"\"_ER1_"\"_HZMBIT
 ..S @VRM@(DT,N,VT,NOM)=B
 Q
 ;
 ;
TRH I DT<METRH S OK=0 Q
 I DT>ADTRH S OK=2 Q
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) S OK=0 Q
 ;
 S TRH=$$^%L1DC(DT,1)
 Q
 ;
 ;
NOM ;
 I SUGT'="",MESUGT?1U.U,ADSUGT?1U.U,SUGT'=MESUGT,SUGT'=ADSUGT S OK=0 Q
 I MEHZM,HZM<MEHZM S OK=0 Q
 I ADHZM,HZM>ADHZM S OK=0 Q
 N A S A=$G(@GLOB)
 S OKZIC=$P(A,"\")
 I MEOKZIC,OKZIC<MEOKZIC S OK=0 Q
 I ADOKZIC,OKZIC>ADOKZIC S OK=0 Q
 ;;S NAME=$P(A,"\",9)
 S x1=$P(A,"\",6) ; -- HZMBIT
 S x2=$P(A,"\",3) ; -- TRID
 S x3=$P(A,"\",2) ; -- SUM
 S x4=$P(A,"\",5) ; -- ER1
 Q
 ;
VRM ; 
 S VRM=$$^W4MAIN("VRM") 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
