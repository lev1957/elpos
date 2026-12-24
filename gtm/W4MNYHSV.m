W4MNYHSV(DAT) ; [ 18.11.26 10:51 ] [ 14.04.26 02:40 ] [ 08.07.24 08:14 ] 
 N (JB,%ARG,%REM,DAT) 
 S DT=$$^%L1DC(DAT,3)
 S DAT1=$ZD(DT,"DD.MM.YY")
 S DAT=$ZD(DT,"YYMMDD")
 ;
 D ^W4SUMZRO
 D ^W4SUM
 ;
 S RESTSUM=$G(SUMMSD)
 S DLVSUM=$G(SUMMSL)
 S TAWSUM=$G(SUMDLP)+$G(SUMTAW)
 ;
 S CREDSUM=$G(SUMAMSD)+$G(SUMAMSL)+$G(SUMADLP)+$G(SUMATAW)
 ;
 S PD1=$$PD($$^W4GL("TOT")_"("""_DAT_""")")
 S CR1=$G(@$$^W4GL("TOT")@(DAT,"H",1))
 S CA=$G(@$$^W4GL("TOT")@(DAT,"V",1))
 ;
 S PD2=0,CR2=0
 S NZ="" F  S NZ=$O(@$$^W4GL("Z1")@(DAT,NZ)) Q:NZ=""  D
 .S PD2=PD2+$$PD($$^W4GL("Z1")_"("""_DAT_""","""_NZ_""")")
 .S CR2=CR2+$G(@$$^W4GL("Z1")@(DAT,NZ,"H",1))
 ;
 S FILE=$$FILEIN^W4RSTGSN(DT,"deps")
 S PD3=0,CD3=0
 ;
 I $$^%L1ZOS(10,FILE)>-1 D
 .O FILE:(REWIND:READONLY) U FILE
 .
 .I '$$RSTGNEW D
 ..N A F  R A Q:$ZEOF  D
 ...I A["register" S PD3=+$$SPA^%L1FRM($P(A,":",2))
 ...I A["credit" S CR3=+$$SPA^%L1FRM($P(A,":",2))
 .
 .I $$RSTGNEW D
 ..N A F  U FILE R A Q:$ZEOF  D
 ...I $TR(A," ","")["shiftType"":""shiftID" D
 ....N A1 F  U FILE R A1 Q:$ZEOF  Q:A1["{"  Q:A1["}"  D
 .....;;U 0 W A1,!
 .....I A1["totalCharged" S PD3=PD3+$$SPA^%L1FRM($P(A1,":",2))
 .....I A1["totalRefunded" S PD3=PD3+$$SPA^%L1FRM($P(A1,":",2))
 .....;;U 0 W "PD3="_PD3,!
 .
 .C FILE
 ;
 S CAS=$$^W4SUMV(DT,DT)
 S CAJ=$$^W4SUMVJ(DT,DT)
 S @$$^W4GL("W4MNYPR")@($$IND,DT)=PD1_"\"_CR1_"\"_PD2_"\"_CR2_"\"_$G(PD3)_"\"_$G(CR3)_"\"_CA_"\"_CAS_"\"_CAJ
 Q 
 ;
 ;
PD(GL) ;
 N N,Z
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S Z(N)=$G(^(N,1))
 ;
 S Z("V")=0 F J=1:1:9 D
 .;;I J=$$GFC^W4VT,$$PAPJ^W4PRM Q
 .S Z("V")=Z("V")+$G(@("Z(""V"_J_""")"))
 ;
 S Z("A")=$G(Z("F"))+$G(Z("G"))+$G(Z("V"))+$G(Z("MP"))
 ;
 I '$$^W4TIPPD(N) D
 .S Z("A")=Z("A")-$G(Z("T"))
 Q Z("A")
 ;
IND(STAM) ;
 N IND S IND=$G(@$$^W4PRM@("WEB","MSD"))
 I 'IND,$$BRANCH^W4RSTGSN S IND="R"_$$BRANCH^W4RSTGSN
 I IND="" S IND=0
 Q IND
 ;
RSTGNEW() ; 
 I $G(@$$^W4PRM@("RSTGNEW")) Q 1
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

