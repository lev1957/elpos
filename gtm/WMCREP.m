WMCREP(MEDAT,ADDAT) ; [ 23.02.15 08:57 ] [ 21.02.15 14:46 ] [ 06.02.15 10:33 ]
 N (JB,%ARG,%REM,MEDAT,ADDAT,%REPN)
 D ^%W1ARG
 D VRM K @VRM
 ;
 S I=0,(SDISC,SPAY)=0
 S MEDT=$$^%L1DC(MEDAT,3)
 D PUT^%W1PRM("W4DMCMEDT",MEDT)
 S ADDT=$$^%L1DC(ADDAT,3)
 D PUT^%W1PRM("W4DMCADDT",ADDT)
 I ADDT<MEDT S %SC("ER")=1 Q
 ;
 F DT=MEDT:1:ADDT D
 .S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 ..I $D(@$$^W4ORD@(HZ,"MYCH")) D
 ...S N="" F  D CLR S N=$O(@$$^W4ORD@(HZ,"MYCH",N)) Q:N=""  D
 ....
 ....I N="V" D  Q
 .....S N1="" F  S N1=$O(@$$^W4ORD@(HZ,"MYCH","V",N1)) Q:N1=""  I N1?1N.N D  D SETST
 ......S ASM=$G(@$$^W4ORD@(HZ,"MYCH","V",N1,"ID"))
 ......S CLN=$G(@$$^W4ORD@(HZ,"MYCH","V",N1,"CLCOD"))
 ......S CLNAME=$G(@$$^W4ORD@(HZ,"MYCH","V",N1,"CLNAME"))
 ......I CLN,CLNAME="" S CLNAME=$P($G(@$$CL2HZA^WMCGL@(DT,CLN)),"\",2)
 ......S STV=$G(@$$^W4ORD@(HZ,"CB","V",N1))
 ......S CARDTYPE=$E($P(STV,"*"),3,6)
 ......S CARDTYP1=""
 ......I CARDTYPE S CARDTYP1=$$^W4VT(CARDTYPE)
 ......S SUM=$G(@$$^W4ORD@(HZ,"MYCH","V",N1,"AMOUNT"))+$G(@$$^W4ORD@(HZ,"MYCH","V",N1,"TIP"))
 ......S TIP=+$G(@$$^W4ORD@(HZ,"MYCH","V",N1,"TIP"))
 ......S SPAY=SPAY+SUM
 ....
 ....I N="DISC" D  Q
 .....N CLN S CLN="" F  S CLN=$O(@$$^W4ORD@(HZ,"MYCH",N,CLN)) Q:CLN=""  D
 ......N ID S ID="" F  S ID=$O(@$$^W4ORD@(HZ,"MYCH",N,CLN,ID)) Q:ID=""  D  D SETST
 .......N AA S AA=$G(^(ID))
 .......S DISCTYPE=$P(A,"\",5)
 .......S DISCSUM=$P(A,"\",1)
 .......S SDISC=SDISC+DISCSUM
 ;
 S %REPN="W4DMC"
 S %REPN("PRTN")=$$^%W1JB
 S %REPN("METRH")=MEDAT,%REPN("ADTRH")=ADDAT
 S %REPN("METRH","VIEW")=1
 S %REPN("ADTRH","VIEW")=1
 S %REPN("DAT","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 ;
 D PUT^%W1PRM("HRFREP","w4dmc.jsp?JB="_JB)
END Q
 ;
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
 ;
CLR S (ASM,DISCTYPE,DISCSUM,CARDTYPE,SUM)=""
 Q
 ;
SETST ;
 N A S A=$G(CLN)_"\"_$G(CLNAME)_"\"_$G(ASM)_"\"_$G(DISCTYPE)
 S A=A_"\"_$J($G(DISCSUM),2,2)_"\"_$G(CARDTYPE)_"\"_$G(CARDTYP1)_"\"_$J($G(SUM),2,2)_"\"_$J($G(TIP),2,2)
 S @VRM@(DT,HZ,N1)=A
 Q
 ;
ST ;
 S CLN=$P($G(@GLOB),"\",1) ; CUST CODE
 S CARDTYPE=$P($G(@GLOB),"\",6)
 S CARDTYP1=$P($G(@GLOB),"\",7)
 S x1=$P($G(@GLOB),"\",2) ; CUST NAME
 S x2=$P($G(@GLOB),"\",3) ; ASM
 S x3=$P($G(@GLOB),"\",4) ; DISC TYPE
 S x4=$P($G(@GLOB),"\",5) ; DISC SUM
 S x5=$P($G(@GLOB),"\",8) ; CA SUM
 S x6=$P($G(@GLOB),"\",9) ; CA TIP
 Q
