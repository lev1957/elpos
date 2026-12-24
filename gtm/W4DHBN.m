W4DHBN ; DOCH HESBONIOT                           [ 19.03.25 07:30 ] [ 09.10.18 12:36 ] [ 03.12.15 12:27 ] 
VD ;
 I VDKL'="H",VDKL'="TZ" S OK=0 Q
 I MEVD=3,ADVD=3,VDKL="H" S OK=0 Q
 I VDKL="TZ",ADVD'=0,ADVD<3 S OK=0 Q
 Q
 ;
 ;
HB ;
 N LK0,LK
 S LK0=$G(@GLOB)
 I VDKL="H",MEVD=1,ADVD=1,$$ARM(LK0) S OK=0 Q
 I VDKL="H",MEVD=2,ADVD=2,'$$ARM(LK0) S OK=0 Q
 ;
 S LK=$$LK(LK0)
 I $TR(LK,"-","")<$TR(MELKH,"-","") S OK=0 Q
 I $TR(LK,"-","")>$TR(ADLKH,"-","") S OK=0 Q
 ;
 I $G(MEHB1),HB<MEHB1 S OK=0 Q
 I $G(ADHB1),HB>ADHB1 S OK=0 Q
 ;
 D ^W4HSBGET(HB,VDKL)
 I '$G(W4HSB("TODATE")) S OK=0 Q
 ;
 I $G(W4HSB("DT"))<METRH S OK=0 Q
 I $G(W4HSB("DT"))>ADTRH S OK=0 Q
 ;
 D
 .I VDKL="TZ" S VD=3 Q
 .I $$ARM(LK0) S VD=2 Q
 .I '$$ARM(LK0) S VD=1
 ;
 I VD<MEVD!(VD>ADVD) S OK=0 Q
 ;
 S VD1=$G(@$$^W4GL("W4VDHB")@(VD))
 ;
 S SUGL=$$SUGL^W4L(LK)
 I SUGL<$G(MESUGL) S OK=0 Q
 I $G(ADSUGL),SUGL>ADSUGL S OK=0 Q
 ;
 S SUGL1=""
 I SUGL S SUGL1=$G(@$$^W4GL("SUGL")@(SUGL))
 ;
 N GLHB S GLHB=$$^W4GL("P1LHB")
 S I=I+1
 ;
 S DOP=0,OUT=0
 I VDKL="H",$D(@GLHB@(LK,HB)) D
 .N J F J=2:1 Q:'$D(@GLHB@(LK,HB,"HB",J))  D
 ..S DOP=DOP+$P(^(J),"\",3)
 ;
 I VDKL="H",$D(@GLHB@(LK,HB)) D
 .N J F J=1:1 Q:'$D(@GLHB@(LK,HB,"HZ",J))  D
 ..N A S A=$G(^(J))
 ..N DAT,DT,SHAA,MM
 ..S DAT=$P(A,"\",4),SHAA=$P(A,"\",5)
 ..S DAT=$TR(DAT,"/",".")
 ..S DT=$$^%L1DC(DAT,3)
 ..I SHAA<$$SHAAZ^W4PRM S DT=DT-1 
 ..S MM=$ZD(DT,"MM")
 ..I +MM'=+$P(W4HSB("TODATE"),".",2) D
 ...S OUT=OUT+$P(A,"\",6)
 ;
 S HB1=HB_$S($$HBZ(VDKL):" [-]",1:"")
 S TRH=$G(W4HSB("TODATE"))
 S LKH=LK
 S LKH1=$$LKH^W4L(LKH)
 S TZ=$$TZ^W4L(LK)
 S x1=$G(W4HSB("LMAM"))
 S x2=($G(W4HSB("TOT"))-$G(W4HSB("LMAM")))
 S x3=$G(W4HSB("TOT"))
 S x4=DOP
 S x5=OUT
 ;
 Q
 ;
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
TR ;
 N A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N LK S LK=$$LKG(A)
 N HB S HB=$$HBG(A)
 N CODDOCG S CODDOCG=$$CODDOCG(HB)
 N LK0 S LK0=$$LK0(+HB,CODDOCG)
 W " style=""cursor:pointer;color:black" ;;;font-size:"_$$^W3FSZ(11)
 W """"
 I $$HBZG(HB),LK0'["+" D
 .W " onClick=""ShowArmInvoice('"_+HB_"','"_LK_"','ifr','"_$$HBZG(HB)_"')""" Q
 I $$HBZG(HB),LK0["+" D
 .W " onClick=""ShowInvoice('"_-HB_"','"_LK_"','ifr','"_$$HBZG(HB)_"')""" Q
 ;
 I LK0,'$$ARM(LK0) W " onClick=""ShowInvoice('"_HB_"','"_LK_"','ifr')"""
 ;
 I $$ARM(LK0) D
 .I $$ARM(LK0)=1 W " onClick=""ShowArmInvoice('"_HB_"','"_LK_"','ifr')""" Q
 .I $$ARM(LK0)=2 W " onClick=""ShowItemsInvoice('"_HB_"','"_LK_"','ifr')""" Q
 Q
 ;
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
 ;
LKG(A) ;
 Q $P(A,"*",3)
 ;
HBG(A) ;
 Q $P(A,"*")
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
VDZ(VD) ;
 I $G(VD)=3 Q 1
 Q 0
 
 
 
 
 
 
 
