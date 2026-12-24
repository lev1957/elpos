W4BCKUP(JB) ; [ 08.06.25 12:15 ] [ 27.03.24 06:58 ] [ 26.03.24 12:01 ] 
 N (JB,%ARG,%REM)
 ;
 I $G(@$$^W4PRM@("NOGIB")) Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 D TMP K @TMP S SH=0,SHSY=0 K ^ZSY
 ;
 S PATH=$$PATHGB^W4FGIB
 ;
 ZSY "rm "_PATH_"KLS"_$ZD($H-12,"YYMMDD")
 ZSY "mv "_PATH_"\#KLS "_PATH_"KLS"_$ZD($H-1,"YYMMDD")
 ZSY "rm "_PATH_"KLZ"_$ZD($H-12,"YYMMDD")
 ZSY "mv "_PATH_"\#KLZ "_PATH_"KLZ"_$ZD($H-1,"YYMMDD")
 ;
 D W("TABLESSAVINGINPROCESS")
 ;
 D SVSHP(PATH_"#KLS","%GSKLS")
 D SVSHP(PATH_"#KLZ","%GSKLZ")
 ;
 S BACKDB="BACKDB"
 S BACKUTL="sudo -u gtmuser /pos/sbin/backdb.sh"
 ;
 O BACKDB:(COMMAND=BACKUTL)::"PIPE"
 U BACKDB
 F  R ST Q:$ZEOF  D W^%W1GS(ST,"font-weight:bold")
 C BACKDB
 ;
 N CMD S CMD="zip /home/gtmuser/GIB "_PATH_"\#KLS "_PATH_"\#KLZ"
 ZSY CMD
 S CMD="mv /home/gtmuser/GIB.zip /home/gtmuser/\#GIB.zip"
 ZSY CMD
 ;
 S @$$^W4GL("P1BACKUP")@(+$H)=$H
 D W("SAVINGFINISHED")
 D PUT^%W1PRM("ENDBACKUP",1)
 Q
 ;
 ;
SVSHP(%ZD,CD) ;
 N %GN K %ZG
 N N S N="" F  S N=$O(@$$^W4SHP@(CD,N)) Q:N=""  D
 .S %GN=$G(^(N)) Q:%GN=""
 .S:$E(%GN)="^" %GN=$E(%GN,2,20)
 .S %GN=$$SPA^%L1FRM(%GN) Q:%GN=""
 .S %GN=$$^W4GL(%GN)
 .S %ZG(%GN)=""
 ;
 D TV^%W1GS
 Q
 ;
 ;
W(TXT,COLOR,DIR) ;
 I '$D(DIR) S DIR=$$^%W1DIR
 N A
 S A="<div dir="""_DIR_""" style=""text-align:center;"_$$FONTFM^W3CSS
 I $L($G(COLOR)) S A=A_";color:"_COLOR
 S A=A_""">"
 S A=A_"<h2" N PRM S PRM=""
 S A=A_">"
  I $E(TXT,1,2)="<>" S A=A_$E(TXT,3,$L(TXT))
  E  D
  .I TXT[";" S PRM=$P(TXT,";",2,20)
  .S A=A_$$^%W1DICT($P(TXT,";"),PRM)
 S A=A_"</h2>"
 S A=A_"</div>"
 D TMP S SH=SH+1,@TMP@(SH)=A
 Q
 ;
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
SPACE(COUNT) ;
 D TMP
 N I F I=1:1:COUNT S SH=SH+1,@TMP@(SH)="<br>"
 Q
 ;
 ;
ZSY(CMD) ;
 ZSY CMD
 D W("<E>"_CMD_"  $ZSY="_$ZSY_"<E>","black")
 S SHSY=SHSY+1
 S ^ZSY(SHSY)=CMD_"  $ZSY="_$ZSY
 ;W CMD,!
 ;H 1
 Q
 
 
 
 
 
 
 
 
 
