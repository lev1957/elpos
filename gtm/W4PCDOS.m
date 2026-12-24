W4PCDOS(JB) ; [ 27.04.26 13:34 ] [ 25.03.26 10:35 ] [ 01.02.26 15:35 ] 
 N (JB)
 N $ZT S $ZT="k @$$^W4flag@(253) S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;;S ^AA("W4PCDOS","W4MYDVN")=$$^W4MYDVN
 D TV^W4MDP(6)
BG S GLD=$$^%L1GLD()
 I GLD="" H 1 G BG
 S P1PCDOS=0 D ^W4IN,^%L1LJ
 I $$^%L1FLAG($$^W4flag_"(253)") Q
 ;
 S FLRSTG=-1
CYC ;----------------- MAIN LOOP -------------------------------------
 ;
 I $$TRICKER^W4PRM!$$TEAV^W4PRM D TRICKSTAT
 I $$AUTOUT^W4PRM D ^W4AUTOUT
 ;
 I '$G(@$$flag@(253)) S @$$flag@(253)=$J
 S P1PCDOS=$G(P1PCDOS)+1
 I '(P1PCDOS#50),$$^%L1FLAG($$flag_"(253)") Q
 I $D(@$$^W4GL("STLOOP")@("PC")) K @$$flag@(253) Q
 ;
 D
 .N TK,RF,MAX
 .S MAX=24*60*10
 .S TK=$G(@$$^W4GL("W4HBMAS")@("TOKEN","TIME"))
 .S RF=$G(@$$^W4GL("W4HBMAS")@("REFRESH","TIME"))
 .D
 ..I RF,$$DIF^%L1TIME($H,RF)>MAX,'$D(@$$^W4GL("W4HBMAS")@(+$H,"TRY")) D GETTOKEN^W4HBMAS Q
 ..I TK,$$DIF^%L1TIME($H,TK)>MAX,'$D(@$$^W4GL("W4HBMAS")@(+$H,"TRY")) D GETTOKEN^W4HBMAS Q
 .S @$$^W4GL("W4HBMAS")@(+$H,"TRY")=$H
 ;
 D
 .N SHAA S SHAA=$ZD($H,"24:60")
 .N SHAA1 S SHAA1=SHAA*3600
 .I $$PAPJ^W4PRM,$$MZSM^W4PRM,'$D(@$$^W4GL("W4CSHLVL")@(+$H,SHAA1)) D
 ..N RES S RES=$$LEVELS^W4CASHC(+$H,SHAA1)
 ;
 D SEND2RSTG
 ;
 D READIT4NET
 ;
 D ZAUTO
 ;
 I +$$T^%L1TIME($H)=3,$$NEWMLY^W4PRM,$G(@$$^W4GL("W3PRM")@("NOVWOLD")) D
 .I '$G(@$$^W4GL("W4TMPPAR")@(+$$^W4DZ)) D CRTMPPAR^W4MAIN(JB)
 ;
 D PRINTDLVALL
 ;
 D SEND
 ;
 I $$RSTGO^W4PRM,FLRSTG<0!(FLRSTG>100) D
 .N P1DZ S P1DZ=+$H ;$$^W4DZ; -- 17.06.25
 .D OPNJSN^W4RSTGSN(P1DZ,"wrk")
 .D WORK^W4RSTGSN(P1DZ) Q:'$G(EMPCONT)
 .D SEND^W4RSTGSN(P1DZ,"wrk")
 .S FLRSTG=0
 ;
 S FLRSTG=FLRSTG+1  
 ;
 ;
 S P1DZ=$$^W4DZ
 S FN=PATHM_"#Z"_$$^%L1DC($$^%L1DC(P1DZ,1),2)_".001"
 O FN:(APPEND)
 ;
 S N0="" F  S N0=$O(@$$PC@(N0)) Q:N0=""  D
 .S MAX=$O(@$$PC@(N0,99999),-1)
 .D DEFMDP(+N0)
 .S N1="" F I=1:1 S N1=$O(@$$PC@(N0,N1)) Q:N1=""  Q:N1>MAX  H:'(I#40) 1 D
 ..I $G(@$$PC@(N0,N1))[$C(10,10,10,10,10) K ^(N1) Q
 ..N ST S ST=$G(@$$PC@(N0,N1))
 ..N I F I="R","RL","P","BEEP" S ST=$$RPL^%L1FRM(ST,%MDP(I),"")
 ..S ST=$$RPL^%L1FRM(ST,$C(13),"")
 ..S ST=$$RPL^%L1FRM(ST,$C(10),"<E><BR><E>")
 ..U FN W +N0_":"_ST,! K @$$PC@(N0,N1)
 ;
 C FN
 ;
 D RSTRN
 ;
 H 1 G CYC
 ;
 ;----------------------------------------------------------------------
 ;
VIDEO I $G(@$$^W4PRM@("VIDEO"))=1 D
 .N PORT,I,N0,N1,MAX,%MDP,WRTO S PORT=$G(^("VIDEO","PORT"))
 .I PORT<51!(PORT>54),$D(@$$^W4DEV@(PORT))#2 S WRTO=@$$^W4DEV@(PORT) O WRTO
 .I PORT'<51&(PORT'>54) D
 ..S WRTO=$G(@$$^W4PRM@("VIDEO","DIR"))_"#V"_$$^%L1DC(P1DZ,2)
 ..O WRTO:(APPEND)
 .S N0="" F  S N0=$O(^[$$^%L1GLD]pcv(N0)) Q:N0=""  D
 ..S MAX=$O(^[$$^%L1GLD]pcv(N0,99999),-1)
 ..D DEFMDP(+N0)
 ..S N1="" F I=1:1 S N1=$O(^[$$^%L1GLD]pcv(N0,N1)) Q:N1=""  Q:N1>MAX  H:'(I#40) 1 D
 ...N ST S ST=$G(^(N1))
 ...I ST[$C(10,10,10,10,10) K ^(N1) Q
 ...N I F I="B","N","R","RL","P","BEEP" S ST=$$RPL^%L1FRM(ST,$G(%MDP(I)),"")
 ...U WRTO W +N0_"\"_$P(ST,"\")_"\"_$$^%L1DC($P(ST,"\",2),1)_"\"_$$T^%L1TIME($P($P(ST,"\",2),",",2))_"\"_$P(ST,"\",3)_"\"_$$D2W^%L1PCEX($P(ST,"\",4,200)),!
 ...K ^[$$^%L1GLD]pcv(N0,N1)
 .C WRTO
 ;
VIDEO2 I $G(@$$^W4PRM@("VIDEO"))=2 D
 .N PORT,I,N0,N1,MAX,%MDP,WRTO S PORT=$G(^("VIDEO","PORT")) Q:'PORT
 .I PORT<51!(PORT>54) Q:'$D(@$$^W4DEV@(PORT))  S WRTO=@$$^W4DEV@(PORT) O WRTO
 .I PORT'<51&(PORT'>54) D
 ..S WRTO=$G(@$$^W4PRM@("VIDEO","DIR"))_"#V"_$$^%L1DC(P1DZ,2)_".2"
 ..O WRTO:(APPEND)
 .S MAX=$O(^[$$^%L1GLD]pcv2(999999),-1)
 .S N1="" F I=1:1 S N1=$O(^[$$^%L1GLD]pcv2(N1)) Q:N1=""  Q:N1>MAX  H:'(I#40) 1 D
 ..N ST,ST1 S ST=$G(^(N1)),ST1=$P(ST,"~",5)
 ..U WRTO W $P(ST,"~")_"~"_$$^%L1DC($P(ST,"~",2),1)_"~"_$$T^%L1TIME($P($P(ST,"~",2),",",2))_"~"_$P(ST,"~",3,4)_"~"_ST1,!
 ..K ^[$$^%L1GLD]pcv2(N1)
 .C WRTO
 ;
RESTOLD(STAM)
 Q +$G(@$$^W4PRM@("RESTORAN","OLD"))
 ;
RSTRN ;
 I $$RESTORAN^W4PRM D  Q
 .N PORT,I,N0,N1,MAX,%MDP
 .I $$RESTOLD D OPN I 'OK H 5 D CDEV Q
 .N GL S GL=$$GL^W4RSTRN
 .S MAX=$O(@GL@(999999),-1)
 .;
 .S N1="" F I=1:1 S N1=$O(@GL@(N1)) Q:N1=""  Q:N1>MAX  H:'(I#40) 1 D
 ..N ST S ST=$G(^(N1))
 ..D
 ...I $$RESTOLD D  Q
 ....D UDEV W ST,!
 ...;
 ...D SET^W4RSTRN(ST)
 ..
 ..K @GL@(N1)
 .
 .I $$RESTOLD D CDEV
 ;
CONCEP ;
 I $G(@$$^W4PRM@("CONCEPTIC")) D
 .N PORT,I,N0,N1,MAX,%MDP
 .D OPCN I 'OK H 5 D CDEV Q
 .S MAX=$O(^[$$^%L1GLD]pccn(999999),-1)
 .S N1="" F I=1:1 S N1=$O(^[$$^%L1GLD]pccn(N1)) Q:N1=""  Q:N1>MAX  H:'(I#40) 1 D
 ..N ST S ST=$G(^(N1))
 ..D UDEV W ST,!
 ..K ^[$$^%L1GLD]pccn(N1)
 .D CDEV
 ;
 Q
 ;
 ;
DEFMDP(N) ;
 N P,M
 S M="" F  S M=$O(@$$^W4PRM@("MDP",M)) Q:M=""  D
 .S P=$P(^(M),"\",3) I P S P(P)=$P(^(M),"\")
 ;
 S M="" F  S M=$O(@$$^W4PLUK@(M)) Q:M=""  D
 .I $G(@$$^W4PLUK@(M,"LP")),$G(@$$^W4PLUK@(M,"LP","SUG")) D
 ..S P=@$$^W4PLUK@(M,"LP"),P(P)=$G(@$$^W4PLUK@(M,"LP","SUG"))
 ;
 I $D(P(N)) S SUG=P(N) D TV^W4MDP(SUG)
 Q
 ;
 ;
OPN ;
 I '$G(@$$^W4PRM@("RESTORAN","OLD")) Q
 S OK=0 K ERPC
 N ADDR,PORT
 S ADDR=$G(@$$^W4PRM@("RESTORAN","IP")),PORT=^("PORT")
 S ERPC=$$^%L2NALAN(ADDR,PORT)
 I $G(ERPC) D MSGPRER(ADDR,ERPC) S OK=0 Q
 S OK=1
 Q
 ;
OPCN ;
 S OK=0 K ERPC
 N ADDR,PORT
 Q:'$D(@$$^W4PRM@("CONCEPTIC","IP"))
 S ADDR=$G(@$$^W4PRM@("CONCEPTIC","IP")),PORT=^("PORT")
 S ERPC=$$^%L2NALAN(ADDR,PORT)
 I $G(ERPC) D MSGPRER(ADDR,ERPC) S OK=0 Q
 S OK=1
 Q
 ;
UDEV ;
 U "SCK$"_$J Q
 Q
 ;
CDEV ;
 C "SCK$"_$J Q
 Q
 ;
MSGPRER(ADDR,ER) ;
 I '$D(P1DZ) D ^W4IN
 Q:$D(@$$^W4GL("P1NOMDP")@(P1DZ))
 S %MSG=$J_": PRINT ERROR "_ADDR_" "_$$^%L1HB($$NMPR(ADDR))_" "_$$FUNC^%UCASE(ER) D ALL^W4PCPROG H 5 Q
 Q
 ;
NMPR(ADDR) ;
 I $G(ADDR)="" Q ""
 I '$D(@$$^W4DEVI@(ADDR)) Q ""
 N DEV S DEV=@$$^W4DEVI@(ADDR) I DEV="" Q ""
 Q $G(@$$^W4DEV@(DEV,"H"))
 ;
flag(STAM) ;
 Q $$^W4flag
 ;
PC(STAM) ;
 Q "^[$$^W3MAIN]PC"
 ;
ZAUTO ; 
 N ZAUTO S ZAUTO=$$ZAUTO^W4PRM I ZAUTO=""!(ZAUTO="00:00") Q
 D KILL^%W1PRM("LNG") ; -- 21.08.25
 D RESTDZ
 N P1DZ S P1DZ=$$^W4DZ
 N DAT S DAT=$ZD(P1DZ,"YYMMDD")
 ;
 I ZAUTO?2N1":"2N,ZAUTO'="00:00",$D(@$$^W4REF@(P1DZ))>9 D
 .;;I $D(@$$^W4GL("Z1")@(DAT)) Q
 .I 'ZAUTO,'$P(ZAUTO,":",2) Q
 .N OK S OK=0
 .N N S N=$O(@$$^W4REF@(P1DZ,""),-1)
 .I N,$G(^(N))'[",^" S OK=1
 .I P1DZ<$H,$$SGAUTOMZ^W4PRM S OK=1
 .Q:'OK
 .N TM S TM=ZAUTO*3600+($P(ZAUTO,":",2)*60)
 .N SEC S SEC=$P($H,",",2)
 .I SEC<TM Q
 .I SEC>(TM+1800) Q
 .S @$$^W4PRM@("ZBIG")=0
 .;
 .N OLDTIME S OLDTIME=$G(@$$^W4GL("W4ZAUTO")) ; -- 11/11/21 LEV
 .I $$DIF^%L1TIME($H,OLDTIME)<30 Q
 .N A I $$SGAUTOMZ^W4PRM S A=$$CLOSECASH^W4CLSDAY
 .S @$$^W4GL("W4ZAUTO")@($ZD($H,"YYMMDD 24:60"))=$$^W4SGYOM("Z","AUTO")
 .S @$$^W4GL("W4ZAUTO")=$H
 Q
 ;
RESTDZ ; 
 I '$D(@$$^W4GL("P1DZ")),'$D(@$$^W4GL("Z")@($H-1)),'$D(@$$^W4GL("Z")@(+$H)),$D(@$$^W4REF@($H-1))>9,'$D(@$$^W4REF@(+$H)) S @$$^W4GL("P1DZ")=$H-1
 Q
 ;
PRINTDLVALL ; 
 N DT,%ARG
 N PRINTALL S PRINTALL=$$PRINTALL^W4PRM I PRINTALL=""!(PRINTALL="00:00") Q
 S DT=$$^W4DZ
 K @$$^W4MAIN("VIB")
 S DRC=1
 N MEDT,ADDT
 S (MEDT,ADDT)=DT+1
 S %ARG("TIMESORT")=1
 S %ARG("NOSENDEDORDS")=1
 S %ARG("NOPAIDORDS")=1
 S %ARG("PAIDORDS")=1
 S %ARG("FUTUREORDS")=1
 S %ARG("TAW")=1
 ;
 D CRVIB^W4DLVORD(1)
 ;
 I PRINTALL?2N1":"2N,PRINTALL'="00:00",'$D(@$$^W4GL("W4PA")@(DT)) D
 .I 'PRINTALL,'$P(PRINTALL,":",2) Q
 .N TM S TM=PRINTALL*3600+($P(PRINTALL,":",2)*60)
 .N SEC S SEC=$P($H,",",2)
 .I SEC<TM Q
 .I SEC>(TM+1800) Q
 .D PRINTALLORDS^W4DLVORD(1)
 .S @$$^W4GL("W4PA")@(DT)=$ZD($H,"YYMMDD 24:60")
 Q
 ;
READIT4NET ; 
 I '$G(@$$^W4PRM@("IT4NET")) Q
 N DIR S DIR=$G(@$$^W4PRM@("IT4NET","DIR"))
 I DIR="" S DIR="/tmp/"
 N FILE S FILE=DIR_"w4it4net"
 D GL^W3ASK
 D READFILE^W3ASKGET(FILE,GL)
 ;
 I $D(@GL)<10 Q
 N IT4NET S IT4NET=""
 D IT4WEB^W3ASKIT(GL)
 K @GL
 ZSY "rm "_FILE
 Q
 ;
SEND ; 
 I $$DELIS^W4PRM D 
 .N DT S DT=$$^W4DZ 
 .N TM S TM=$P($H,",",2) 
 .I '$D(@$$^W4GL("W4THNSND")@(DT)),TM>(22*3600),TM<(23*3600) D 
 ..N DAT S DAT=$ZD(DT+1,"DD.MM.YY") 
 ..D ^W4THNSND(DAT)
 ..S @$$^W4GL("W4THNSND")@(DT)=$H_"\"_DAT
 Q
 ;
TRICKSTAT ; 
 N DZ S DZ=$$^W4DZ 
 N N S N="" F  S N=$O(@$$^W4REF@(DZ,N)) Q:N=""  D
 .I $$HZM^W4MSD(N) Q
 .I $$DEL^W4DEL(N) Q
 .I $$^W4HZMH(N) Q
 .
 .I $$TRICKER^W4PRM D
 ..N TMPREP S TMPREP=$G(@$$^W4ORD@(N,"TRICKPREP"))
 ..I TMPREP,'$D(@$$^W4ORD@(N,"TRICKWAIT")),$$DIF^%L1TIME($H,TMPREP,1)>$G(@$$^W4PRM@("TRICKWAIT"),450) J ^W4TRICKR(JB,N,"WAIT")
 .
 .I $$TEAV^W4PRM D
 ..I $$TAKEAWAY^W4HZMST(N) Q
 ..N TMPREP S TMPREP=$G(@$$^W4ORD@(N,"TEAVPREP"))
 ..I TMPREP,'$D(@$$^W4ORD@(N,"TEAVREADY")),$$DIF^%L1TIME($H,TMPREP,1)>$G(@$$^W4PRM@("TEAV","READY"),450) J ^W4TVSND(JB,N,"READY")
 Q
 ;
 ; 
SEND2RSTG ; 
 N RSTGTM S RSTGTM=$G(@$$^W4PRM@("RSTGTIME"))
 I $$RSTGO^W4PRM,RSTGTM D
 .I RSTGTM[":" S RSTGTM=RSTGTM*3600+($P(RSTGTM,":",2)*60)
 .I $$DIF^%L1TIME($P($H,",",2),RSTGTM)<0 Q
 .N LASTDT S LASTDT=$O(@$$^W4GL("Z")@(99999),-1) Q:LASTDT=""
 .I $G(@$$^W4GL("W4RSTGPR"))'=LASTDT D
 ..D ^W4RSTGSN(+$G(JB),LASTDT)
 ..S @$$^W4GL("W4RSTGPR")=LASTDT
 Q
 ;
RCVGIB ; 
 N RCVGIB S RCVGIB=$G(@$$^W4GL("RCVGIB")) I RCVGIB=""!(RCVGIB="00:00") Q
 ;
 N TM S TM=RCVGIB*3600+($P(RCVGIB,":",2)*60)
 N SEC S SEC=$P($H,",",2)
 ;
 I SEC<TM Q
 I SEC>(TM+180) Q
 ;
 N OLDTIME S OLDTIME=$G(@$$^W4GL("RCVGIB")@("LAST"))
 I $$DIF^%L1TIME($H,OLDTIME)<30 Q
 ZSY "/home/gtmuser/igib/scp4iall"
 S @$$^W4GL("RCVIGIB")@($ZD($H,"YYMMDD 24:60"))=$ZSY
 S @$$^W4GL("RCVIGIB")@("LAST")=$H
 ZSY "/home/gtmuser/gib/scp4all"
 S @$$^W4GL("RCVGIB")@($ZD($H,"YYMMDD 24:60"))=$ZSY
 S @$$^W4GL("RCVGIB")@("LAST")=$H
 Q
 ;
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
