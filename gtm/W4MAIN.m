W4MAIN(GLB,JBB) ; [ 31.12.26 12:56 ] [ 24.11.26 09:08 ] [ 19.11.26 08:39 ] 
 I $$^W4GLLIN Q "^"_GLB_"($J)"
 ;;N W1JB S W1JB=$P($$^%W1JB,".") ; -- 14/02/21
 N W1JB S W1JB=$$^%W1JB
 I $G(JBB) S W1JB=$G(JBB)
 Q "^["""_$$^W3MAIN_"""]"_GLB_"("""_W1JB_""")"
 ;
BG(GLB) ;
 N A S A=$$W4MAIN(GLB)
 Q $E(A,1,$L(A)-1)_","
 ;
 ;
INIT ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%W1ARG
 ;
 N TMPIZZA S TMPIZZA=$$^W4MAIN("TMPIZZA") K @TMPIZZA
 I $$SUPER^W3PRM J ^W4TMPWRD(JB)
 D BDKPIZZA("P1EZA")
 I '$G(@TMPIZZA) D BDKPIZZA("P1EZT")
 ;
 D ^W4BGBODY
 I $L($G(%ARG("LNG"))) D PUT^%W1PRM("LNG",%ARG("LNG"))
 I $L($G(%ARG("KBENG"))) D PUT^%W1PRM("KBENG",%ARG("KBENG"))
 D ^W4CSS
 ;
 I $G(@$$^W4PRM@("SHVA1"))="" S @$$^W4PRM@("SHVA1")=1
 I $G(@$$^W4PRM@("BIGVT"))="" S @$$^W4PRM@("BIGVT")=1
 I $G(@$$^W4PRM@("NOPCLOAZ"))="" S @$$^W4PRM@("NOPCLOAZ")=1
 I $G(@$$^W4PRM@("CVVTZ"))="" S @$$^W4PRM@("CVVTZ")=1
 I $G(@$$^W4PRM@("MUCHIT"))="" S @$$^W4PRM@("MUCHIT")=1500
 I $G(@$$^W4PRM@("MUCHITGR"))="" S @$$^W4PRM@("MUCHITGR")=300
 ;
 I $$PSWDRG^W4PRM D SVASKWHO^W4PRMGN(0) ;
 ;
 I $G(@$$^W4PRM@("NOMULTY"))="" D
 .I $G(@$$^W4PRM@("MULTY"))?1N S @$$^W4PRM@("NOMULTY")='@$$^W4PRM@("MULTY") Q
 .N DAT,DT S DAT=$P($$DATCB^W4HZMST(1)," ")
 .S DT=$$^%L1DC(DAT,3)
 .I DT<$$^%L1DC("01.10.18",3) S @$$^W4PRM@("NOMULTY")=1 Q
 .S @$$^W4PRM@("NOMULTY")=0
 ;
 I $G(@$$^W4GL("P1SL")@(-1))="",$$^%W1LNG="H" D
 .S @$$^W4GL("P1SL")@(-1)="zgwl"
 ;
 N N S N="" F  S N=$O(@$$^W4GL("NAME")@(N)) Q:N=""  D
 .N A S A=$G(^(N,1))
 .I A?.P1A.E M @$$^W4GL("NAME0")@(N)=@$$^W4GL("NAME")@(N)
 ;
 K @$$^W4MAIN("devp") D INIT^W4MYDVN
 ;
 N MYDVN S MYDVN=$$^W4MYDVN
 S ^[$$^W3MAIN]devpi(MYDVN)=JB
 ;
 K ^[$$^W3MAIN]TMPMLZ(JB),^[$$^W3MAIN]TMPS(JB)
 K @$$^W4PARCAT ; --- 19.12.17
 ;
 D KILL^%W1PRM("KUP")
 D KILL^%W1PRM("W4BO")
 D KILL^%W1PRM("DLVCSR"),KILL^%W1PRM("NMB")
 D KILL^%W1PRM("HZM"),KILL^%W1PRM("IFRURSH")
 D KILL^%W1PRM("SISALL")
 ;
 D PUT^%W1PRM("IFRUR",0)
 D:+$G(MSD) PUT^%W1PRM("MSD",MSD)
 S:+$G(MSD)=0 MSD=$$GETP^%W1PRM("MSD")
 D:$G(%REM) PUT^%W1PRM("REM",%REM)
 D PUT^%W1PRM("ELPOS",1)
 D PUT^%W1PRM("PRKUP",1)
 I $G(%ARG("TABLET"))?1N D PUT^%W1PRM("TABLET",$G(%ARG("TABLET")))
 D PUT^%W1PRM("MGR",+$G(%ARG("MGR")))
 ;
 I $G(%ARG("MSDR"))?1N.N D
 .D PUT^%W1PRM("MSDR",%ARG("MSDR"))
 .D PUT^%W1PRM("MSDR0",%ARG("MSDR"))
 ;
 I $G(%ARG("MMCC"))'="" D
 .I $G(%ARG("MSD"))?1N.N D
 ..D PUT^%W1PRM("MSD0",%ARG("MSD"))
 .
 .D PUT^%W1PRM("MMCC",%ARG("MMCC"))
 .I %ARG("MMCC") D PUT^%W1PRM("CALLCENTER",.5)
 .I $$GETP^%W1PRM("MSDR0") D PUT^%W1PRM("MSDR",$$GETP^%W1PRM("MSDR0"))
 .I $$GETP^%W1PRM("MSD0") D PUT^%W1PRM("MSD",$$GETP^%W1PRM("MSD0"))
 ;
 D KILL^%W1PRM("ASHRAM")
 D KILL^%W1PRM("W4LKH")
 D KILL^%W1PRM("NMAP")
 D KILL^%W1PRM("MRKTO")
 D KILL^%W1PRM("W4CP")
 D KILL^%W1PRM("PRSNLSET")
 D KILL^%W1PRM("PRSNLMENU")
 D KILL^%W1PRM("PRSNLCUR")
 D KILL^%W1PRM("MNL")
 ;
 I '$G(%ARG("CALLCENTER")),$G(@$$^W4GL("CCPOS")@(MYDVN)) D
 .N A S A=@$$^W4GL("CCPOS")@(MYDVN)
 .S %ARG("CALLCENTER")=A
 ;
 I $G(%ARG("CALLCENTER"))'="" D
 .D PUT^%W1PRM("CALLCENTER",%ARG("CALLCENTER"))
 .D PUT^%W1PRM("ELPOS",$G(%ARG("CALLCENTER")))
 ;
 ;;I $$^W4DLVCSR,$D(@$$^W4GL("P1SL"))<10 S @$$^W4PRM@("SLAU")=1
 ;
 D ^W4SH2UL
 ;
 D ^W4SLK
 ;
 N TMRLD S TMRLD=$G(^|$$^W3MAIN|W4RLD)
 ;
 I $G(@$$^W4PRM@("MAINRLD")),$$DIF^%L1TIME($H,TMRLD)>120 D
 .D ^W4RLD ; -- 30/06/25
 .S ^|$$^W3MAIN|W4RLD=$H
 ;
 ;;I $G(@$$^WVG@("LKH")),$D(@$$^W4GL("W4VCI"))<10 D ^W4CRVCI
 ;
 J CRPLUTOTI(JB)
 ;
 I $$SLAU^W4PRM!$$PAPJ^W4PRM D SLAU
 I $G(@$$^W4PRM@("SHBAU"))!$$PAPJ^W4PRM D SHBAU
 ;
 I $D(@$$^W4GL("P1SETA"))<10 D
 .D CRSETI($$^W4GL("P1SETA"))
 ;
 S @$$^W4MDPSUG@(0)="DISPLAY"
 S @$$^W4MDPSUG@(1)="TM-U220"
 S @$$^W4MDPSUG@(6)="CBM-231"
 S @$$^W4MDPSUG@(8)="XP-80"
 S @$$^W4MDPSUG@(9)="CBM-231"
 ;
 I $$^%W1LNG="H" D
 .S @$$^W4GL("W4MAM")@(0)="n""rn `ll"
 .S @$$^W4GL("W4MAM")@(1)="n""rn mr"
 .
 .S @$$^W4GL("W4SUGT")@("V")="i`xy`.k" ;"i`xy` qihxk"
 .S @$$^W4GL("W4SUGT")@("MZ")="onefn"
 .
 .S @$$^W4GL("W4OK")@(0)="NOK"
 .S @$$^W4GL("W4OK")@(1)="OK"
 ;
 I '$D(@$$^W4GL("P1SBR")) D
 .S @$$^W4GL("P1SBR")@(1)="mr"
 .S @$$^W4GL("P1SBR")@(2)="ila"
 .S @$$^W4GL("P1SBR")@(3)="cva"
 .S @$$^W4GL("P1SBR")@(4)="hrn"
 .S @$$^W4GL("P1SBR")@(5)="daxd"
 ;
 I '$D(@$$^W4GL("W4DIAP")) D
 .S @$$^W4GL("W4DIAP")@(0)="mlek"
 .S @$$^W4GL("W4DIAP")@(1)="dtew/dcrqn"
 .S @$$^W4GL("W4DIAP")@(2)="migelyn"
 .S @$$^W4GL("W4DIAP")@(3)="TAW"
 ;
 I $G(%ARG("VIP")) D
 .N DEV S DEV=$O(@$$^W4DEV@(99999),-1)+1
 .S @$$^W4DEVI@(%REM)=DEV
 .S @$$^W4DEV@(DEV)=%REM
 .S @$$^W4DEV@(DEV,"H")="VIP"
 .M @$$^W4PLUK@(DEV)=@$$^W4PLUK@(1)
 ;
 ;;I $$PAPJ^W4PRM,'$D(@$$^W4GL("W4ZICD")) D ^W4CRLNKZ
 ;
 S @$$^W4GL("LEVKVZ")@(0)="micaer zveaw xga"
 ;
 S @$$^W4GL("W4SUGHZ")@(1)="mewna zepnfd"
 S @$$^W4GL("W4SUGHZ")@(2)="migelyn"
 S @$$^W4GL("W4SUGHZM")@(1)="migelyn"
 S @$$^W4GL("W4SUGHZM")@(2)="zgwl"
 ;
 I $$NEWMLY^W4PRM,$G(@$$^W4GL("W3PRM")@("NOVWOLD")),'$G(@$$^W4GL("W4TMPPAR")@(+$$^W4DZ)) D CRTMPPAR(JB)
 ;
 I $$MM^W4PRM D
 .N N,GL S N="" F  S N=$O(^[$$^W3MAIN]SHP("%GSPAR",N)) Q:N=""  D
 ..S GL=$G(^(N))
 ..I $E(GL)="^" S GL=$E(GL,2,20)
 ..Q:GL=""
 ..S ^[$$^W3MAIN]W4MMGL(GL)=""
 .S N="" F  S N=$O(^[$$^W3MAIN]SHP("W4MMGL",N)) Q:N=""  D
 ..S GL=$G(^(N))
 ..I $E(GL)="^" S GL=$E(GL,2,20)
 ..Q:GL=""
 ..S ^[$$^W3MAIN]W4MMGL(GL)=""
 ;
 I $$REHEV^W4PRM D
 .I '$$DELIS^W4PRM D
 ..S @$$^W4GL("W4SUGRHV")@(1)="ehe`"
 ..S @$$^W4GL("W4SUGRHV")@(2)="rephw"
 ..S @$$^W4GL("W4SUGRHV")@(3)="ipevig"
 ..S @$$^W4GL("W4CAR")@(-1)=3
 .I $$DELIS^W4PRM D
 ..S @$$^W4GL("W4SUGRHV")@(1)="xexw akx"
 ..S @$$^W4GL("W4SUGRHV")@(2)="ebpilxa"
 ..S @$$^W4GL("W4SUGRHV")@(3)="lecb xexiw"
 ..S @$$^W4GL("W4SUGRHV")@(4)="xexw ila"
 ..S @$$^W4GL("W4SUGRHV")@(5)="repte`"
 ..S @$$^W4GL("W4SUGRHV")@(6)="ipevig"
 ..S @$$^W4GL("W4CAR")@(-1)=6
 Q
 ;
CRPLUTOTI(JB) ;
 I '$D(@$$^W4GL("PLUTOTI")) D
 .S DAT="" F  S DAT=$O(@$$^W4GL("PLUTOT")@(DAT)) Q:DAT=""  D
 ..S MRK="" F  S MRK=$O(@$$^W4GL("PLUTOT")@(DAT,MRK)) Q:MRK=""  D
 ...S PAR="" F  S PAR=$O(@$$^W4GL("PLUTOT")@(DAT,MRK,PAR)) Q:PAR=""  D
 ....I '$D(@$$^W4GL("PLUTOTI")@(PAR,MRK,DAT)) S ^(DAT)=""
 Q
 ;
PSWREMOTE(STAM) ;
 I $G(%REM)["192.168." Q 0
 I $G(%REM)["127.0." Q 0
 I $$SPA^%L1FRM($$PSWREM^W4PRM)="" Q 0
 I $$GETP^%W1PRM("MGR") Q 0
 N MYDVN S MYDVN=$$^W4MYDVN_($P($H,",",2)\60)
 I $G(@$$^W4GL("W4PSWREM")@($$^W4DZ,MYDVN)) Q 0
 I $$VIP Q 0
 Q 1
 ;
VIP() ;
 N A S A=$G(@$$^W4DEV@($$^W4MYDVN,"H"))
 N A1 S A1=$$FUNC^%UCASE(A)
 I A1="REM"!(A1="VIP")!(A1="LEV")!(A1="DIMA")!(A="AL")!(A="DNIC") Q 1
 Q 0
 ;
CRSETI(GL) ;
 N SET,N
 K @(GL_"I")
 S SET="" F  S SET=$O(@GL@(SET)) Q:SET=""  D
 .S N="" F  S N=$O(@GL@(SET,N)) Q:N=""  D
 ..S @(GL_"I")@(N,SET)=""
 Q
 ;
MSDR(MSD) ; 
 I $$MSDR^W4PRM!'$G(MSD) Q +$$MSDR^W4PRM 
 N OK S OK=0
 N N S N="" F  S N=$O(^[$$^W3MAIN]W3MSDR(N)) Q:N=""  D  Q:OK
 .I $D(^[$$^W3MAIN]W3MSDR(N,MSD)) S OK=N
 Q OK
 ;
MSD(STAM) ; 
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 Q $$GETP^%W1PRM("MSD")
 ;
BDKPIZZA(EZ) ;
 S TMPIZZA=$$^W4MAIN("TMPIZZA")
 N N,N1,N2,NMP,NSET
 S N="" F  S N=$O(@$$^W4GL(EZ)@(N)) Q:N=""  D  Q:$G(@TMPIZZA)
 .S N1="" F  S N1=$O(@$$^W4GL(EZ)@(N,N1)) Q:N1=""  D
 ..S NSET=$E(N1,2,20) Q:NSET=""
 ..S N2="" F  S N2=$O(@$$^W4GL("P1SETA")@(NSET,N2)) Q:N2=""  D
 ...S NMP=$$SHEM^W4P(N2) I NMP["()"!(NMP[")(")!(NMP["[]"),$$^W4TSF(N2) S @TMPIZZA=1
 Q
 ;
PIC(STAM) ;
 N PIC
 I $$MNCUR^W4PRM Q "w4mnc.jpg"
 I $$SUPER^W3PRM D  Q PIC ;; "w4super.png"
 .S PIC="mainbg.jpg"
 .I '$$EXIST^%L1ZOS($$WEBL^W3MAIN_PIC) S PIC="w4super.png"
 .I '$$EXIST^%L1ZOS($$WEBL^W3MAIN_PIC) S PIC="w4mainbg.jpg"
 I $G(@$$^W4PRM@("MAINPIC"))'="" Q ^("MAINPIC")
 Q "w4mainbg.jpg"
 ;
NEWINET(STAM) ; 
 N FL S FL=$$WEBL^W3MAIN_"newinetord"
 I $$EXIST^%L1ZOS(FL) D  Q 1
 .C FL:(DELETE)  
 .ZSY "rm "_FL
 Q 0 
 ;
BOLNG() ; 
 I $G(@$$^W4PRM@("BOENG"))="E" Q "E"
 I $G(@$$^W4PRM@("BOENG"))="H" Q "H"
 I $G(%ARG("LNG"))="E" Q "E" 
 Q "H" 
 ;
SLAU ; 
 N N,SHEM,KVZ,TEL,NOSLTV S NOSLTV=""
 S N=""  F  S N=$O(@$$^W4GNAME@(N)) Q:N=""  I N?5N D
 .S SHEM=$$GET1^W4LEVPR(N,"SHEM") S SHEM=$$SPA^%L1FRM(SHEM) Q:SHEM=""
 .S TEL=$$GET1^W4LEVPR(N,"TEL")
 .S TEL=$TR(TEL," -","") Q:TEL=""
 .S KVZ=$$KVZ^W4LEVPR(N)
 .D SETSL^W4LEVPR(N,SHEM)
 Q
 ;
SHBAU ;
 I $$^%L1DC($H,8)>5 Q
 N GLSHB S GLSHB=$$^W4GL("SHB") I $D(@GLSHB)<10 Q
 N DZ S DZ=$$^W4DZ
 I $D(@GLSHB@(+$H))!$D(@GLSHB@(DZ)) Q
 N DT S DT=$O(@GLSHB@(+$H)) I DT D
 .N TM S TM=$G(@GLSHB@(DT)) I TM'?2N1":"2N Q
 .N N S N="" F  S N=$O(@$$^W4GL("LEVKVZ")@(N)) Q:N=""  D
 ..S $P(^(N,1),"\",7)=TM
 ;
 N GLSHBEX S GLSHBEX=$$^W4GL("SHBEX") I $D(@GLSHBEX)<10 Q
 N DT S DT=$O(@GLSHBEX@(+$H)) I DT D
 .N TM S TM=$G(@GLSHBEX@(DT)) I TM'?2N1":"2N Q
 .N N S N="" F  S N=$O(@$$^W4GL("LEVKVZ")@(N)) Q:N=""  D
 ..S $P(^(N,1),"\",8)=""
 ..S $P(^(1),"\",16)=TM
 Q
 ;
 ; 
CRTMPPAR(JB)
 N TMPPAR
 S TMPPAR=$$^W4MAIN("TMPMLPAR") K @TMPPAR
 N DT S DT="" F  S DT=$O(@$$^W4GL("W4MLY")@(DT)) Q:DT=""  D
 .N PAR S PAR="" F  S PAR=$O(@$$^W4GL("W4MLY")@(DT,PAR)) Q:PAR=""  D
 ..S @TMPPAR@(PAR,DT)=""
 S @$$^W4GL("W4TMPPAR")@(+$$^W4DZ)=$H
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 




