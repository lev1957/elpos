P1PCDOS ;                          [ 18.06.12 20:09 ] [ 24.02.12 14:05 ] [ 18.09.11 11:17 ]
 N
 S $ZT="k ^flag(253) S $ZT="""",zr=$R ZG "_$ZL_":SVER^%L1X"
 D ^PLUINP D TV^P1MDP(6)
BG S GLD=$$^%L1GLD()
 I GLD="" H 1 G BG
 N FN
 S P1PCDOS=0 D ^P1IN,^%L1LJ
 I $$^%L1FLAG("^flag(253)") Q
 ;
CYC ;----------------- MAIN LOOP -------------------------------------
 ;
 I '$G(^flag(253)) S ^flag(253)=$J
 S P1PCDOS=$G(P1PCDOS)+1
 I '(P1PCDOS#50),$$^%L1FLAG("^flag(253)") Q
 I $D(^STLOOP("PC")) K ^flag(253) Q
 I $G(^SYNCTIME)="?" S ^SYNCTIME=$H
 ;
 S P1DZ=$$^W4DZ
 ;
 I $D(^PC)<10 H 1 G RCVFILES
 ;
 S FN=PATHM_"#Z"_$$^%L1DC($$^%L1DC(P1DZ,1),2)_".001"
 O FN:(APPEND)
 ;
 S N0="" F  S N0=$O(^PC(N0)) Q:N0=""  D
 .S MAX=$O(^PC(N0,99999),-1)
 .D DEFMDP(+N0)
 .
 .S N1="" F I=1:1 S N1=$O(^PC(N0,N1)) Q:N1=""  Q:N1>MAX  H:'(I#40) 1 D
 ..I $G(^PC(N0,N1))[$C(10,10,10,10,10) K ^(N1) Q
 ..N ST S ST=^PC(N0,N1)
 ..N I F I="R","RL","P","BEEP" S ST=$$RPL^%L1FRM(ST,%MDP(I),"")
 ..S ST=$$RPL^%L1FRM(ST,$C(13),"")
 ..S ST=$$RPL^%L1FRM(ST,$C(10),"<E><BR><E>")
 ..U FN W +N0_":"_ST,! K ^PC(N0,N1)
 ;
 C FN
 ;
 H 1 G CYC
 ;----------------------------------------------------------------------
 ;
RCVFILES ;
 I $G(^P1PRM("MRKZ"))="S",$$FTP D
 .I $$PRIEM("PARSEND")
 .
 .I $$PRIEM("p1sendm",1)
 .N N,N1 S N="" F  S N=$O(^p1sendm(N)) Q:N=""  D
 ..S N1=N I $E(N)'="^" S N1="^"_N
 ..K @N1
 ..M @N1=^p1sendm(N) K ^p1sendm(N)
 ..I N1["PRTNOSND" D
 ...N N S N="" F  S N=$O(^PRTNOSND(N)) Q:N=""  D
 ....I $D(^PAR(N)) M ^PRTNO(N)=^PRTNOSND(N) D
 .....M ^PRTNOSNA($H,N)=^PRTNOSND(N) K ^PRTNOSND(N)
 .
 .I $$PRIEM("LKHSEND") D
 ..N MRK S MRK=$$^%L1MRK("")
 ..N LKH S LKH="" F  S LKH=$O(^LKHSEND(MRK,LKH)) Q:LKH=""  D
 ...D CR^P1TR2L(MRK,LKH) K ^LKHSEND(MRK,LKH)
 ;
 I $$PRIEM("MSGSEND")
 ;
 L +^L1RCV:1
 I $$PRIEM("L1RCV",1) D
 .I $D(^L1RCV("PROG")) D @("^"_^L1RCV("PROG"))
 L -^L1RCV ; K ^L1RCV
 ;
 S FLP=$G(^PL("SND","DIRCV"))_"P1HZ3_*"
 S FLP=$ZSEARCH(FLP)
 S SNIF=$P(FLP,".",2)
 I $$PRIEM(FLP) D ^P1HZ3HZ(SNIF)
 ;
 ;
 I $G(^P1PRM("MRKZ"))="M",$$FTP D  ; --- MI MERKAZ ROSHI
 .S FLP=$G(^PL("SND","DIRCV"))_"PLUMRK0.*"
 .S FLP=$ZSEARCH(FLP)
 .I $$PRIEM(FLP)
 .
 .S FLP=$G(^PL("SND","DIRCV"))_"Z1MRK0.*"
 .S FLP=$ZSEARCH(FLP)
 .I $$PRIEM(FLP)
 .N IND S IND=+$H_$TR($J($P($H,",",2),5)," ",0)
 .D RCV^P1RCVD($P(FLP,".",2))
 .
 .S FLP=$G(^PL("SND","DIRCV"))_"P1HL3_*"
 .S FLP=$ZSEARCH(FLP)
 .I '$$PRIEM(FLP) Q
 .N LKH,HZM D ^KLINIT
 .S LKH="" F  S LKH=$O(^P1HL30(LKH)) Q:LKH=""  D  M ^P1HL3(LKH)=^P1HL30(LKH) K ^P1HL30(LKH)
 ..S HZM="" F  S HZM=$O(^P1HL30(LKH,HZM)) Q:HZM=""  D
 ...N CUSN,DATE,SUM,NUMBER,CODDOC,COD
 ...S CUSN=LKH,NUMBER=HZM
 ...I $G(^P1EZL(LKH)) S CUSN=^P1EZL(LKH)
 ...N A S A=$G(^P1HL30(LKH,HZM))
 ...M ^P1HL1(LKH,HZM)=^P1HL30(LKH,HZM)
 ...S ^P1HL1I(HZM,LKH)=""
 ...S DATE=$$^%L1DC($P(A,"*"),2)
 ...S SUM=$P(A,"*",2)
 ...S CODDOC="HZ"
 ...S COD="0H"
 ...D ^KLUP
 ;
 I $G(^PL("BACKUP")) D BACKUP^P1PC
 ;
 ;
VIDEO I $G(^P1PRM("VIDEO"))=1 D
 .N PORT,I,N0,N1,MAX,%MDP,WRTO S PORT=$G(^("VIDEO","PORT"))
 .I PORT<51!(PORT>54),$D(@$$^W4DEV@(PORT)) S WRTO=@$$^W4DEV@(PORT) O WRTO
 .I PORT'<51&(PORT'>54) D
 ..S WRTO=$G(^P1PRM("VIDEO","DIR"))_"#V"_$$^%L1DC(P1DZ,2)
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
VIDEO2 I $G(^P1PRM("VIDEO"))=2 D
 .N PORT,I,N0,N1,MAX,%MDP,WRTO S PORT=$G(^("VIDEO","PORT")) Q:'PORT
 .I PORT<51!(PORT>54) Q:'$D(@$$^W4DEV@(PORT))  S WRTO=@$$^W4DEV@(PORT) O WRTO
 .I PORT'<51&(PORT'>54) D
 ..S WRTO=$G(^P1PRM("VIDEO","DIR"))_"#V"_$$^%L1DC(P1DZ,2)_".2"
 ..O WRTO:(APPEND)
 .S MAX=$O(^[$$^%L1GLD]pcv2(999999),-1)
 .S N1="" F I=1:1 S N1=$O(^[$$^%L1GLD]pcv2(N1)) Q:N1=""  Q:N1>MAX  H:'(I#40) 1 D
 ..N ST,ST1 S ST=$G(^(N1)),ST1=$P(ST,"~",5)
 ..U WRTO W $P(ST,"~")_"~"_$$^%L1DC($P(ST,"~",2),1)_"~"_$$T^%L1TIME($P($P(ST,"~",2),",",2))_"~"_$P(ST,"~",3,4)_"~"_ST1,!
 ..K ^[$$^%L1GLD]pcv2(N1)
 .C WRTO
 ;
RSTRN ;
 I $G(^P1PRM("RESTORAN")) D
 .N PORT,I,N0,N1,MAX,%MDP
 .D OPN I 'OK H 5 D CDEV Q
 .N GL S GL=$$GL^W4RSTRN
 .S MAX=$O(@GL@(999999),-1)
 .S N1="" F I=1:1 S N1=$O(@GL@(N1)) Q:N1=""  Q:N1>MAX  H:'(I#40) 1 D
 ..N ST S ST=$G(^(N1))
 ..D UDEV W ST,!
 ..K @GL@(N1)
 .D CDEV
 ;
CONCEP ;
 I $G(^P1PRM("CONCEPTIC")) D
 .N PORT,I,N0,N1,MAX,%MDP
 .D OPCN I 'OK H 5 D CDEV Q
 .S MAX=$O(^[$$^%L1GLD]pccn(999999),-1)
 .S N1="" F I=1:1 S N1=$O(^[$$^%L1GLD]pccn(N1)) Q:N1=""  Q:N1>MAX  H:'(I#40) 1 D
 ..N ST S ST=$G(^(N1))
 ..D UDEV W ST,!
 ..K ^[$$^%L1GLD]pccn(N1)
 .D CDEV
 ;
 H 1 G CYC
 ;
 ;
DEFMDP(N) ;
 N P,M
 S M="" F  S M=$O(^P1PRM("MDP",M)) Q:M=""  S P=$P(^(M),"\",3) I P S P(P)=$P(^(M),"\")
 S M="" F  S M=$O(^PLUK(M)) Q:M=""  I $G(^PLUK(M,"LP")),$G(^PLUK(M,"LP","SUG")) S P=^PLUK(M,"LP"),P(P)=$G(^PLUK(M,"LP","SUG"))
 I $D(P(N)) S SUG=P(N) D TV^P1MDP(SUG)
 Q
PRIEM(FL,PRKILL)
 N OKP S OKP=0
 I '$D(^PL("SND","DIRCV")) S ^PL("SND","DIRCV")="/home/lev/"
 N FLP S FLP=FL I FL'["/" S FLP=$G(^PL("SND","DIRCV"))_FL
 I $$^%L1ZOS(10,FLP)>0 H 4 I $$^%L1ZOS(10,FLP_".END")>0 D
 .I $G(PRKILL),FL'["/",FL'["." K @("^"_FL)
 .I $$GR^%L1G2F(FLP) S OKP=1
 .I 'OKP D  Q
 ..I FLP["P1HL3_"!(FLP["P1HZ3_") D MVER,MVERE
 .I FLP["P1HL3_" ZSY "mv "_FLP_" "_$P(FLP,"_")_"A_"_$P(FLP,"_",2)
 .I FLP["P1HZ3_" ZSY "mv "_FLP_" "_$P(FLP,"_")_"A_"_$P(FLP,"_",2)
 .I $$^%L1ZOS(2,FLP),$$^%L1ZOS(2,FLP_".END")
 .I $$^%L1ZOS(10,FLP)>0 D MVER
 .I $$^%L1ZOS(10,FLP_".END")>0 D MVERE
 I $$^%L1ZOS(10,FLP)<0,$$^%L1ZOS(10,FLP_".END")>0 D
 .ZSY "rm "_FLP_".END"
 Q OKP
 ;
FTP(STAM) ;
 I $$^%L1ISFTP("P1PCDOS") Q 1
 Q 0
 ;
MVER ZSY "mv "_FLP_" "_$P(FLP,"_")_"E_"_$P(FLP,"_",2) Q
MVERE ZSY "mv "_FLP_".END "_$P(FLP,"_")_"E_"_$P(FLP,"_",2)_".END" Q
 Q
 ;
OPN ;
 S OK=0 K ERPC
 N ADDR,PORT
 S ADDR=^P1PRM("RESTORAN","IP"),PORT=^("PORT")
 S ERPC=$$^%L2NALAN(ADDR,PORT)
 I $G(ERPC) D MSGPRER(ADDR,ERPC) S OK=0 Q
 S OK=1
 Q
OPCN ;
 S OK=0 K ERPC
 N ADDR,PORT
 Q:'$D(^P1PRM("CONCEPTIC","IP"))
 S ADDR=^P1PRM("CONCEPTIC","IP"),PORT=^("PORT")
 S ERPC=$$^%L2NALAN(ADDR,PORT)
 I $G(ERPC) D MSGPRER(ADDR,ERPC) S OK=0 Q
 S OK=1
 Q
 ;
UDEV ;
 U "SCK$"_$J Q
 Q
CDEV ;
 C "SCK$"_$J Q
 Q
 ;
MSGPRER(ADDR,ER) ;
 I '$D(P1DZ) D ^P1IN
 Q:$D(^P1NOMDP(P1DZ))
 S %MSG=$J_": PRINT ERROR "_ADDR_" "_$$^%L1HB($$NMPR(ADDR))_" "_$$FUNC^%UCASE(ER) D ALL^P1PC H 5 Q
 Q
 ;
NMPR(ADDR) ;
 I $G(ADDR)="" Q ""
 I '$D(@$$^W4DEVI@(ADDR)) Q ""
 N DEV S DEV=@$$^W4DEVI@(ADDR) I DEV="" Q ""
 Q $G(@$$^W4DEV@(DEV,"H"))
