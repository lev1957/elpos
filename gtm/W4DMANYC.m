W4DMANYC ; [ 22.11.26 14:02 ] [ 11.11.24 19:36 ] [ 01.08.21 14:20 ] 
 N (JB,%ARG,DISP,P1X)
 S P1TOT=$$GETP^%W1PRM("P1TOT")
 D KILL^%W1PRM("P1TOT")
 Q:P1TOT=""
 ;
BG ;
 S DAT1=$P(P1TOT,"-")
 S DAT2=$P(P1TOT,"-",2)
 Q:'DAT1  S:'DAT2 DAT2=DAT1
 S (DT,DT1)=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 D
 .N DAT S DAT=$$^%L1DC(DAT2,2)
 .S TIPPS=$$TIPPS^W4TOT("")
 ;
 ;;K @$$^W4MAIN("VRMSUM")
 D ^W4SUMZRO
 D 100^W4TOT
 ;
 F DATT=DT1:1:DT2 S DAT=$$^%L1DC(DATT,2) D
 .S GLBL=$$GLTOT^W4LKHSUM("",DAT) D 1011^W4TOT
 ;
 S CASHD=$$^W4SUMV(DT1,DT2)
 ;
 D G2V^W4SUMZRO
 ;
 K @$$^W4MAIN("VRMSUM")
 ;
 ;;S ^AA("SUMDLP")=$G(SUMDLP)
 ;
 D 102^W4TOT
 S PDN=$J(SHUM+HB-HBZ,2,2)
 S HMK=$$^W4QHMK(DT1,DT2)
 I '$D(DISP) S DISP=0
 ;
 I '$G(DISP) D HD^W4CB ; -- 11/11/24
 ;
 D ^W4PCPRM
 ;
 D ^W4PCTOT
 ;
 I $G(@$$^W4PRM@("DOCHL")) D
 .D ^W4IN,^W4MDPPC,^%L1TS
 .I '$G(DISP) D ^W4MDPPC Q:'PRINT
 .K @$$^W4MAIN("TEMP")@("L")
 .;;S ^AA("W4DMANYC","DOCHL","DISP")=$G(DISP)
 .S SM=1
 .S TXT="" D S1 S TXT="" D S1
 .S TXT=$J(P1TOT_" - l zegewl g""ec",32)
 .S TXTL=$L(TXT)
 .S TXT=$J("",3)_TXT D S1
 .S TXT=$J("",3)_$TR($J("",TXTL)," ","-") D S1
 .D ASR^W4LKHZ
 .I '$G(DISP) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
 ;
TV(P1TOT,DISP) ;
 N (JB,%ARG,%REM,P1TOT,DISP)
 G BG
 ;
S1 ; 
 D ^W4PCST(TXT,$G(DISP,1))
 Q
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


