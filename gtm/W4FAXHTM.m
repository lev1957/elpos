W4FAXHTM(HZ,MKR,FAX) ; [ 01.08.21 14:31 ] [ 09.06.21 10:53 ] [ 13.02.20 18:05 ] 
 N (JB,%ARG,%REM,HZ,MKR,FAX)
 S MSD=$$MSD(HZ) G:MSD="" END
 S MSDR=$$MSDR^W4PRM
 S FAX=$$FAX(MSD,$G(FAX))
 S MAIL="" I FAX["@",FAX["." S MAIL=FAX,FAX=""
 ;
 S $P(@$$^W4ORD(HZ)@(HZ,"DBF"),"\",3)=MSD
 ;
 S %ARG("FAXHTM")=1
 D PUT^%W1PRM("FAXHTM",1)
 I $$FAX2MAIL^W3PRM!$$SND2MAIL^W3R(MSD)!'FAX!$L(MAIL) S A=$$SNDMAIL(HZ,MAIL) I A=1,$$SND2MAIL^W3R(MSD)'=2 G END
 ;
 I FAX="" G END
 S $P(@$$^W4ORD(HZ)@(HZ,"DBF"),"\",4)=FAX
 ;
 I '$D(JB) S JB=$$^%W1SsID("W3ORD")
 S FLHZ="FAX"_HZ_"."_MSD
 S FLFAX=$$WEBL^W3MAIN_MSD_"/fax/"_FLHZ
 I $$MM^W4PRM S FLFAX=$$WEBL^W3MAIN_MSDR_"/fax/"_FLHZ_".html"
 ;
 N $ZT
 ;
 C FLFAX O FLFAX:(NEWVERSION:WRITE)
 U FLFAX W "<html><body>",!
 ;
 ;
 I $$^%L1ZOS(10,$$WEBL^W3MAIN_"w3hdfax"_MSDR_".gif")>-1 D
 .W "<div align=""center"">"
 . W "<img src="""_$$WEB^W3MAIN_"w3hdfax"_MSDR_".gif"">"
 .W "</div><br><br>",!
 ;
 S %ARG("FAX")=FAX
 D ^W4PCHBP(HZ,+$G(MKR)) ; ---------------- !!!!!!!!!!!!!!!!!!!!
 W "</body></html>",!
 ;
 C FLFAX
 ;
 I $$FAXPDF^W4PRM!$$OLDFAX^W4PRM D CHNCOLOR
 ;
 S FX2="cat "_FLFAX_" | mail -n -s ""order "_HZ_""" "_FAX_"@fax.tc"
 ;
 I $$FAXPDF^W4PRM D
 .S FAX=$TR(FAX,"+-","")
 .N FLPDF S FLPDF=$P(FLFAX,".html")_".pdf"
 .ZSY "rm "_FLPDF
 .N CMD S CMD="/pos/sbin/htmltopdf -q "_FLFAX_" "_FLPDF
 .;;S ^AA("CMDPDF")=CMD
 .ZSY CMD
 .S FX2="/usr/bin/faxspool -C - "_FAX_" """_FLPDF_""""
 ;
 I FX2'[">" S FX2=FX2_" > null" 
 ;;S ^AA("CMDFAX")=FX2
 D PUT^%W3DEB("W4FAXHTM","FX2=FX2")
 ;
 N E1,E2
 ZSY FX2 S E2=$ZSY
 ;;S ^AA("CMDFAX","RES")=E2
 ;
 I '$ZSY D
 .D SETOK(HZ)
 .S @$$^W4ORD(HZ)@(HZ,"FAX")=FAX_"~"_$H_"~"_$$GETP^%W1PRM("MLZR")_"~"_$$^W4MYDVN
 .Q:FAX=""
 .S @$$^W4ORD(HZ)@(HZ,"FAX",FAX)=$H_"~"_$$GETP^%W1PRM("MLZR")_"~"_$$^W4MYDVN
 ;
 I E2 D
 .S $P(@$$^W4ORD(HZ)@(HZ,"DBF"),"\",6)=E2
 .S $P(@$$^W4ORD(HZ)@(HZ,"DBF"),"\",4)=FAX_"~"_E2_"~"_$H
 ;
 N IND S IND=$P($H,",")_$TR($J($P($H,",",2),5)," ",0)_"_"_FAX
 S @$$^W4ORD(HZ)@(HZ,"FAXSTA",IND)=E2
END D PUT^%W1PRM("FAXHTM",0) Q
 ;
 ;
FAX(MSD,FAX) ;
 S FAX=$$SPA^%L1FRM($G(FAX))
 I $L($G(FAX))>6 Q FAX
 S FAX=$$SPA^%L1FRM($TR($$FAX^W3R(MSD),"-",""))
 S:$E(FAX)="!" FAX=$E(FAX,2,20)
 Q:$L(FAX)<7 ""
 Q FAX
 ;
 ;
FAXALW(MSD,FAX) ;
 I $E(FAX)="!" Q 0
 Q $$FAXALW^W3R(MSD)
 ;
MAINPAGE(STAM) ;
 Q $$WEB^W3MAIN
 ;
SNDMAIL(HZ,MAIL) ;
 S MSD=$$MSD(HZ)
 I $G(MSD)="" Q "NOTREST"
 ;
 I $G(MAIL)="" S MAIL=$$EMAIL^W3R(MSD)
 I MAIL="" Q "NOTMAIL"
 I MAIL'["@"!(MAIL'[".") Q "MAILWRONG"
 N PRM S PRM=HZ_";Order "_HZ_";"_MAIL_";1;0;3;;;"
 D PUT^%W1PRM("MKRMAIL","W4FAXHTM;"_HZ)
 S $P(@$$^W4ORD(HZ)@(HZ,"DBF"),"\",10)=MAIL
 Q $$EMAILCONT^W4PCHBP(PRM)
 ;
 ;
SEND(HZ) ;
 N MSD,MKR
 S MKR=1
 D SENDTRY(HZ,MKR)
 ;
 I $$ER(HZ) D SENDTRY(HZ,MKR) ; -- ERROR
 I $$ER(HZ) D SENDTRY(HZ,MKR) ; -- ERROR
 ;
 Q
 ;
 ;
SENDTRY(HZ,MKR,FAX,CMNT)
 N (JB,%ARG,%REM,HZ,MKR,FAX,CMNT,TRY)
 I '$G(TRY) S TRY=1
 I $$FAXTIME(HZ) S MKR=0
 ;
 D W4FAXHTM(HZ,+$G(MKR),$G(FAX))
 ;
 N TRY S TRY=$$TRY(HZ)+1
 S $P(@$$^W4ORD@(HZ,"DBF"),"\",7)=+$G(TRY)
 S START=$$START(HZ)
 S $P(START,"^",TRY)=$H
 S $P(@$$^W4ORD@(HZ,"DBF"),"\",8)=START
 S $P(@$$^W4ORD@(HZ,"DBF"),"\",9)=$G(CMNT)
 Q
 ;
 ;
DBF(N)
 I $G(N)="" Q ""
 Q $G(@$$^W4ORD@(N,"DBF"))
 ;
FAXTIME(N) N DBF S DBF=$$DBF(N)
 Q $P(DBF,"\",2)
 ;
FAXNOM(N)
 N DBF S DBF=$$DBF(N)
 Q $P(DBF,"\",4)
 ;
ER(N) N DBF S DBF=$$DBF(N)
 Q $P(DBF,"\",6)
 ;
TRY(N) N DBF S DBF=$$DBF(N)
 Q $P(DBF,"\",7)
 ;
START(N) N DBF S DBF=$$DBF(N)
 N ST S ST=$P(DBF,"\",8)
 I $P(ST,"^",$$TRY(N)) Q $P(ST,"^",$$TRY(N))
 Q ST
 ;
COMMENT(N) N DBF S DBF=$$DBF(N)
 N ST S ST=$P(DBF,"\",9)
 Q ST
 ;
 ;
STATFAX(N) ;
 N FAXTIME S FAXTIME=$$FAXTIME(N)
 N FAXLATE S FAXLATE=$P($$FAXLATE(N),"\",2) ; -- MIN
 N START S START=$$START(N)
 N MSD S MSD=$$MSDHZM^W4HZMST(N)
 N ER S ER=$P($G(@$$^W4ORD@(N,"DBF")),"\",6)
 ;
 N ST S ST=""
 ;
 N TRY S TRY=$$TRY(N)
 ;
 S IMGFAX=$$IMGFAX(N)
 ;
 S ST="<span style=""color:darkblue;font-size:"_$$^W3FSZ(7)_""">"
 S ST=ST_"["_($$FAXCOPY^W3R(MSD)+1)_":"_$$SENDEDFAX(N)_"]"
 S ST=ST_"</span>"
 ;
 I $L($$FAX^W4HZMST(N))!$L($$EMAIL^W4HZMST(N)) D  Q ST
 .S ST=ST_$$IMG^W4MMTIME("ShowFax('"_N_"')",IMGFAX)_"&nbsp;"
 .S ST=ST_$ZD(FAXTIME,"24:60")
 .N SND S SND=$$SND2MAIL^W3R(MSD)
 .I ('$$FAX^W4HZMST(N)!$$FAXERR^W4HZMST(N))&(SND=0!(SND=2)) S ST=ST_" "_$$VOSCL
 .I ('$L($$EMAIL^W4HZMST(N))!$$EMAILERR^W4HZMST(N))&(SND=1!(SND=2)) S ST=ST_$$VOSCL
 .I FAXLATE>0 S ST=$$TB(ST,FAXLATE)
 ;
 I TRY<2 D  Q ST
 .S ST=ST_$$IMG^W4MMTIME("ShowRestFax('"_MSD_"')",IMGFAX)_"&nbsp;"
 .S ST=ST_"<span style=""font-weight:bold"">"_$$^%W1DICT("INWAITING")_"</span>"
 .I FAXLATE>0 S ST=$$TB(ST,FAXLATE)
 ;
 I TRY<3 D  Q ST
 .S ST=ST_$$IMG^W4MMTIME("ShowFax('"_N_"')",IMGFAX)_"&nbsp;"
 .S ST=ST_$$^%W1DICT("RETRY",TRY)
 .I FAXLATE>0 S ST=$$TB(ST,FAXLATE)
 ;
 N ER S ER=$$ER(N)
 S ST=ST_$$IMG^W4MMTIME("ShowFax('"_N_"')",IMGFAX)_"&nbsp;"
 N ERRMSG S ERRMSG=ST_$$^%W1DICT("ERROR",ER)
 N ER1 S ER1="" I ER S ER1=$G(@$$^W4GL("W4FAXERR")@(ER))
 I ER1'="" S ERRMSG=$$^%W1DICT(ER1)
 Q ERRMSG_" <input type=""button"" value="""_$$^%W1DICT("SENDAGAIN")_""" onClick=""SendAgain('"_N_"')"" >"
 ;
 ;
IMGFAX(N) ;
 N IMG S IMG="w4mmimg.png"
 N MSDHZ S MSDHZ=$$MSDHZM^W4HZMST(N)
 I MSDHZ,$$ARMFAX^W3R(MSDHZ) S IMG="w4finger.png"
 Q IMG
 ;
SENDEDFAX(N) ;
 N I S I=0
 N N1 S N1="" F  S N1=$O(@$$^W4ORD@(N,"FAXSTA",N1)) Q:N1=""  I $G(^(N1))=0 S I=I+1
 Q I
 ;
FAXLATE(N) ;
 N DIF
 N RCVTIME S RCVTIME=$$DATCB^W4HZMST(N)
 ;
 N DT S DT=$$^%L1DC($P(RCVTIME," "),3)
 ;
 S RCVTIME=DT_","_(($P(RCVTIME,"  ",2)*3600)+($P($P(RCVTIME,"  ",2),":",2)*60))
 ;
 N FAXTIME S FAXTIME=$$FAXTIME(N)
 ;
 I 'FAXTIME D
 .S DIF=$$DIFTIME($H,RCVTIME)
 ;
 I FAXTIME D
 .S DIF=$$DIFTIME(FAXTIME,RCVTIME)
 ;
 S DIF=DIF-5
 ;
 I DIF<5 Q 0
 I DIF<10 Q "1\"_DIF
 I DIF<15 Q "2\"_DIF
 Q "3\"_DIF
 ;
 ;
SHOWFAX(N) ;
 N FAX S FAX=$$FAX^W4HZMST(N)
 N FAXTRY S FAXTRY=$$FAXTRY^W4HZMST(N)
 N MAIL S MAIL=$$EMAIL^W4HZMST(N)
 N MAILTRY S MAILTRY=$$EMAILTRY^W4HZMST(N)
 N COMMENT S COMMENT=$$COMMENT(N)
 N FAXER S FAXER=$$FAXERR^W4HZMST(N)
 N MAILER S MAILER=$$EMAILERR^W4HZMST(N)
 N ST S ST=""
 ;
 I $D(@$$^W4ORD@(N,"FAXSTA")) S ST=$$HISTFAX(N) G SHOWFAXEM
 ;
 I $L(FAX) S ST=FAX
 I FAXER S ST=FAXTRY_" - ERROR "_FAXER
 I 'FAXER,FAX="",FAXTRY="" S ST="FAX ERROR"
 ;
SHOWFAXEM ;
 I $L(MAIL),'MAILER D
 .S ST=ST_$S($L(ST):" <BR> ",1:"")_MAIL
 ;
 I MAILER D
 .S ST=ST_$S($L(ST):" <BR> ",1:"")_MAILTRY_" - ERROR "_MAILER
 ;
 I $L(COMMENT) S ST=ST_" <BR> "_COMMENT
 Q ST
 ;
SHOWDIF(TIME) ;
 Q "<span style=""font-weight:bold""> [+"_TIME_"] </span>"
 ;
MSD(HZ) ;
 Q $$MSDHZM^W4HZMST(HZ)
 ;
SETOK(HZ)
 N MSD S MSD=$$MSD(HZ) Q:'MSD
 S $P(@$$^W4ORD(HZ)@(HZ,"DBF"),"\")=4
 S $P(@$$^W4ORD(HZ)@(HZ,"DBF"),"\",2)=$H
 S $P(@$$^W4ORD(HZ)@(HZ,"DBF"),"\",6)=0
 ;
 I $$MM^W4PRM D
 .N HACHANA S HACHANA=$$HACHANA^W3R(MSD) S:'HACHANA HACHANA=30
 .S HACHANA=HACHANA*60
 .N READYTIME
 .S READYTIME=$H*86400+$P($H,",",2)+HACHANA
 .S $P(@$$^W4ORD(HZ)@(HZ,"READY"),"\")=(READYTIME\86400)_","_(READYTIME#86400)
 Q
 ;
DIFTIME(T1,T2) ;
 Q $$DIF^%L1TIME(T1,T2)
 ;
TB(ST,TIME) ;
 S ST="<table width=""100%""><tr><td width=""70%"">"_ST_"</td>"
 S ST=ST_"<td style=""font-weight:bold""> [+"_TIME_"] </td>"
 S ST=ST_"</tr></table>"
 Q ST
 ;
VOSCL(STAM) ;
 Q " <span style=""color:red"">!</span>"
 ;
CHNCOLOR ;
 N A,A1
 N FLFAX1 S FLFAX1=FLFAX_"__1"
 O FLFAX:(REWIND:READONLY)
 U 0 I $$^%L1ZOS(10,FLFAX1)>0 ZSY "rm "_FLFAX1
 O FLFAX1:(WRITE:NEWVERSION:REWIND)
 F  U FLFAX R A Q:$ZEOF  D
 .S A1=$$CHNCOLOR1(A)
 .U FLFAX1 W A1,!
 C FLFAX,FLFAX1
 U 0 ;
 I $$^%L1ZOS(10,FLFAX)>0 ZSY "rm "_FLFAX
 ZSY "mv "_FLFAX1_" "_FLFAX
 I $$^%L1ZOS(10,FLFAX1)>0 ZSY "rm "_FLFAX1
 Q
 ;
CHNCOLOR1(A) ;
 N A1,J,J1,JJ
 S A1="",J=0,J1=0
CHNCOLOR2 ; 
 S J=J+1 I J>$L(A) G CHNCOLORE
 I $E(A,J,J+5)="color:",$E(A,J-1)'="-" D  G CHNCOLOR2
 .F JJ=J+6:1:$L(A) Q:$E(A,JJ)=""""  Q:$E(A,JJ)=";"
 .S SMB=";" I $E(A,JJ)="""" S SMB=""""
 .S A1=A1_"color:black"_SMB
 .S J=JJ
 ;
 S A1=A1_$E(A,J)
 G CHNCOLOR2
CHNCOLORE ; 
 Q A1
 ;
HISTFAX(HZ) ; 
 N (JB,%ARG,%REM,HZ)
 N ST S ST=""
 N N S N="" F  S N=$O(@$$^W4ORD@(HZ,"FAXSTA",N),-1) Q:N=""  D
 .S A=$G(^(N))
 .S FAX=$P(N,"_",2)
 .S TIME=$P(N,"_")
 .S H=$E(TIME,1,5)_","_+$E(TIME,6,10)
 .S STAT=$S($P(A,"~"):"ERROR "_$P(A,"~"),'$P(A,"~",2):"OK",1:$P(A,"~",3))
 .S ST=ST_$ZD(H,"DD.MM.YY 24:60")_" "_FAX_" "_STAT_"<BR>"
 Q ST
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
