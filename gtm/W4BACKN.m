W4BACKN ; [ 06.06.10 13:03 ] [ 05.06.10 20:49 ] [
 N (JB,%ARG,%REM)
 ;
 I $G(@$$^W4PRM@("NOGIB")) Q
 ;
 ;;S %MSG=" ... oznd `p` ... mipezp qiqa ly ieaib rvazn ",%MSG("DLY")=10 D ALL^P1PC
 ;;N %ZG S %ZG("^FILE")=1,%ZD="#FILE"
 ;;D TV^%L1GS
 ;
 D W("TABLESSAVINGINPROCESS")
 D SVSHP("#KLS","%GSKLS")
 D SVSHP("#KLZ","%GSKLZ")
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
 ;;S %MSG=" zkxrn mr cearl ozip . miizqd ieaib",%MSG("DLY")=2 D ALL^P1PC
 Q
 ;
CP(DB,REG) ;
 W "<br><br>",!
 D W("DBCOPY;<E>"_DB_"<E>")
 ;
 N DBB S DBB=$$PATHGB^W4FGIB
 D
 .I DBB="" S DBB=DB Q
 .I $E(DBB,$L(DBB))="/" S DBB=$E(DBB,1,$L(DBB)-1)
 .S DBB=DBB_"/"_$S(DB["/":$P(DB,"/",$L(DB,"/")),1:DB)
 ;
 ZSY "rm -f %l1cp."_$G(JB)
 ;
 N DIST S DIST=$ZTRNLNM("gtm_dist") ; -- SYSTEM DIRECTORY
 N TXT S TXT=DIST_"/mupip INTEG -fu -reg "_REG_" 2> %l1cp."_$G(JB)
 ;
 ZSY "export gtmgbldir="_$zgbldir_";"_TXT
 ;
 I $ZSY D  Q
 .W "<br><br>",!
 .;;W "<h2 style=""color:red"">DB_" - DATABASE ERRORS FOUND - BACKUP CANCELLED !!!</h2>",!
 .D W("BACKUPCANCELLED","red")
 ;
 I $$^%L1ZOS(10,DBB_"b.dat")'<0 D
 .ZSY "rm "_DBB_"bo.dat"
 .ZSY "mv "_DBB_"b.dat "_DBB_"bo.dat"
 ;
 I $$^%L1ZOS(10,DBB_"b1.dat")'<0 D
 .ZSY "rm "_DBB_"bo1.dat"
 .ZSY "mv "_DBB_"b1.dat "_DBB_"bo1.dat"
 ;
 S TXT=DIST_"/mupip BACKUP "_REG_" "_DBB_"b.dat"
 ZSY "export gtmgbldir="_$zgbldir_";"_TXT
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
 W "<script>",!
 W "document.write('"_TXT_"')",!
 W "</script>",!
 Q
