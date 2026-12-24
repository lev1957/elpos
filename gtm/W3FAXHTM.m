W3FAXHTM(HZ,MSD,TSTORD) ; [ 20.03.25 13:55 ] [ 29.10.18 09:36 ] [ 09.11.15 15:16 ] 
 ;------------------------------------------
 ; TSTORD - FROM ^W3MSGTRM - NOT DEFINED
 ; TSTORD=2  - HAZAAT MAHIR
 ;------------------------------------------
 N (JB,%ARG,%REM,HZ,MSD,TSTORD)
 S W3ORDLS=HZ
 ;
 I $$FAX2MAIL^W3PRM S A=$$SNDMAIL(HZ,MSD) I A=1 Q
 ;
 I $$FAX(MSD)="" G END  ; -- LO MESHADER IM FAX MATHIL MI-! & 'FROM W3TSTORD
 ;
 S @$$^W3ORD(HZ)@(HZ,"DBF")="3\"_$H_"\"_MSD_"\"_$$FAX(MSD)_"\"_$G(TSTORD)
 ;
 I '$D(JB) S JB=$$^%W1SsID("W3ORD")
 S FLFAX=$$WEBL^W3MAIN_MSD_"/fax/FAX"_HZ_"."_MSD
 ;
 N $ZT ;;S $ZT="G END"
 ;
 C FLFAX O FLFAX:(NEWVERSION:WRITE)
 U FLFAX W "<html><body>",!
 N W3FAXHTM S W3FAXHTM=1
 I $$^%L1ZOS(10,$$WEBL^W3MAIN_"w3hdfax"_MSD_".gif")>-1 D
 .W "<div align=""center""><img src="""_$$WEB^W3MAIN_"w3hdfax"_MSD_".gif""><br><br></div>",!
 ;
 S VW=1
 I $P($G(TSTORD),"-",2)=0 S VW=1.5,COMPRVIEW=1
 D ^W3ORDVW(VW)
 W "</body></html>",!
 C FLFAX
 ;
 S FX2="cat "_FLFAX_" | mail -n -s ""order "_HZ_""" "_$$FAX(MSD)_"@fax.tc"
 ;
 D PUT^%W3DEB("W3FAXHTM","FX2=FX2")
 N E1,E2
 ZSY FX2 S E2=$ZSY
 I '$ZSY S $P(@$$^W3ORD(HZ)@(HZ,"DBF"),"\")=4
 D PUT^%W3DEB("W3FAXHTM","E1=E1&E2=E2")
 ;
END Q
 ;
 ;
FAX(MSD) ;
 ;
 N FAX
 I +$G(TSTORD)=2 D  Q FAX  ; -- HAZAAT MAHIR NURIT
 .S FAX=$$FAX^W3HZMST(HZ,$$^W3ORD) Q:FAX
 .N LK S LK=$$CODE^W3HZMST(HZ,$$^W3ORD)
 .S LK=$TR(LK,"!-","")
 .S FAX=$$FAX^W3L(LK,$$^W3ORD)
 ;
 S FAX=$TR($$FAX^W3R(MSD),"-","")
 ;
 I '$$FAXALW(MSD,FAX),'$G(TSTORD) Q ""
 S:$E(FAX)="!" FAX=$E(FAX,2,20)
 Q:$L(FAX)<7 ""
 Q FAX
 ;
 ;
FAXALW(MSD,FAX) ;
 I $E(FAX)="!" Q 0
 Q $$FAXALW^W3R(MSD)
 ;
SNDMAIL(HZ,MSD) ;
 N (JB,%ARG,%REM,HZ,MSD,MSG2HOST)
 S RESTEMAIL=$$EMAIL^W3R(MSD)
 S LINK=$$MAINPAGE()_"w3ordvw.jsp?JB="_HZ_"&W3ORDLS="_HZ_"&RCV=1"
 S DET=1
 S LINK=LINK_"&COMPRVIEW="_'DET
 S ^LL(2)=RESTEMAIL_"\"_LINK_"\"_HZ_"\"_MSD_"\"_DET
 ;
 S FROM=$$EMAIL^W3L($$LKHN^W3HZMST(HZ))
 S SMTP=$$SMTP^W3R(MSD)
 S USER=$$USER^W3R(MSD)
 S SERV=$$MAILSERVER^W3R(MSD)
 I SERV'["@" S SERV=$$EMAIL^W3R(MSD)
 S SERV=$P(SERV,",")
 I $D(MSG2HOST) S FROM=SERV
 ;
 S PSW=$$PSWMAIL^W3R(MSD)
 ;
 S HDMAIL="Order"
 I $D(MSG2HOST) S HDMAIL="New Order"
 S HDMAIL=HDMAIL_"-"_HZ
 ;
 S FILE="/tmp/sndmail"_$G(JB)_".html"
 O FILE:(NEWVERSION:REWIND:WRITE) U FILE
  W "<html><body>",!
   W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
   N CLICK S CLICK=$$^%W1DICT("CLICKORDER")
   ;;W "From :<a href=""mailto:"_FROM_""" >"_FROM_"</a>",!
   W "<br /><br />",!
   W "<a href="""_LINK_""">"_CLICK_"</a>",!
  W "</body></html>",!
 C FILE
 ;
 S MSG="/pos/sbin/smail.py -m """_SMTP_""" -u """_USER_""" -p """_PSW_""" -j """_HDMAIL_"""  -s """_SERV_""" -y """_SERV_""" -r """_RESTEMAIL_""" -b """_FILE_""""
 ZSY MSG
 G EM
 ;
 N FLM S FLM="/tmp/tmpcmd"_JB
 C FLM:(DELETE)
 O FLM:(REWIND:NEWVERSION:WRITE:SYSTEM="rwx":GROUP="rx":WORLD="rx")
 U FLM
  W "#!/bin/bash",!
  W MSG,!
 C FLM
 ZSY "chmod 755 "_FLM
 ZSY FLM
 ;
EM ;
 S ^AL(HZ,"W3FAXHTM","MSG")=MSG_"\"_$ZSY
 I '$ZSY,'$D(MSG2HOST) S @$$^W3ORD(HZ)@(HZ,"EMAIL")=$H Q 1
 I '$ZSY,$D(MSG2HOST) S @$$^W3ORD(HZ)@(HZ,"SND2ME")=$H Q 1
 Q "ERROR : "_$ZSY
 ;
 ;
MAINPAGE(STAM) ;
 Q $$WEB^W3MAIN
 
 
