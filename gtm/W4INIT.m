W4INIT ;                                            [ 26.03.24 12:06 ] [ 08.10.14 09:07 ] [ 18.06.12 20:14 ] 
 N (JB,%REM,%ARG)
 D ^W4IN
 D KILL
 I $G(@$$^W4PRM@("SHVA"))<0 S @$$^W4PRM@("SHVA")=-@$$^W4PRM@("SHVA")
 S @$$^W4GL("P1LOAD")@($H)=""
 ;
 I '$D(@$$^W4GL("PLUTOTI")) D
 .S DAT="" F  S DAT=$O(@$$^W4GL("PLUTOT")@(DAT)) Q:DAT=""  D
 ..S MRK="" F  S MRK=$O(@$$^W4GL("PLUTOT")@(DAT,MRK)) Q:MRK=""  D
 ...S PAR="" F  S PAR=$O(@$$^W4GL("PLUTOT")@(DAT,MRK,PAR)) Q:PAR=""  D
 ....I '$D(@$$^W4GL("PLUTOTI")@(PAR,MRK,DAT)) S ^(DAT)=""
 ;
 S FIRST=1
 ;
 F I=-99:1:-1 K @$$^W4PC@(I)
 S N="" F  S N=$O(@$$^W4GL("P1JRN")@(N)) Q:N=""  I N<($H-30) K @$$^W4GL("P1JRN")@(N)
 ;
 I $G(@$$^W4GL("VIZA")@("DT"))'=+$H S N="" F  S N=$O(@$$^W4GL("VIZA")@(N)) Q:N=""  D
 .I $$^%L1DC($P(^(N),"?"),4)<($H-100) K @$$^W4GL("VIZA")@(N)
 S @$$^W4GL("VIZA")@("DT")=+$H
 ;
 I $D(@$$^W4PRM@("MRKZ")) D ^W4CRMRK
 ;
 ;--------------------
 S N=$H-100 F  S N=$O(@$$^W4GL("P1H")@(N)) Q:N=""  D
 .S VRD=$H-N
 .I VRD>40 K @$$^W4GL("OKVIZ")@(N)
 .I VRD>20 K @$$^W4GL("VIZER")@(N),@$$^W4GL("VIZLAST")@(N)
 .I VRD>40 K @$$^W4GL("TBAKDAT")@(N) ; ---------
 .Q
 ;
 I $D(@$$^W4GL("TRAN"))<10 S @$$^W4GL("UPD")=1
 S PATH=""
 S PATHM=$G(@$$^W4PL@("PATHM"))
 ;
O3 ;
 I $G(@$$^W4PRM@("JOMHL")) D ^W4JOMHL
 S DB=$$^%L1FLP($$DBNAME_"b.dat"),DTGIB=$P(DB,"^",3)
 I '$P(DB,"^",2) S DTGIB=0 ; LOF=0
 I DTGIB,$H-DTGIB<2 D
 .;-a rvea oexg` ieaib
 I $H-DTGIB>2 D
 .I DTGIB D
 ..;! eiykr ieaib rval `p . "_$$^%L1DC(DTGIB,1)_"-a rvea oexg` ieaib ++16,65,HH,I,R" X %XMSG
 ..;;I 'DTGIB S %SAY="   ! eiykr ieaib rval `p . `vnp `l ieaib uaew ++16,65,HH,I,R" X %XMSG
 .I '$D(@$$^W4GL("TRAN")),'$D(@$$^W4GL("P1BACKUP")@(+$H)),$P["/tty1" D ^W4BCKUP(JB)
O31 ;
 S REZ=0,H1=+$H
 ;
 I $G(@$$^W4PRM@("SHVA"))=2 D
 .K @$$^W4GL("HOSER")@(H1)
 .S PATH=$G(@$$^W4GL("PATH"))
 .D ^A2BLACK
 .N GL S GL=$$^W4GL("A2BLACK")
 .I $D(@$$^W4GL("HOSER")@(H1))!(REZ<0)!($G(@GL)'="OK") D  Q
 ..;;S %SAY="   ! DOS-n `ay mixhnxt zxarda d`iby ++10,57,HH,I" X %XMSG
 ..;;S %SAY="             `ayl xeciy aey rval `p ++11,57,HH,I" X %XMSG
 ..;;D TV^%L1RBUA(10,20,13,60)
 ..;;S %GET=" <ENTER> " D N^%L1GET Q
 .I REZ'<0 D
 ..S IN=-1 F  S IN=$N(@$$^W4GL("PLUK")@(IN)) Q:IN=-1  D
 ...S KUP=^(IN) S FITR=PATHM_"#TRAN."_$TR($J(KUP,3)," ",0)
 ...I $$^%L1ZOS(10,FITR)>0 O FITR C FITR:DELETE
 .S KUP=-1 F  S KUP=$N(@$$^W4GL("TRAN")@(KUP)) Q:KUP=-1  D
 ..S FITR=PATHM_"#TRAN."_$TR($J(KUP,3)," ",0) D OPEN Q:REZ<0
 ..S NN=-1 F  S NN=$N(@$$^W4GL("TRAN")@(KUP,NN)) Q:NN=-1  D  Q:$ZC>0
 ..U FITR S STR=$P(@$$^W4GL("TRAN")@(KUP,NN),"~",1) W STR_$C(13)
 .C FITR
 ;
 I '$D(@$$^W4GL("P1DZ")),$D(@$$^W4GL("TOTAL")) D
 .N SAH,LD,NP,SZ
 .S SAH=$TR($E(@$$^W4GL("TOTAL"),89,100)," ","")-$TR($E(@$$^W4GL("TOTAL"),107,118)," ","")*.01
 .S LD=$O(@$$^W4GL("Z1")@(""),-1) Q:'LD
 .S NP=$O(@$$^W4GL("Z1")@(LD,9999999),-1) Q:'NP
 .S SZ=$G(@$$^W4GL("Z1")@(LD,NP,"V",1))+$G(@$$^W4GL("Z1")@(LD,NP,"VD",1))
 .I +SZ'=+SAH D
 ..;;S %SAY=" "_$J(SAH,8,2)_" :             oexg` xeciya `""k  k""dq ++19,57,HH,I" X %XMSG
 ..;;S %SAY=" "_$J(SZ,8,2)_" : "_$$^%L1DC(LD,1)_"-n Z -a `""k k""dql mi`zn `l ++20,57,HH,I" X %XMSG
 ..;;S %SAY="              03-5225075 'lh c.y.x-l xywzdl `p ++21,57,HH,I" X %XMSG
 ..;;D TV^%L1RBUA(19,10,23,58)
 ..;;I '$$HZGTOUCH^%L2MOUSE,'$$^P1SSM(2) Q
 ..;;D ^%L1PRESS("jiyndl",23,72,24,78)
 ;
EN ;
 Q
KILL ;
 K @$$^W4GL("FLAG"),@$$^W4GL("KLINC"),@$$^W4GL("HBFL")
 K @$$^W4GL("P1RCVF"),@$$^W4PC@(54),@$$^W4PC@(-1)
 K @$$^W4GL("PC"),@$$^W4GL("mlyshl")
 K @$$^W4GL("PLUK")@(4)
 K @$$^W4GL("flag"),@$$^W4GL("flagio")
 K @$$^W4GL("STLOOP"),@$$^W4GL("A2TRAN"),@$$^W4GL("msgesi")
 K @$$GL^W4RSTRN
 Q
 ;
OPEN ;
 I $$^%L1ZOS(10,FITR)<0 S REZ=-1 Q
 S REZ=0 O FITR:(WRITE:NEWVERSION)
 Q
DBNAME(STAM) ;
 N GLD,DB S GLD=$$^%L1GLD
 S DB=$P(GLD,".gld")
 N PATH
 I $G(@$$^W4PRM@("DBB"))="" S PATH=$P(DB,"/",1,$L(DB,"/")-1)
 E  S PATH=@$$^W4PRM@("DBB")
 I DB["esi" Q PATH_"/user"
 Q DB
 
