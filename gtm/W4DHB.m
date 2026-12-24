W4DHB ; DOCH HESBONIOT                           [ 01.07.25 13:53 ] [ 16.12.18 19:48 ] [ 09.10.18 12:19 ] 
 N (JB,%ARG,%REM)
 ; ------------------- %REPN = DHBN !!!!!!!!!!!!!!!!
 Q:$G(%ARG("SHOW"))=0
 D ^W4IN
 D ^%W1ARG
 ;
 D GET
 ;
 S %SCRN=$$SCRN
 S VD1=""
 I VD=1 S VD1=$$TV^%W1DICT($$^%W1LNG,"AUTOINVOICES")
 I VD=2 S VD1=$$TV^%W1DICT($$^%W1LNG,"ARMINVOICES")
 I $$VDZ(VD) S VD1=$$TV^%W1DICT($$^%W1LNG,"DEBETINVOICES")
 I VD=0 S VD1=$$TV^%W1DICT($$^%W1LNG,"ALLINVOICES")
 S HEARA=""
 I $$VDZ(VD)!(VD=0) S HEARA=$$TV^%W1DICT($$^%W1LNG,"DEBETINVOICESTHISREPORTSHOWEDASNEGATIV")
 ;
 D SORT
 ;
 D PCPRM^W4DMANY(%SCRN)
 Q
 ;
GET ;
 I '$G(VD) S VD=0
 I '$G(MESUGL) S MESUGL=""
 I '$G(ADSUGL) S ADSUGL=99999999999
 S MESUGL1="" I MESUGL S MESUGL1=$G(@$$^W4GL("SUGL")@(MESUGL))
 S ADSUGL1="" I ADSUGL S ADSUGL1=$G(@$$^W4GL("SUGL")@(ADSUGL))
 I '$G(MELKH) S MELKH=""
 I '$G(ADLKH) S ADLKH=99999999999999
 ;
 N KLIN S KLIN=$$^W4GL("KLIN")
 N GLHB S GLHB=$$^W4GL("P1LHB")
 N TMPREP D TMPREP
 K @TMPREP
 K @$$^W4MAIN("TMPREPB")
 ;
 N I,N S DT1=$$^%L1DC(DAT1,3),DT2=$$^%L1DC(DAT2,3)
 S I=0
 S (SUMH,SLMAM,MAM,SAH,SDOP)=0
 I '$$VDZ(VD) D
 .S N="" F  S N=$O(@KLIN@("H",N)) Q:N=""  D VIBHB("H")
 I $G(VD)=0!$$VDZ(VD) D
 .S N="" F  S N=$O(@KLIN@("TZ",N)) Q:N=""  D VIBHB("TZ")
 Q
 ;
VIBHB(CODDOC) ;
 N LK,LK0
 S LK0=$G(^(N))
 I CODDOC="H",VD=1,$$ARM(LK0) Q
 I CODDOC="H",VD=2,'$$ARM(LK0) Q
 S LK=$$LK(LK0)
 N SUGL S SUGL=$$SUGL^W4L(LK)
 I SUGL<$G(MESUGL) Q
 I $G(ADSUGL),SUGL>ADSUGL Q
 I $TR(LK,"-","")<$TR(MELKH,"-","") Q
 I $TR(LK,"-","")>$TR(ADLKH,"-","") Q
 D LINEINVC(N,LK,LK0,CODDOC)
 Q
 ;
LINEINVC(N,LK,LK0,CODDOC) ;
 D ^W4HSBGET(N,CODDOC) Q:$D(W4HSB)<10
 ;
 Q:'$G(W4HSB("TODATE"))
 ;
 I W4HSB("DT")<DT1 Q
 I W4HSB("DT")>DT2 Q
 ;
 I $G(%ARG("MESUM")),W4HSB("TOT")<%ARG("MESUM") Q
 I $G(%ARG("ADSUM")),W4HSB("TOT")>%ARG("ADSUM") Q
 ;
 I $G(%ARG("MENOM")),N<%ARG("MENOM") Q
 I $G(%ARG("ADNOM")),N>%ARG("ADNOM") Q
 ;
 S I=I+1
 ;
 ;;I $$HBZ(CODDOC),'$D(W4HIPUS) D
 .S W4HSB("LMAM")=$G(W4HSB("LMAM"))*-1
 .S W4HSB("TOT")=$G(W4HSB("TOT"))*-1
 ;
 S DOP=0
 I CODDOC="H",$D(@GLHB@(LK,N)) D
 .N J F J=2:1 Q:'$D(@GLHB@(LK,N,"HB",J))  D
 ..S DOP=DOP+$P(^(J),"\",3)
 S @TMPREP@("G",I)=N_$S($$HBZ(CODDOC):" [-]",1:"")_"\"_W4HSB("TODATE")
 S @TMPREP@("G",I)=@TMPREP@("G",I)_"\"_LK
 S @TMPREP@("G",I)=@TMPREP@("G",I)_"\"_$$LKH^W4L(LK)
 S @TMPREP@("G",I)=@TMPREP@("G",I)_"\"_W4HSB("LMAM")
 S @TMPREP@("G",I)=@TMPREP@("G",I)_"\"_(W4HSB("TOT")-W4HSB("LMAM"))
 S @TMPREP@("G",I)=@TMPREP@("G",I)_"\"_W4HSB("TOT")
 S @TMPREP@("G",I)=@TMPREP@("G",I)_"\"_DOP
 ;
 S SUMH=SUMH+1
 S SLMAM=SLMAM+W4HSB("LMAM")
 S MAM=MAM+(W4HSB("TOT")-W4HSB("LMAM"))
 S SAH=SAH+W4HSB("TOT")
 S SDOP=SDOP+DOP
 S @TMPREP@("TOT")=$J(SUMH,1,1)_"\"_$J(SLMAM,1,1)_"\"_$J(MAM,1,1)_"\"_$J(SAH,1,1)_"\"_$J(SDOP,1,1)
 Q
 ;
LK(LK0)
 N LK
 S LK=LK0
 I LK0["+" S LK=$P(LK0,"+")
 I LK0["^" S LK=$P(LK0,"^")
 I LK0["W" S LK=$P(LK0,"W")
 Q LK
 ;
ARM(LK0) ;
 I LK0'["+",LK0'["^",LK0'["W" Q 1
 I LK0["W" Q 2
 Q 0
 ;
CHKPRM(STAM) ;
 D PUT^%W3DEB("W4DHB-CHKPRM","MESUGL=MESUGL&ADSUGL=ADSUGL&MELKH=MELKH &ADLKH=ADLKH & DAT1=DAT1 & DAT2=DAT2")
 I '$$DATVLD(DAT1) Q "0;DATENOTVALID;;DAT1ID"_$$DATVLD(DAT1)
 I '$$DATVLD(DAT2) Q "0;DATENOTVALID;;DAT2ID"_$$DATVLD(DAT2)
 I $$^%L1DC(DAT2,3)<$$^%L1DC(DAT1,3) Q "0;RANGENOTVALID;;DAT1IDdd"
 I MELKH>ADLKH Q "0;RANGENOTVALID;;MELKH"
 I MESUGL>ADSUGL Q "0;RANGENOTVALID;;MESUGL"
 Q 1
 ;
DATVLD(DAT) ;
 Q $$DATVLD^W4REPSCR(DAT)
 ;
SCRN(STAM) Q "W4DHB"
 ;
TR ;
 N A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N HB S HB=$$HBG(A)
 D TRG(HB)
 Q
 ;
TRG(HB) ;
 N CODDOCG S CODDOCG=$$CODDOCG(HB)
 N LK0 S LK0=$$LK0(+HB,CODDOCG)
 N LK S LK=$$LK(LK0)
 W " style=""cursor:pointer;color:black" ;;;font-size:"_$$^W3FSZ(11)
 W """"
 I $$HBZG(HB),LK0'["+" D
 .W " onClick=""ShowArmInvoice('"_+HB_"','"_LK_"','ifr','"_$$HBZG(HB)_"')""" Q
 I $$HBZG(HB),LK0["+" D
 .W " onClick=""ShowInvoice('"_-HB_"','"_LK_"','ifr','"_$$HBZG(HB)_"')""" Q
 ;
 I $L(LK0),'$$ARM(LK0) W " onClick=""ShowInvoice('"_HB_"','"_LK_"','ifr')"""
 ;
 I $$ARM(LK0) D
 .I $$ARM(LK0)=1 W " onClick=""ShowArmInvoice('"_HB_"','"_LK_"','ifr')""" Q
 .I $$ARM(LK0)=2 W " onClick=""ShowItemsInvoice('"_HB_"','"_LK_"','ifr')""" Q
 Q
 ;
TD ;
 N A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N LK S LK=$$LKG(A) Q:LK=""
 N HB S HB=$$HBG(A)
 N CODDOCG S CODDOCG=$$CODDOCG(HB)
 N LK0 S LK0=$$LK0(HB,CODDOCG)
 W " style="""
 ;;I (HB_";"_LK)=$$GET^%W1PRM("LHBCUR") W "border:solid 2px brown;"
 D
 .I $$HBZG(HB)=1 W "background-color:pink" Q
 .I $$HBZG(HB)=2 W "background-color:pink" Q
 .I $$ARM(LK0)=1 W "background-color:lightblue" Q
 .I $$ARM(LK0)=2 W "background-color:lightyellow" Q
 W """"
 Q
 ;
LKG(A) ;
 Q $P(A,"\",3)
 ;
HBG(A) ;
 Q $P(A,"\")
 ;
LK0(HB,CODDOC) ;
 Q $G(@$$^W4GL("KLIN")@(CODDOC,HB))
 ;
CODDOC(STAM) ;
 I $$HBZ Q "TZ"
 Q "H"
 ;
CODDOCG(HB) ;
 I $$HBZG(HB) Q "TZ"
 Q "H"
 ;
HBZ(CODDOC) ;
 I CODDOC="TZ" Q 1
 Q 0
 ;
HBZG(HB) ;
 I $G(HB)["[-]" Q $S($G(@$$^W4KLIN@("TZ",+HB))["W":2,1:1)
 Q 0
 ;
TMPREP
 S TMPREP=$$^W4MAIN("TMPREP")
 Q
 ;
SORT ;
 D TMPREP
 N VRM S VRM=$$^W4MAIN("VRM") K @VRM
 N A,I,DT,HB
 F I=1:1 Q:'$D(@TMPREP@("G",I))  D
 .S A=$G(^(I))
 .S DT=$$^%L1DC($P(A,"\",2),3)
 .S HB=$P(A,"\")
 .S @VRM@(DT,HB)=A
 ;
 K @TMPREP@("G")
 ;
 S I=0
 S DT="" F  S DT=$O(@VRM@(DT)) Q:DT=""  D
 .S HB="" F  S HB=$O(@VRM@(DT,HB)) Q:HB=""  D
 ..S I=I+1,@TMPREP@("G",I)=$G(@VRM@(DT,HB))
 ;
 K @VRM
 Q
 ;
VDZ(VD) ;
 I $G(VD)=3 Q 1
 Q 0
 
 
 
 
 
