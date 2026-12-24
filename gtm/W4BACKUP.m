W4BACKUP(JB) ; [ 01.11.25 12:48 ] [ 26.03.24 12:05 ] [ 03.01.24 06:22 ] 
 ;;!!!!!!!!!!!! --------- OLD VERSION - NOT IN USE  ----------- !!!!!!!!!!!!
 N (JB,%ARG,%REM)
 ;
 I $G(@$$^W4PRM@("NOGIB")) Q
 ;
 ;;S %MSG=" ... oznd `p` ... mipezp qiqa ly ieaib rvazn ",%MSG("DLY")=10 D ALL^P1PC
 ;;N %ZG S %ZG("^FILE")=1,%ZD="#FILE"
 ;;D TV^%L1GS
 ;
 D TMP K @TMP S SH=0,SHSY=0 K ^ZSY
 ;
 D W("TABLESSAVINGINPROCESS")
 S PATH=$$PATHGB^W4FGIB
 ;
 ZSY "rm "_PATH_"KLS"_$ZD($H-10,"YYMMDD")
 ZSY "mv "_PATH_"\#KLS "_PATH_"KLS"_$ZD($H-1,"YYMMDD")
 ZSY "rm "_PATH_"KLZ"_$ZD($H-10,"YYMMDD")
 ZSY "mv "_PATH_"\#KLZ "_PATH_"KLZ"_$ZD($H-1,"YYMMDD")
 ;
 D SVSHP(PATH_"#KLS","%GSKLS")
 D SVSHP(PATH_"#KLZ","%GSKLZ")
 ;
 I $ZGBLDIR["/mumps.gld" D
 .D CP("mumps","DEFAULT")
 ;
ML ;
 S ZGBLDIRO=$ZGBLDIR
 S ZDIRO=$ZDIR
 ;
 S PATH=$$PATHGB^W4FGIB
 ;
 ;;I $G(^PLUK)["MLY" D
 .S $ZGBLDIR=PATH_"/mly/mly.gld"
 .S $ZDIR=PATH_"/mly"
 .D CP(PATH_"/mly/mly","MLY")
 .S $ZGBLDIR=ZGBLDIRO
 .S $ZDIR=ZDIRO
 ;
 S @$$^W4GL("P1BACKUP")@(+$H)=$H
 D W("SAVINGFINISHED")
 D PUT^%W1PRM("ENDBACKUP",1)
 ;
 ZSY "zip /home/gtmuser/\#GIB "_PATH_"\#KLS "_PATH_"\#KLZ"
 Q
 ;
CP(DB,REG) ;
 D SPACE(2)
 D W("DBCOPY;<E>"_DB_"<E>")
 ;
 N PATH2GIB S PATH2GIB=$$PATHGB^W4FGIB
 S DBB=$ZDIR
 ;D
 .I DBB="" S DBB=DB Q
 .I $E(DBB,$L(DBB))="/" S DBB=$E(DBB,1,$L(DBB)-1)
 .S DBB=DBB_"/"_$S(DB["/":$P(DB,"/",$L(DB,"/")),1:DB)
 ;
 D ZSY("rm -f %l1cp."_$G(JB))
 ;
 N DIST S DIST="/opt/gtm53004A/" ;$ZDIR ; $ZTRNLNM("gtm_dist")_"/" ; -- SYSTEM DIRECTORY
 N TXT S TXT=DIST_"mupip INTEG -fu -reg "_REG_" 2> %l1cp."_$G(JB)
 ;
 D ZSY("export gtmgbldir="_$zgbldir_";"_TXT)
 ;
 I $ZSY D  Q
 .D SPACE(2)
 .;;W "<h2 style=""color:red"">DB_" - DATABASE ERRORS FOUND - BACKUP CANCELLED !!!</h2>",!
 .D W("BACKUPCANCELLED","red")
 ;
 I $$^%L1ZOS(10,PATH2GIB_DB_"b.dat")'<0 D
 .D ZSY("rm "_PATH2GIB_DB_"bo.dat")
 .D ZSY("mv "_PATH2GIB_DB_"b.dat "_PATH2GIB_DB_"bo.dat")
 ;
 I $$^%L1ZOS(10,PATH2GIB_DB_"b1.dat")'<0 D
 .D ZSY("rm "_PATH2GIB_DB_"bo1.dat")
 .D ZSY("mv "_PATH2GIB_DB_"b1.dat "_PATH2GIB_DB_"bo1.dat")
 ;
 S TXT=DIST_"mupip BACKUP "_REG_" "_PATH2GIB_DB_"b.dat"
 D ZSY("export gtmgbldir="_$zgbldir_";"_TXT)
 Q
 ;
SVSHP(%ZD,CD) ;
 N %GN K %ZG
 N N S N="" F  S N=$O(@$$^W4SHP@(CD,N)) Q:N=""  D
 .S %GN=$G(^(N)) Q:%GN=""
 .S:$E(%GN)="^" %GN=$E(%GN,2,20)
 .S %GN=$$^W4GL(%GN)
 .S %ZG(%GN)=""
 ;
 D TV^%W1GS
 Q
 ;
W(TXT,COLOR) ;
 N A
 S A="<div dir="""_$$^%W1DIR_""" style=""text-align:center;"_$$FONTFM^W3CSS
 I $L($G(COLOR)) S A=A_";color:"_COLOR
 S A=A_""">"
 S A=A_"<h2" N PRM S PRM=""
 S A=A_">"
  I TXT[";" S PRM=$P(TXT,";",2,20)
  S A=A_$$^%W1DICT($P(TXT,";"),PRM)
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
ZSY(CMD) ;
 ZSY CMD
 D W("<E>"_CMD_"  $ZSY="_$ZSY_"<E>","black")
 S SHSY=SHSY+1
 S ^ZSY(SHSY)=CMD_"  $ZSY="_$ZSY
 ;W CMD,!
 ;H 1
 Q
 
 
 
 
 
 
 
 
 
 
