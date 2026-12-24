W3ASKIT(STAM) ; [ 27.07.26 11:43 ] [ 19.05.26 15:51 ] [ 29.12.24 12:04 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(JB) S JB=$$^%W1SsID("ASKIT")
 D ^%L1TS
 S MYDVN=$$^%L3MYDVN
 N FILE S FILE=$$OU^W3ASKPTH
 I $$^%L1ZOS(2,FILE)
 N FILEIN
 S FILEIN=$$IN^W3ASKPTH
 ;
 ;--- FORM-E ZAPROSA
 O FILEIN:(NEWVERSION:REWIND)
 S SRVADR=$$^W3ASKURL
 S URL=SRVADR_"w3ansit.jsp?"
 S PRM="MSDR="_$$MSDR_"&MSD="_$$MSD_"&PSW="_$$PSW
 U FILEIN W "" ;;url="_URL_PRM
 C FILEIN
 ;
 D SEND^W3ASKFD1(FILEIN,URL,PRM,"") ;
 ;
 ;;ZSY "curl -s -m 90 -o "_FILE_" -K "_FILEIN
 ;
 I $ZSY'=0 D  Q "CONNECTERROR<>"_$ZSY
 .S ^W3ASKIT($$IND)=$ZSY
 ;
 Q $$READIT(FILE)
 ;
 ;
READIT(FILE)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
 N A,A0,A1,I,I1,N,GLP,GLP1,MAC S A=""
 ;
 N GL S GL=$$^W4MAIN("TMPIT")
 K @GL S I=0
 ;
 N BL S BL=1800
 O FILE:(READONLY:REWIND)
 ;
 ;---- RECEIVE ITEMS INTO TEMPORARY FILE TMPIT
 U FILE F  R A Q:$ZEOF  D
 .S A1=$E(A,1,BL) Q:A1=""
 .S I=I+1,@GL@(I)=$TR(A1,TSS,TS0)
 .S I1=0 I $L(A)>BL F  D  Q:(BL*(I1+1))>$L(A)
 ..S I1=I1+1,@GL@(I,I1)=$TR($E(A,BL*I1+1,BL*(I1+1)),TSS,TS0)
 C FILE
 ;
 D IT4WEB(GL) 
 Q 1 
 ;
 ;
IT4WEB(GL) ;
 ; ---- FORM-E %L1GS("SV") & ZACHISTKA STARYH ITSRV* GLOBALS
 ;
 N N
 S N="" F  S N=$O(^[$$^W3MAIN]SHP("%GSPAR",N)) Q:N=""  D
 .N GLP S GLP=$$SPA^%L1FRM($G(^(N))) S:$E(GLP)="^" GLP=$E(GL,2,20) Q:$E(GLP)'?1U
 .S GLP=$$SPA^%L1FRM(GLP)
 .S %L1GS("SV",GLP)=""
 .K @("ITSRV"_GLP)
 ;
 N GLLK,GLLKNET
 S GLLK="^LKH",GLLKNET="^LKSRV"
 K @GLLKNET
 ;
 ;--- READ FROM SERVER ITSTRV* GLOBALS
 ;
 N A,PR,PR1,IND,CONT,FLBACK
 S PR=0,PR1=0
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D 
 .S A=$G(^(N))
 .I A["<ItemsGlobals>" S PR=1 Q
 .I A["<ItemGroups>" S PR=2 Q
 .I A["</ItemsGlobals>" S PR=0 Q
 .I A["</ItemGroups>" S PR=0 Q
 .Q:'PR
 .S IND=$P(A,"=")
 .S CONT=$P(A,"=",2,255)
 .I $E(IND,1,2)="^|" D
 ..S IND="^"_$P(IND,"|",3)
 .I $E(IND)'="^" Q
 .S @IND=CONT
 .I PR=1 S PR1=1
 .I PR=2 S PR1=2
 ;
 I 'PR1 Q
 ;
 I PR1=2 D  K ^GRNET ;;  Q  ; -- GROUPS 
 .I $D(^GRNET)>9 D
 ..S CD="" F  S CD=$O(^GRNET(CD)) Q:CD=""  D
 ...N A,ACT
 ...S A=$G(^(CD))
 ...S ACT=$P(A,"\",2)
 ...I ACT=1!(ACT="") S ^W3SUG(CD)=1
 ...I ACT=0 S ^W3SUG(CD)=0
 ;
 I '$D(NOKILLGL) K @GL
 ;
 ; -- SAVE OLD GLOBALS
 ;
 S FLBACK="/home/gtmuser/PARG.OLD"
 O FLBACK:(WRITE:NEWVERSION)
 U FLBACK
  W "%GO Global Output Utility",!
  W "GT.M "_$ZD($H,"DD-MM-YEAR 24:60"),!
  S GLP="" F  S GLP=$O(%L1GS("SV",GLP)) Q:GLP=""  D
  .S GLP1="^"_GLP
  .I $D(@GLP1)=0 Q
  .S MAC=GLP1_"("""")"
  .F  S MAC=$Q(@MAC) Q:MAC=""  Q:MAC'[GLP1  D
  ..W MAC,!
  ..W $G(@MAC),!
  W "",!,"",!
 C FLBACK
 ;
 ; -- ITSRV* GLOBALS --> GLOBALS
 ;
 S GLP="" F  S GLP=$O(%L1GS("SV",GLP)) Q:GLP=""  D
 .Q:GLP="PAR"
 .Q:GLP="PARSUG"
 .Q:GLP="W3PAR"
 .Q:GLP="W3SUG"
 .Q:GLP="PARLKH"
 .Q:GLP="PARSLK"
 .;;I $D(@("^ITSRV"_GLP))<10 Q
 .K @("^"_GLP)
 .X "M ^"_GLP_"=^ITSRV"_GLP
 .K @("^ITSRV"_GLP)
 ;
 S N="" F  S N=$O(^ITSRVPAR(N)) Q:N=""  D
 .S A=$G(^(N))
 .S A0=$G(^PAR(N))
 .I $$PAPJ^W4PRM S ^PAR(N)=A Q  ; -- 28.08.22
 .S ^PAR(N)=$P(A,"**",1,10)_"**"_$P(A0,"**",11)_"**"_$P(A,"**",12,255)
 ;
 K ^ITSRVPAR
 ;
 S N="" F  S N=$O(^ITSRVPARSUG(N)) Q:N=""  D
 .N A1 S A1=$G(^PARSUG(N,1))
 .M ^PARSUG(N)=^ITSRVPARSUG(N)
 .I $$PAPJ^W4PRM Q
 .S $P(^PARSUG(N,1),"\",7)=$P(A1,"\",7)
 ;
 I $D(^ITSRVPARSUG)>9 D
 .S N="" F  S N=$O(^PARSUG(N)) Q:N=""  I '$D(^ITSRVPARSUG(N)) K ^PARSUG(N)
 .K ^ITSRVPARSUG
 ;
 I $D(^ITNET)>9 D
 .M ^MHT0=^MHT
 .K ^W3PAR,^MHT N CD,CDT
 .S CD="" F  S CD=$O(^ITNET(CD)) Q:CD=""  D
 ..N A,A1,MH,ACT
 ..S A=$G(^(CD))
 ..S MH=$P(A,"\"),ACT=$P(A,"\",2)
 ..I ACT=1!(ACT="") S ^W3PAR(CD)=1
 ..I ACT=0 S ^W3PAR(CD)=0
 ..S $P(^PAR(CD),"**",2)=MH
 ;
 S N="" F  S N=$O(^PAR(N)) Q:N=""  S:$P(^(N),"**",11)="" $P(^(N),"**",11)="G" 
 ;
 ;;S N="" F  S N=$O(^P1SETA(N)) Q:N=""  D UPDATE^W3SETIDK(N)
 ;
 S CD="" F  S CD=$O(^ITNET(CD)) Q:CD=""  D
 .S CDT="" F  S CDT=$O(^ITNET(CD,CDT)) Q:CDT=""  D
 ..S A1=$G(^(CDT))
 ..S ^MHT(CD,CDT)=A1
 ;
 K ^ITNET
 ;
 N DP,DP1,DP2 S DP=$G(@$$^W4PRM@("NETLK")) 
 S DP1=$P(DP,":"),DP2=$P(DP,":",2)
 ;
 I DP1,DP2,$D(^LKSRV)>9 D
 .S FLBACK="/home/gtmuser/LKHG.OLD"
 .O FLBACK:(WRITE:NEWVERSION)
 .U FLBACK
 . W "%GO Global Output Utility",!
 . W "GT.M "_$ZD($H,"DD-MM-YEAR 24:60"),!
 . S GLP1="^LKH"
 . I $D(@GLP1)=0 Q
 . S MAC=GLP1_"("""")"
 . F  S MAC=$Q(@MAC) Q:MAC=""  Q:MAC'[GLP1  D
 . .W MAC,!
 . .W $G(@MAC),!
 . W "",!,"",!
 .C FLBACK
 .;
 .N GL S GL="^LKH"
 .N N S N=999 F  S N=$O(^LKSRV(N)) Q:N=""  D
 ..I N'<DP1,N'>DP2 D
 ...N ITRA S ITRA=$$ITRA^W4L(N)
 ...M ^LKH(N)=^LKSRV(N)
 ...S $P(^LKH(N,2),"*",4)=ITRA
 .K ^LKSRV
 ;
 S ^W3ASKIT($$IND)="OK"
 ;
 Q
 ; 
 ; 
IND(STAM) ; 
 Q +$H_$TR($J($P($H,",",2),5)," ",0)
 ;
SRVADR(STAM) ;
 N A S A=$G(^P1PRM("IT4WEB","SRVADR"))
 I A="",$L($G(^P1PRM("WEB","SRVADR"))) S A=^("SRVADR")
 Q A 
 ;
MSDR(STAM) ; 
 N A S A=$G(^P1PRM("IT4WEB","MSDR"))
 I A="",$L($G(^P1PRM("WEB","MSDR"))) S A=^("MSDR")
 Q A 
 ;
MSD(STAM) ; 
 N A S A=$G(^P1PRM("IT4WEB","MSD"))
 I A="",$L($G(^P1PRM("WEB","MSD"))) S A=^("MSD")
 Q A 
 ;
PSW(STAM) ;
 N A S A=$G(^P1PRM("IT4WEB","PSW"))
 I A="",$L($G(^P1PRM("WEB","PSW"))) S A=^("PSW")
 Q A 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
