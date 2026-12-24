W4MAILZS(JB,DT) ; [ 01.12.20 10:44 ] [ 04.11.20 05:28 ] [ 01.07.20 19:00 ] 
 N (JB,%ARG,%REM,DT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 D OPENFL ; --> FL
 D BODY(JB,DT)
 D CLOSEFL(FL)
 Q
 ;
 ;
BODY(JB,DT)
 S MAILZ=""
 K ^MAILZ S ^MAILZ=1
 D ^%L1TS
 N SMSL,SMSD
 ;
 S (SMSL,SMSD,SSOAD)=0
 ;
 N N S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  D
 .S NMB=$P($G(@$$^W4ORD@(N)),"\") Q:NMB=""
 .N TS S TS=$P(^(N),"\",11)
 .N SIGN S SIGN=$S(TS<0:-1,TS>0:1,1:0)
 .I $L(NMB)<4 S SMSD=SMSD+SIGN Q
 .S SMSL=SMSL+SIGN
 ;
 S DAT=$$DAT(DT)
 ;
 S NOM=$O(@$$^W4GL("Z1")@(DAT,99999),-1) Q:'NOM
 ;
 W "<html><body><div align=""center"">",!
 W "<table dir="""_$$^%W1DIR_""" border=""0"">",!
 W $$TBTR("<span style=""font-size:12pt;text-align:center"">"_$$TR($$^%L1HEAD)_"</span>"),!
 I NOM W $$TBTR("<span style=""text-align:center"">"_$$TR(" ixeciq 'qn ")_" "_NOM_"</span>"),!
 W $$TBTR("<span style=""font-size:14pt"">"_$$TR($ZD(DT,"DD.MM.YY")_" jix`zl itqk g""ec")_"</span>"),!
 W $$TBTR("<hr>"),!
 S Z1=$$^W4GL("Z1")
 ;
 S MZM=$$MZM(DT)
 S SAH=$$SAH(DT)
 S TIP=$$TIP(DT)
 S DMSH=$$DMSH(DT)
 ;
 D SCOMP^W4TOT(DT,DT)
 ;
 W $$PC("onefn",MZM)
 ;
 N MZMN S MZMN=MZM
 S MZMN=MZM-TIP
 W $$PC("ehp onefn",MZMN)
 ;
 N MZMD S MZMD=$$MZMD(DT)
 N MZMA S MZMA=MZMN+MZMD
 W $$PC("zelaw onefn",MZMD)
 W $$PC("zelaw llek onefn",MZMA)
 ;
 D SPACE
 ;
 W $$PC("wiy",$$CHK(DT))
 ;
 D SPACE
 ;
 W $$PCTIP(TIP)
 S TIPMSD=$$TIPMSD(DT)
 W $$PCTIPMSD(TIPMSD)
 S TIPMSL=$$TIPMSL(DT)
 W $$PCTIPMSL(TIPMSL)
 D SPACE
 ;
 W $$PC("dtew `""k k""dq",$$SCA(DT))
 W $$PC("zelaw i`xy` iqihxk",$$CACB(DT))
 W $$PC("xz`n `""k k""dq",$G(SCAOUT))
 W $$PC("hi`ciit `""k k""dq",$G(SPAIDCA))
 W $$PC("zelaw llek `""k k""dq",$$SCR(DT))
 D SPACE
 ;
 S SSOAD=+$$SSOAD(DT)
 W $$PC("micreq 'qn",SSOAD)
 ;
 S SAHMSD=$$SAHMSD(DT)
 I SSOAD D
 .W $$PC("creql rvenn",SAHMSD/SSOAD)
 ; 
 I SMSL D
 .S SAHMSL=$$SAHMSL(DT)
 .W $$PC("gelynl rvenn",SAHMSL/SMSL)
 ;
 W $$PC("migelyn 'qn",SMSL,7,0)
 ;
 W $$PC("gelyn inc k""dq",$G(SDMS))
 D SPACE
 ;
 W $$PC("qia oz",$G(STENB))
 W $$PC("daiyi qeaiq",SCIBR)
 W $$PC("migelyn qeaiq",SCIBM)
 W $$PC("qeaiq k""dq",SCIB)
 W $$PC("WOLT k""dq",SWOLT)
 W $$PC("xz`n itqk k""dq",SATAR)
 W $$PC("xz`n zepnfd k""dq",SATARQ)
 D SPACE
 ;
 S BIT=$$BIT(DT)
 W $$PC("milehia",BIT)
 S HNH=$$HNH(DT)
 W $$PC("mildpn zegpd",HNH)
 S HNHP=$$HNHP(DT)
 W $$PC("mihixtl zegpd",HNHP)
 S HNHL=$$HNHL(DT)
 W $$PC("zegewl zegpd",HNHL)
 ;
 S SAHMSD=$$SAHMSD(DT)
 W $$PCSAHMSD(SAHMSD)
 
 S SAHMSL=$$SAHMSL(DT)
 W $$PCSAHMSL(SAHMSL)
 W $$PC("hi`ciit k""dq",SPAIDIT)
 ;
 W $$PC("dcrqn ehp oeict",$$NETTOMSD(DT))
 W $$PCNETTOMSL($$NETTOMSL(DT))
 W $$PC("ehp oeict",$$NETTO(DT))
 D SPACE
 ;
 S SUMP=$J(SAH+$G(HNH)+$G(HNHCIB)+$G(HNHT)+$G(HNHL)-$G(DMSH)-$S($$TIPPD(DT):$G(TIP),1:0),2,2)
 S SUMB=$J(SUMP+$G(BIT)+$G(DMSH),2,2)
 I '$$TIPPD(DT) S SUMB=SUMB+$G(TIP)
 W $$PC("mihixt zexikn k""dq",SUMP)
 W $$PC("zexikn",SAH)
 W $$PC("ehexa k""dq",SUMB)
 D SPACE
 ;
 W "</table>",!
 ;
 I $G(@$$^W4PRM@("ZXBIT")) D ^W4MAILZB(DT),^W4MAILZH(DT)
 ;
 I $G(@$$^W4PRM@("ZDTLM")) D ^W4MAILZC(DT)
 ;
 I $G(@$$^W4PRM@("DOCHP")) D
 .K @$$^W4MAIN("TMPS111")
 .D
 ..I $G(@$$^W4PRM@("DOCHP"))=2 D  Q
 ...N DOCH S DOCH="DEP"
 ...N P1TOT S P1TOT=$ZD(DT,"DD.MM.YY")_" jix`zl"
 ...S DISP=1,NOBACKBUT=""
 ...D PARZ^W4TELREP(DT,DT)
 ..
 ..D DOCHP(DT)
 .D VIEW^W4TELREP
 .K @$$^W4MAIN("TMPS111")
 ;
 S NOBACKBUT=""
 D ^W4DLK(DT,DT,1)
 ;
 S DAT=$ZD(DT,"DD.MM.YY")
 S REF=$$MYIP^W4MAILZB_"w4csrrep1.jsp?JB=1&MEDATE="_DAT_"&ADDATE="_DAT_"&CODREP=MSH&FIRST=1"
 W $$H2U^%L1FRM("migily g""ecl wpil"),!
 W REF,!
 ;
 W !!
 ;
 S DAT=$ZD(DT,"DD.MM.YY")
 S REF=$$MYIP^W4MAILZB_"w4csrrep1.jsp?JB=1&MEDATE="_DAT_"&ADDATE="_DAT_"&CODREP=DCLK&FIRST=1"
 W $$H2U^%L1FRM("micaer zery g""ecl wpil"),!
 W REF,!
 ;
 W "</div></body></html>",!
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
DMSH(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 N DMSH S DMSH=$G(@Z1@(DAT,NOM,"DMSH",1))
 Q DMSH
 ;
PCTIP(TIP) ;
 Q $$TBTR1($$TR($$TIPPS)_" : "_$J(TIP,10,2))
 ;
MZM(DT) ;
 N DAT,MZM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S MZM=$G(@Z1@(DAT,NOM,"F",1))
 I $$TIPNO^W4TIPPD(DT) S MZM=MZM-$G(@Z1@(DAT,NOM,"T",1))
 Q MZM
 ;
MZMD(DT) ;
 N DAT,MZM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S MZM=$G(@Z1@(DAT,NOM,"FD",1))
 Q MZM
 ;
CHK(DT) ;
 N DAT,CHK
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S CHK=$G(@Z1@(DAT,NOM,"G",1))
 Q CHK
 ;
SCA(DT) ;
 N DAT,SCA
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SCA=$G(@Z1@(DAT,NOM,"V",1))
 Q SCA
 ;
CACB(DT) ;
 N DAT,SCR
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SCR=$G(@Z1@(DAT,NOM,"VD",1))
 Q SCR
 ;
SCR(DT) ;
 N DAT,SCR
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SCR=$G(@Z1@(DAT,NOM,"V",1))+$G(@Z1@(DAT,NOM,"VD",1))
 Q SCR
 ;
SASR(DT) ;
 N DAT,SASR
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SASR=$G(@Z1@(DAT,NOM,"H",1))
 Q SASR
 ;
PC(TXT,SUM,J1,J2) ;
 I $G(J1)="" S J1=10
 I $G(J2)="" S J2=2
 Q $$TBTR1($$TR(TXT)_" : "_$J(SUM,J1,J2))
 ;
SAH(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"F",1))+$G(@Z1@(DAT,NOM,"G",1))+$G(@Z1@(DAT,NOM,"V",1))+$G(@Z1@(DAT,NOM,"H",1))
 I '$$TIPPD(DT) S SAH=SAH-$G(@Z1@(DAT,NOM,"T",1))
 Q SAH
 ;
SAHNOTIP(DT)
 N SAHNOTIP S SAHNOTIP=$$SAH(DT)-$$TIP(DT)
 Q $$TBTR1($$TR($$TIPPS_" `ll zexikn")_" : "_$J(SAHNOTIP,10,2))
 ;
NETTO(DT) ;
 Q $$SAH(DT)-$$SASR(DT)
 ;
NETTONOTIP(DT) ;
 N PDNOTIP S PDNOTIP=$$NETTO(DT)-$$TIP(DT)
 I PDNOTIP<0 Q ""
 Q $$TBTR1($$TR($$TIPPS_" `ll oeict")_" : "_$J(PDNOTIP,10,2))
 ;
PCASR(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"H",1))
 Q $$PC("dtwd",SAH)
 ;
SAHMSD(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"FS",1))+$G(@Z1@(DAT,NOM,"GS",1))+$G(@Z1@(DAT,NOM,"VS",1))+$G(@Z1@(DAT,NOM,"HS",1))
 I '$$TIPPD(DT) S SAH=SAH-$G(@Z1@(DAT,NOM,"TS",1))
 Q SAH
 ;
PCSAHMSD(SAH) ;
 Q $$PC("dcrqn k""dq",SAH)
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
 Q $$PC("dcrqn "_$$TIPPS,TIP)
 ;
SAHMSDNOTIP(DT)
 N SAHMSDNOTIP S SAHMSDNOTIP=$$SAHMSD(DT)-$$TIPMSD(DT)
 Q $$PC($$TIPPS_" `ll dcrqn zexikn",SAHMSDNOTIP)
 ;
NETTOMSDNOTIP(DT) ;
 N PDNOTIP S PDNOTIP=$$NETTOMSD(DT)-$$TIPMSD(DT)
 I PDNOTIP<0 Q ""
 Q $$PC($$TIPPS_" `ll dcrqn oeict",PDNOTIP)
 ;
PCASRMSD(DT) ;
 N DAT,SAH
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"HS",1))
 Q $$PC("dcrqn ztwd",SAH)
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
 I '$$TIPPD(DT) S SAH=SAH-$G(@Z1@(DAT,NOM,"T",1))+$G(@Z1@(DAT,NOM,"TS",1))
 Q SAH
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
 Q $G(@Z1@(DAT,NOM,"TL",1))
 ;
PCTIPMSL(TIP)
 Q $$PC("migelyn "_$$TIPPS,TIP)
 ;
SAHMSLNOTIP(DT)
 N SAHMSLNOTIP S SAHMSLNOTIP=$$SAHMSL(DT)-$$TIPMSL(DT)
 I SAHMSLNOTIP'>0 Q ""
 Q $$PC($$TIPPS_" `ll mikelyn zexikn",SAHMSLNOTIP)
 ;
NETTOMSLNOTIP(DT) ;
 N PDNOTIP S PDNOTIP=$$NETTOMSL(DT)-$$TIPMSL(DT)
 I PDNOTIP<0 Q ""
 Q $$PC($$TIPPS_" `ll migelyn oeict",PDNOTIP)
 ;
ASRMSL(DT) ;
 N DAT,SAH,NOM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"HL",1))
 Q $$PC("migelyn ly dtwd",SAH)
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
 S SAH=SAH-$$HNHL(DT)-$$HNHCIB(DT)-$$HNHT(DT)
 Q SAH
 ;
HNHL(DT) ;
 N DAT,SAH,NOM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"HNHL",1))
 Q SAH
 ;
HNHT(DT) ;
 N DAT,SAH,NOM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"MINT",1))
 Q SAH
 ;
HNHCIB(DT) ;
 N DAT,SAH,NOM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"HNHCIB",1))
 Q SAH
 ;
HNHP(DT) ;
 N DAT,SAH,NOM
 S DAT=$$DAT(DT) ;
 S NOM=$O(@Z1@(DAT,99999),-1) Q:'NOM 0
 S SAH=$G(@Z1@(DAT,NOM,"MINPAR",1))
 Q SAH
 ;
SOAD(DT)
 Q 0
 ;
MSL(DT)
 Q 0
 ;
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
 S TO=$G(@$$^W4PRM@("MAILZ","TO"))
 I TO'="" D MAILTO(FL,KOT,TO,FROM,SMTP,USER,PSW)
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
 ;
 I $D(MAILZ) D
 .S ^CMDZ($ZD($H,"YYMMDD"),$P($H,",",2))=CMD
 .S ^CMDZ($ZD($H,"YYMMDD"),$P($H,",",2),"ZSY")=$ZSY_"\"_$ZD($H,"24:60")
 Q
 ;
TIPPD(DD)
 Q $$^W4TIPPD(DD)
 ;
OPENFL ; --> FL
 N PATH
 S PATH=$$FUNC^%LCASE($G(@$$^W4PRM@("MAILZ","PATH")))
 I PATH'="",$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 S FL=PATH_"ZM"_$ZD(DT,"YYMMDD")_".html"
 C FL:(DELETE)
 O FL:(WRITE:NEWVERSION)
 U FL
 Q
 ;
CLOSEFL(FL) ;
 N PATH C FL
 S PATH=$$FUNC^%LCASE($G(@$$^W4PRM@("MAILZ","PATH")))
 I PATH'="",$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 S KOT="Day-Report-"_$$^%L1MRK_"-"_$ZD(DT,"DD.MM.YY")
 S ^MAILZ=3
 D CMD(FL,KOT)
 Q
 ;
DOCHP(DT) ; 
 N (JB,%ARG,DT,DOCH,P1X)
 N DISP S DISP=1
 N P1TOT S P1TOT=DT
 N %ARG
 S %ARG("MIUN")=1
 I $G(@$$^W4PRM@("DOCHP","SORT")) S %ARG("MIUN")=^("SORT")
 S SET="",NS=""
 I $G(@$$^W4PRM@("DOCHP","NSET")) S SET=1,NS=^("NSET")
 S %ARG("SET")=SET 
 S %ARG("NS")=NS
 D PARZ^W4TELREP(DT,DT)
 Q
 ;
SPACE ; 
 W $$TBTR("&nbsp;")
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
