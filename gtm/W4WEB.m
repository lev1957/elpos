W4WEB ; [ 13.04.21 11:49 ] [ 17.03.19 15:08 ] [ 07.03.19 12:22 ] 
 ; --- SHIDUR KVAZIM LE SHARAT
 ; -- PARAMETRIM : ^P1PRM("WEB","MSD")
 ;                 ^P1PRM("WEB","SRVADDR")
 ;-----------------------------------------------
BG S $ZT="S zr=$R ZG "_$ZL_":ER^W4WEB"
 ;;H 2 Q
 ;;I 1/0
 I '$G(JB) S JB=$$^%W1SsID("W4WEB")
 I $$FLAG("WEB") Q
 S @$$^W4flag@("WEB")=$$^W4MYDVN
 D ^W4IN
 ;
CYC ;
 S $ZT="S zr=$R ZG "_$ZL_":ER^W4WEB"
 ;
 S P1PCDOS=$G(P1PCDOS)+1
 I '(P1PCDOS#50),$$^%L1FLAG("^flag(""WEB"")") Q
 I '(P1PCDOS#50) D HZLINKW^W3NEWHZN ;-- BDIKA MA SHULAM
 ;
 I $D(^[$$^W3MAIN]STLOOP("WEB")) D KILLFLAG("WEB") Q
 I $D(^[$$^W3MAIN]STLOOP("PC")) D KILLFLAG("WEB") Q
 ;
EC ;
 S GLWEB="^[$$^W3MAIN]P1WEB"
 ;
 S WEBMSD="" F  S WEBMSD=$O(@GLWEB@(WEBMSD)) Q:WEBMSD=""  D  ;
 .N FLIND S FLIND=""
 .F  S FLIND=$O(@GLWEB@(WEBMSD,FLIND)) Q:FLIND=""  I FLIND'="PROT" D  H 1
 ..N FL,GLOB,ADDR,ZSY S ZSY=0
 ..S FL=$G(@GLWEB@(WEBMSD,FLIND,"FL")) I FL="" S ZSY=-1 G ES
 ..I FL'["_" S FL=FL_"_"_WEBMSD
 ..I $L($G(@GLWEB@(WEBMSD,FLIND,"DOP"))) D
 ...S FL=FL_"-"_^("DOP")
 ..N ENDFL S ENDFL=FL_".END"
 ..S GLOB=$G(@GLWEB@(WEBMSD,FLIND,"GLOB")) I GLOB="" S ZSY=-2 G ES
 ..S ADDR=$G(@$$^W4PRM@("WEB","SRVADDR")) Q:ADDR=""
 ..;
 ..I '$$^%L1G2F(GLOB,FL) S ZSY=-3 G ES
 ..
 ..S %L2MODEM("WEB")=1
 ..D ^%L1FTP(ADDR,FL) I $ZSY S ZSY=$ZSY G ES
 ..
 ..O ENDFL:(REWIND:NEWVERSION) U ENDFL W "1",! C ENDFL ; -- SEND ENDFILE
 ..S %L2MODEM("WEB")=1
 ..H 1 D ^%L1FTP(ADDR,ENDFL)
 ..S ZSY=$ZSY
ES ..;
 ..I 'ZSY D
 ...S @GLWEB@(WEBMSD,"PROT",$O(@GLWEB@(WEBMSD,"PROT",99999),-1)+1)="OK\"_FL_"\"_$ZD($H,"DD.MM.YY  24:60")
 ..
 ..K @GLWEB@(WEBMSD,FLIND) K @GLOB
 ..
 ..I ZSY S @GLWEB@(WEBMSD,"PROT",$O(@GLWEB@(WEBMSD,"PROT",99999),-1)+1)="NOK\"_FL_"\"_$ZD($H,"DD.MM.YY  24:60")_"\"_ZSY
 ..I $D(FL),$$^%L1ZOS(2,FL)
 ..I $D(ENDFL),$$^%L1ZOS(2,ENDFL)
 ;
 H 2 G CYC
 Q
 ;
ER ;
 S $ZT="S zr=$R ZG "_$ZL_":ER^W4WEB"
 ;;I 1/0
 D KILLFLAG("WEB")
 D SVER^%L1X
 H 12 G CYC
ER1 H
 ;
TV S $ZT="S zr=$R ZG "_$ZL_":ER^W4WEB"
 D KILLFLAG("WEB") G BG
 ;
FLAG(IND) ;
 I $G(@$$^W4flag@(IND)),$G(@$$^W4flag@(IND))'=$$^W4MYDVN Q 1
 Q 0
 ;
KILLFLAG(IND) ;
 K @$$^W4flag@(IND)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
