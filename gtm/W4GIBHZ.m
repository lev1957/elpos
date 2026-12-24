W4GIBHZ(HZM) ; [ 31.01.19 09:48 ] [ 07.11.16 18:50 ] [ 02.07.16 15:30 ] 
 J JGIB(JB,HZM)
 Q
 ;
JGIB(JB,HZM) ;
 N (JB,%ARG,HZM)
 Q:$G(HZM)<1
 N GLORD D GLORD^W4HZMST
 Q:$D(@GLORD)'=11
 ;
 L +^TMPJGIB(JB):3
 ;
 I '$D(P1DZ) D ^W4IN
 N FJ S FJ=$$^W4FGIB
 D ^%S2GLSV($$^W4GL("P1HZ")_"("_HZM_")",$$^W4FGIB)
 D ^%S2GLSV($$^W4GL("P1MLZ")_"("_HZM_")",$$^W4FGIB)
 ;
 D ^%S2GLSV($$^W4GL("P1H")_"("_P1DZ_","_HZM_")",$$^W4FGIB)
 D ^%S2GLSV($$^W4GL("P1HI")_"("_HZM_","_P1DZ_")",$$^W4FGIB)
 D ^%S2GLSV($$^W4GL("P1MOVE")_"("_P1DZ_","_HZM_")",$$^W4FGIB)
 ;
 N NMB S NMB=$$NMB^W4HZMST(HZM)
 I $G(NMB) D ^%S2GLSV($$^W4GL("P1HL")_"("""_NMB_""","""_HZM_""")",$$^W4FGIB)
 ;
 N HB S HB=$G(@$$^W4GL("P1HZ")@(HZM,"ETHB"))
 I HB D
 .D ^%S2GLSV($$^W4GL("P1HB")_"("_HB_")",FJ)
 .D ^%S2GLSV($$^W4GL("P1HBI")_"("_P1DZ_","_HB_")",FJ)
 ;
 N HB2A S HB2A=$G(@$$^W4GL("P1HZ")@(HZM,"ETHB2"))
 I HB2A D
 .N HB2 F II=1:1:$L(HB2A,",") D
 ..S HB2=$P(HB2A,",",II) Q:'HB2
 ..D ^%S2GLSV($$^W4GL("P1HB2")_"("_HB2_")",FJ)
 ..D ^%S2GLSV($$^W4GL("P1HB2I")_"("_P1DZ_","_HB2_")",FJ)
 ;
 S HB5=+$G(@$$^W4GL("P1HZ")@(HZM,"ETHB5"))
 I HB5 D
 .D ^%S2GLSV($$^W4GL("P1HB5")_"("_HB5_")",FJ)
 .D ^%S2GLSV($$^W4GL("P1HB5I")_"("_P1DZ_","_HB5_")",FJ)
 ;
 S TM=$G(@$$^W4GL("P1HZ")@(HZM,"ETTM"))
 I TM D
 .D ^%S2GLSV($$^W4GL("P1MSH")_"("_HZM_")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1TM")_"("_TM_")",FJ)
 .D ^%S2GLSV($$^W4GL("P1TMI")_"("_P1DZ_","_TM_")",FJ)
 .S PSL=+$P($G(@$$^W4GL("P1HZ")@(HZM,"TM")),"\") Q:'PSL
 .D ^%S2GLSV($$^W4GL("P1MSL")_"("_P1DZ_","_PSL_","_HZM_")",FJ)
 ;
 N LKHN S LKHN="" F  S LKHN=$O(@$$^W4GL("P1HL1I")@(HZM,LKHN)) Q:LKHN=""  D
 .D ^%S2GLSV($$^W4GL("P1HL2I")_"("""_HZM_""","""_LKHN_""")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL1")_"("""_LKHN_""","""_HZM_""")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL2")_"("""_LKHN_""","""_HZM_""")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL3")_"("""_LKHN_""","""_HZM_""")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL4")_"("""_LKHN_""","""_HZM_""")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL30")_"("""_LKHN_""","""_HZM_""")",$$^W4FGIB)
 ;
 S LKHN="" F  S LKHN=$O(@$$^W4GL("P1LIMI")@(HZM,LKHN)) Q:LKHN=""  D
 .N YYMM S YYMM="" F  S YYMM=$O(@$$^W4GL("P1LIMI")@(HZM,LKH,YYMM)) Q:YYMM=""  D
 ..D ^%S2GLSV($$^W4GL("P1LIM")_"("""_LKHN_""","""_YYMM_""","""_HZM_""")",$$^W4FGIB)
 ;
 I $G(@$$^W4GL("P1HHI")@(HZM)) D
 .N A S A=$G(^(HZM)) Q:A=""
 .D ^%S2GLSV($$^W4GL("P1HH")_"("""_A_""","_HZM_")",$$^W4FGIB)
 ;
 I $G(@$$^W4GL("P1HTI")@(HZM)) D
 .N A S A=$G(^(HZM)) Q:A=""
 .D ^%S2GLSV($$^W4GL("P1HT")_"("""_A_""","_HZM_")",$$^W4FGIB)
 ;
 I $G(@$$^W4GL("M1HLI")@(HZM)) D
 .N LK S LK=$G(^(HZM)) Q:LK=""
 .D ^%S2GLSV($$^W4GL("M1HL")_"("""_LK_""","_HZM_")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("M1HLI")_"("_HZM_")",$$^W4FGIB)
 ;
 M @$$^W4GL("P1HZ0")@(HZM)=@$$^W4GL("P1HZ")@(HZM)
 S @$$^W4GL("P1HZ0")=$G(@$$^W4GL("P1HZ"))
 L -^TMPJGIB(JB)
 Q
 
 
 
 
 
 
 
 
