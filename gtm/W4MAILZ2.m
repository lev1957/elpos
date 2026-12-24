W4MAILZ2(JB,DT) ; [ 15.07.24 18:01 ] [ 06.11.16 15:16 ] [ 08.02.16 18:52 ] 
 N (JB,%ARG,%REM,DT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S MAILZ=""
 K ^MAILZ S ^MAILZ=1
 D ^%L1TS
 N SMSL,SMSD,FL
 ;
 S (SMSL,STAW,SMSD,SSOAD,SAHTAW,TIPTAW,TIPMSL)=0
 ;
 N N S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  D
 .S NMB=$P($G(@$$^W4ORD@(N)),"\") Q:NMB=""
 .N TS S TS=$P(^(N),"\",11)
 .N SIGN S SIGN=$S(TS<0:-1,TS>0:1,1:0)
 .I $$^W4MSD(NMB) S SMSD=SMSD+SIGN Q
 .;;I '$P($G(@$$^W4ORD@(N,"TM")),"\") Q
 .S IR=$$IR^W4HZMST(N)
 .I IR=""!(IR="TAKEAWAY") D  Q
 ..S STAW=STAW+SIGN
 ..S SAHTAW=SAHTAW+$$TSHL^W4HZMST(N)
 ..S TIPTAW=TIPTAW+$$STIP^W4HZMST(N)
 .S SMSL=SMSL+SIGN
 .S TIPMSL=TIPMSL+$$STIP^W4HZMST(N)
 ;
 S DAT=$$DAT(DT)
 ;
 S NOM=$O(@$$^W4GL("Z1")@(DAT,99999),-1) Q:'NOM
 S ^MAILZ=2
 ;
 S PATH=$$FUNC^%LCASE($G(@$$^W4PRM@("MAILZ","PATH")))
 I PATH'="",$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 N FL
 S FL=PATH_"ZM"_$ZD(DT,"YYMMDD")_".html"
 C FL:(DELETE)
 ;
 O FL:(WRITE:NEWVERSION)
 U FL
 ;
 W "<html><body><div align=""center"">",!
 W "<table dir="""_$$^%W1DIR_""" border=""0"">",!
 W $$TBTR("<span style=""font-size:12pt;text-align:center"">"_$$TR($$^%L1HEAD)_"</span>"),!
 I NOM W $$TBTR("<span style=""text-align:center"">"_$$TR(" ixeciq 'qn ")_" "_NOM_"</span>"),!
 W $$TBTR("<span style=""font-size:14pt"">"_$$TR($ZD(DT,"DD.MM.YY")_" jix`zl itqk g""ec")_"</span>"),!
 W $$TBTR("<hr>"),!
 S Z1=$$^W4GL("Z1")
 ;
 S SAH=$$SAH(DT)
 S TIP=$$TIP(DT)
 S TIPMSL=$$TIPMSL(DT)
 S TIPMSD=TIP-TIPMSL-TIPTAW
 ;
 W $$PCSAH(SAH),!
 W $$PCTIP(TIP),!
 W $$SAHNOTIP(DT),!
 ;
 S SAHMSD=$$SAHMSD(DT)
 S SAHMSL=$$SAHMSL(DT)-SAHTAW
 ;
 W $$PCSAHMSD(SAHMSD),!
 S SSOAD=+$$SSOAD(DT)
 I SSOAD D
 .W $$TBTR1($$TR("dcrqna micreq")_" : "_$J(SSOAD,7)),!
 .W $$TBTR1($$TR("dcrqna mitih")_" : "_$J(TIPMSD,7,2)),!
 .W $$TBTR1($$TR("tih iptl creql rvenn")_" : "_$J(SAHMSD-TIPMSD/SSOAD,7,2)),!
 ;
 ;
 W $$PCSAHTAW(SAHTAW),!
 W $$PCTIPTAW(TIPTAW),!
 W $$SAHTAWNOTIP(DT),!
 W $$TBTR1($$TR("zgwl zepnfd 'qn")_" : "_$J(STAW,7)),!
 I STAW D
 .I '$$^W4TIPPD(DT) Q
 .W $$TBTR1($$TR($$TIPPS_" `ll zgwl creql rvenn")_" : "_$J(SAHTAW-TIPTAW/STAW,7,2)),!
 ;
 ;
 W $$PCSAHMSL(SAHMSL),!
 W $$PCTIPMSL(TIPMSL),!
 W $$SAHMSLNOTIP(DT),!
 W $$TBTR1($$TR("migelyn")_" : "_$J(SMSL,7)),!
 I SMSL D
 .W $$TBTR1($$TR($$TIPPS_" `ll gelynl rvenn")_" : "_$J(SAHMSL-TIPMSL/SMSL,7,2)),!
 ;
 W $$TBTR1($$TR("milehia")_" : "_$J($$BIT(DT),7,2)),!
 W $$TBTR1("")
 ;
 W "</table>",!
 ;
 I $G(@$$^W4PRM@("ZXBIT")) D ^W4MAILZB(DT),^W4MAILZH(DT)
 ;
 W "</div></body></html>",!
 C FL
 ;
 S PATH=$$FUNC^%LCASE($G(@$$^W4PRM@("MAILZ","PATH")))
 I PATH'="",$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 S KOT="Day-Report-"_$$^%L1MRK_"-"_$ZD(DT,"DD.MM.YY")
 ;
 S ^MAILZ=3
 D CMD(FL,KOT)
 Q
 ;
 ;
TIP(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 N TIP S TIP=$G(@Z1@(DAT,NOM,"T",1))
 Q TIP
 ;
PCTIP(TIP)
 Q $$TBTR1($$TR($$TIPPS)_" : "_$J(TIP,10,2))
 ;
SAH(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"F",1))+$G(@Z1@(DAT,NOM,"G",1))+$G(@Z1@(DAT,NOM,"V",1))+$G(@Z1@(DAT,NOM,"H",1))
 I '$$^W4TIPPD(DT) S SAH=SAH-$G(@Z1@(DAT,NOM,"T",1))
 Q SAH
 ;
PCSAH(SAH) ;
 Q $$TBTR1($$TR("zexikn")_" : "_$J(SAH,10,2))
 ;
SAHNOTIP(DT)
 N SAHNOTIP S SAHNOTIP=$$SAH(DT)-$$TIP(DT)
 Q $$TBTR1($$TR($$TIPPS_" `ll zexikn")_" : "_$J(SAHNOTIP,10,2))
 ;
NETTO(DT) ;
 Q $$SAH(DT)-$G(@Z1@(DAT,NOM,"H",1))
 ;
PCNETTO(SAH) ;
 Q $$TBTR1($$TR("ehp oeict")_" : "_$J(SAH,10,2))
 ;
NETTONOTIP(DT) ;
 N PDNOTIP S PDNOTIP=$$NETTO(DT)-$$TIP(DT)
 I PDNOTIP<0 Q ""
 Q $$TBTR1($$TR($$TIPPS_" `ll oeict")_" : "_$J(PDNOTIP,10,2))
 ;
ASR(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"H",1))
 Q $$TBTR1($$TR("dtwd")_" : "_$J(SAH,10,2))
 ;
SAHMSD(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"FS",1))+$G(@Z1@(DAT,NOM,"GS",1))+$G(@Z1@(DAT,NOM,"VS",1))+$G(@Z1@(DAT,NOM,"HS",1))
 I '$$^W4TIPPD(DT) S SAH=SAH-$G(@Z1@(DAT,NOM,"TS",1))
 Q SAH
 ;
PCSAHMSD(SAH) ;
 Q $$TBTR1($$TR("dcrqn k""dq")_" : "_$J(SAH,10,2))
 ;
NETTOMSD(DT) ;
 Q $$SAHMSD(DT)-$G(@Z1@(DAT,NOM,"HS",1))
 ;
PCNETTOMSD(SAH) ;
 Q $$TBTR1($$TR("dcrqn ehp oeict")_" : "_$J(SAH,10,2))
 ;
TIPMSD(DT)
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 Q $G(@Z1@(DAT,NOM,"TS",1))
 ;
PCTIPMSD(TIP)
 Q $$TBTR1($$TR("dcrqn "_$$TIPPS)_" : "_$J(TIP,10,2))
 ;
SAHMSDNOTIP(DT)
 N SAHMSDNOTIP S SAHMSDNOTIP=$$SAHMSD(DT)-$$TIPMSD(DT)
 Q $$TBTR1($$TR($$TIPPS_" `ll dcrqn zexikn")_" : "_$J(SAHMSDNOTIP,10,2))
 ;
NETTOMSDNOTIP(DT) ;
 N PDNOTIP S PDNOTIP=$$NETTOMSD(DT)-$$TIPMSD(DT)
 I PDNOTIP<0 Q ""
 Q $$TBTR1($$TR($$TIPPS_" `ll dcrqn oeict")_" : "_$J(PDNOTIP,10,2))
 ;
ASRMSD(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"HS",1))
 Q $$TBTR1($$TR("dcrqn ztwd")_" : "_$J(SAH,10,2))
 ;
SSOAD(DT) ;
 N DAT,SSOAD
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SSOAD=$G(@Z1@(DAT,NOM,"SD",1))
 Q SSOAD
 ;
SAHMSL(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"FL",1))+$G(@Z1@(DAT,NOM,"GL",1))+$G(@Z1@(DAT,NOM,"VL",1))+$G(@Z1@(DAT,NOM,"HL",1))
 I '$$^W4TIPPD(DT) S SAH=SAH-$G(@Z1@(DAT,NOM,"T",1))+$G(@Z1@(DAT,NOM,"TS",1))
 Q SAH
 ;
SAHTAW(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"FT",1))+$G(@Z1@(DAT,NOM,"GT",1))+$G(@Z1@(DAT,NOM,"VT",1))+$G(@Z1@(DAT,NOM,"HT",1))
 I '$$^W4TIPPD(DT) S SAH=SAH-$G(@Z1@(DAT,NOM,"T",1))+$G(@Z1@(DAT,NOM,"TS",1))
 Q SAH
 ;
 ;
PCSAHMSL(SAH) ;
 Q $$TBTR1($$TR("migelyn k""dq")_" : "_$J(SAH,10,2))
 ;
NETTOMSL(DT) ;
 Q $$SAHMSL(DT)-$G(@Z1@(DAT,NOM,"HL",1))
 ;
PCNETTOMSL(SAH) ;
 Q $$TBTR1($$TR("migelyn ehp oeict")_" : "_$J(SAH,10,2))
 ;
TIPMSL(DT) ;
 N DAT
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 Q $G(@Z1@(DAT,NOM,"TL",1))-$G(@Z1@(DAT,NOM,"TT",1))
 ;
TIPTAW(DT) ;
 N DAT
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 Q $G(@Z1@(DAT,NOM,"TT",1))
 ;
PCTIPMSL(TIP)
 Q $$TBTR1($$TR("migelyn "_$$TIPPS)_" : "_$J(TIP,10,2))
 ;
SAHMSLNOTIP(DT)
 N SAHMSLNOTIP S SAHMSLNOTIP=SAHMSL-TIPMSL
 I SAHMSLNOTIP'>0 Q ""
 Q $$TBTR1($$TR($$TIPPS_" `ll mikelyn zexikn")_" : "_$J(SAHMSLNOTIP,10,2))
 ;
NETTOMSLNOTIP(DT) ;
 N PDNOTIP S PDNOTIP=$$NETTOMSL(DT)-$$TIPMSL(DT)
 I PDNOTIP<0 Q ""
 Q $$TBTR1($$TR($$TIPPS_" `ll migelyn oeict")_" : "_$J(PDNOTIP,10,2))
 ;
ASRMSL(DT) ;
 N DAT,SAH,NOM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"HL",1))
 Q $$TBTR1($$TR("migelyn ly dtwd")_" : "_$J(SAH,10,2))
 ;
PCSAHTAW(SAH) ;
 Q $$TBTR1($$TR("zgwl k""dq")_" : "_$J(SAH,10,2))
 ;
PCTIPTAW(TIP)
 Q $$TBTR1($$TR("zgwl "_$$TIPPS)_" : "_$J(TIP,10,2))
 ;
SAHTAWNOTIP(DT)
 N SAHTAWNOTIP S SAHTAWNOTIP=$$SAHTAW(DT)-$$TIPTAW(DT)
 I SAHTAWNOTIP'>0 Q ""
 Q $$TBTR1($$TR($$TIPPS_" `ll zgwl zexikn")_" : "_$J(SAHTAWNOTIP,10,2))
 ;
BIT(DT) ;
 N DAT,SAH,NOM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"BIT",1))
 Q SAH
 ;
HNH(DT) ;
 N DAT,SAH,NOM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"MIN",1))+$G(@Z1@(DAT,NOM,"MIN2",1))
 Q SAH
 ;
HNHL(DT) ;
 N DAT,SAH,NOM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"HNHL",1))
 Q SAH
 ;
HNHCIB(DT) ;
 N DAT,SAH,NOM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"HNHCIB",1))
 Q SAH
 ;
SOAD(DT)
 Q 0
MSL(DT)
 Q 0
DAT(DT) ;
 Q $ZD(DT,"YYMMDD")
 ;
TBTR(TXT)
 Q "<tr><td colspan=""2"">"_TXT_"</td></tr>"
 ;
TBTR1(TXT)
 Q "<tr><td>"_$P(TXT,":")_"</td><td>"_$P(TXT,":",2)_"</td></tr>"
 ;
TR(TXT) ;
 ;;Q $TR($$INVH^%L1FRM(TXT),TS0,TS1)
 Q $$H2U^%L1FRM(TXT)
 ;
PDNOTIP(STAM) ;
 Q 1
 I $G(@$$^W4PRM@("TIPNT")),'$G(@$$^W4PRM@("TIPNO")) Q 1
 Q 0
 ;
USCOD(STAM) ;
 N MASOF S MASOF=$G(@$$^W4PRM@("ASH","MASOF"))
 I MASOF["0962305" Q "0077"
 Q $TR($J($E(MASOF,4,7),4)," ",0)
 ;
CMD(FL,KOT) ;
 N MSD,MSG,LINK,SMTP,USER,FILE,FROM,TO
 S FROM=$G(@$$^W4PRM@("MAILZ","FROM"))
 S SMTP=$G(@$$^W4PRM@("MAILZ","SMTP"))
 S USER=$G(@$$^W4PRM@("MAILZ","USER"))
 S PSW=$G(@$$^W4PRM@("MAILZ","PSW"))
 N I F I=1:1:4 D
 .S TO=$G(@$$^W4PRM@("MAILZ","TO"_I)) Q:TO=""
 .D MAILTO(FL,KOT,TO,FROM,SMTP,USER,PSW)
 Q
 ;
TIPPS(STAM) ;
 Q $$TIPPS^W4TOT
 ;
MAILTO(FL,KOT,TO,FROM,SMTP,USER,PSW)
 N CMD
 I TO'["@",TO'[".",$L(TO)<6 Q
 S CMD="/pos/sbin/smail.py -m """_SMTP_""" -u """_USER_""" -p """_PSW_""" "
 S CMD=CMD_"-j """_KOT_"""  -s """_FROM_""" -y """_FROM_""" -r """_TO_""" "
 S CMD=CMD_"-b """_FL_"""" ;;;;;;;;;; -- b - body, -a - attach
 ZSY CMD
 I $D(MAILZ) D
 .S ^CMDZ($ZD($H,"YYMMDD"),$P($H,",",2))=CMD
 .S ^CMDZ($ZD($H,"YYMMDD"),$P($H,",",2),"ZSY")=$ZSY_"\"_$ZD($H,"24:60")
 Q
 
 
 
 
 
 
 
 
