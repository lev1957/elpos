W4MAILBT(HZM,PR,JB) ; [ 26.03.20 11:59 ] [ 25.03.20 15:25 ] [ 19.03.20 14:19 ] 
 N (JB,%ARG,%REM,HZM,PR)
 ;;S JB=65009
 N $ZT S $ZT="ZG "_$ZL_":SVER^%L1X"
 S MAILZ=""
 K ^MAILZ S ^MAILZ=1
 D ^%L1TS
 ;
 S PATH=$$FUNC^%LCASE($G(@$$^W4PRM@("MAILZ","PATH")))
 I PATH'="",$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 N FL
 S FL=PATH_"BIT"_HZM
 S FL=FL_".html"
 C FL:(DELETE)
 ;
 O FL:(WRITE:NEWVERSION)
 U FL
 ;
 I $$BITSMS,$G(PR)="B" D BODYSMS(HZM) G CL
 ;
 W "<html><body><div align=""center"">",!
 W "<table dir=""RTL"" border=""0"">",!
 W $$TBTR("<span style=""font-size:12pt;text-align:center"">"_$$TR($$^%L1HEAD)_"</span>"),!
 W $$TBTR("<span style=""text-align:center"">"_$$TR(" 'qn dnpfd ")_" "_HZM_"</span>"),!
 I PR="B" W $$TBTR("<hr>"),!
 S MKBL=$$MKBL^W4HZMST(HZM)
 I PR="B",$D(@$$^W4ORD@(HZM,"BIT"))>9 D PCBIT(HZM)
 ;
 I PR="H",$$^W4CLOSE(HZM),$$SHNHP^W4HZMST(HZM)!$$SHNH^W4HZMST(HZM),'$D(@$$^W4ORD@(HZM,"MAILHNH")) D
 .D PCHNH(HZM)
 .S @$$^W4ORD@(HZM,"MAILHNH")=$ZD($H,"DD.MM.YY  24:60")
 ;
 W "</table>",!
 W "</div></body></html>",!
CL ;
 C FL
 ;
 S PATH=$$FUNC^%LCASE($G(@$$^W4PRM@("MAILZ","PATH")))
 I PATH'="",$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 ;
 S KOT=$S(PR="B":"Cancellations-",PR="H":"Discounts-")
 S KOT=KOT_HZM_"-"_$$DATK^W4HZMST(HZM)
 ;
 I $$BITSMS S KOT=$$BITSMS^W4PRM ; -- > SMS
 ;
 S ^MAILZ=3
 D CMD(FL,KOT)
 Q
 ;
 ;
BITSMS(STAM)
 Q ($$BITSMS^W4PRM'?.P)
 ;
TBTR(TXT)
 Q "<tr><td colspan=""2"">"_TXT_"</td></tr>"
 ;
TBTR1(TXT)
 Q "<tr><td>"_$P(TXT,":")_"</td><td>"_$P(TXT,":",2)_"</td></tr>"
 ;
TR(TXT) ;
 Q $$H2U^%L1FRM(TXT)
 ;
TRS(TXT) ;
 N DLM S DLM=" : "
 I $$^%W1DIR="RTL" D
 .I TXT[DLM D
 ..S TXT=$P(TXT,DLM,2,20)_" : "_$P(TXT,DLM,1)
 .S TXT=$$INVH^%L1FRM(TXT)
 Q $TR(TXT,TS0,TS1)
 ;
 ;
CMD(FL,KOT) ;
 N MSD,MSG,LINK,SMTP,USER,FILE,FROM,TO
 S FROM=$G(@$$^W4PRM@("MAILZ","FROM"))
 S SMTP=$G(@$$^W4PRM@("MAILZ","SMTP"))
 S USER=$G(@$$^W4PRM@("MAILZ","USER"))
 S PSW=$G(@$$^W4PRM@("MAILZ","PSW"))
 ;
 S TO=$G(@$$^W4PRM@("MAILBTTO"))
 I $L(TO) D
 .N TO1,J F J=1:1:$L(TO,",") D
 ..S TO1=$P(TO,",",J)
 ..;
 ..D MAILTO(FL,KOT,TO1,FROM,SMTP,USER,PSW)
 Q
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
 ;
 ;
PCBIT(HZM) ;
 N DOCH,SH,MAIL
 N N,I,PRHD S N="",STW="",PRHD=1
 S DOCH="B",SH=0,MAIL="",SUMBIT=0,KAMBIT=0,BITHZ=0
 ;
 F I=1:1 S N=$O(@$$^W4ORD@(HZM,"BIT",N)) Q:N=""  D
 .I $$AVAR(HZM,+N) Q
 .I $D(@$$^W4ORD@(HZM,"BIT",N,"MAIL")) Q
 .S WHODEL=$$WHODEL^W4HZMST(HZM,N)
 .I WHODEL="" S WHODEL=MKBL
 .S FIRSTLINE=1,SIK=1
 .D PCBHZ1^W4DHNH(HZM,PRHD,N,WHODEL) S PRHD=0
 .S @$$^W4ORD@(HZM,"BIT",N,"MAIL")=$ZD($H,"DD.MM.YY  24:60")
 ;
 I 'PRHD D
 .S STW=STW_"</table>" D S1W
 .S STW=$$H2U(" : dpnfda milehia")_" "_$$BOLDRED_$J(-BITHZ,7,2)_$$EBOLD D S1W
 Q
 ;
 ;
PCHNH(HZM) ;
 S SH=0
 S MAIL=""
 S DOCH="H"
 S VHNHP=0
 S SIK=0
 S SUMHNH=0
 S KAMHNH=0
 D PCBHZ^W4DHNH(HZM)
 Q
 ;
S1W ;
 W "<tr>"
  W "<td "
   I $G(COLSPAN) W " colspan="""_COLSPAN_""""
  W ">"
 W STW_"</td>"
 W "</tr>",!
 Q
 ;
AVAR(HZM,N) ;
 Q $$AVAR^W4HZMST(HZM,N)
 ;
BOLDRED(STAM) ;
 Q "<span style=""text-align:right;font-weight:bold;color:red"" dir=""LTR"">"
EBOLD(STAM) ;
 Q "</span>"
 ;
H2U(RKV) ;
 Q $$H2U^%L1FRM(RKV)
 ;
BODYSMS(HZM) ; 
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"BIT",N)) Q:N=""  I N D
 .I $$AVAR(HZM,+N) Q
 .I $D(@$$^W4ORD@(HZM,"BIT",N,"MAIL")) Q
 .S OK=1
 Q:'OK
 D ^%L1TS
 N MKBL S MKBL=$$MKBL^W4HZMST(HZM)
 S MSD=$$GETP^%W1PRM("MSD") I 'MSD S MSD=1
 ;
 W $$TRS($$NAME^W3MSDG),!
 W $$TRS("dpnfd : "_HZM),!
 W " ",!
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"BIT",N)) Q:N=""  I N D
 .I $$AVAR(HZM,+N) Q
 .I $D(@$$^W4ORD@(HZM,"BIT",N,"MAIL")) Q
 .N WHODEL S WHODEL=$$WHODEL^W4HZMST(HZM,N)
 .I WHODEL="" S WHODEL=MKBL
 .N SB S SB=$P($G(@$$^W4ORD@(HZM,N)),"\",7) Q:'SB
 .W $$TRS("lehia mekq : "_$J(SB,2,2)),!
 .W $$TRS("caer : "_$$^W4NAME(WHODEL)),!
 .W $$TRS("daiq : "_$$SIBA1^W4HZMST(HZM,N)),!
 .I $O(@$$^W4ORD@(HZM,"BIT",N)) D
 ..W " ",!
 .S @$$^W4ORD@(HZM,"BIT",N,"MAIL")=$ZD($H,"DD.MM.YY  24:60")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
