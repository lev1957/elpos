W4VCREP ; [ 12.06.15 19:27 ] [ 23.10.14 10:03 ] [ 12.09.13 07:10 ]
 N (JB,%ARG,%REM)
 Q:$G(%ARG("SHOW"))=0
 D ^W4IN
 D ^%W1ARG
 ;
 D GET
 ;
 S %SCRN=$$SCRN
 S SUGM1=""
 D PCPRM^W4DMANY(%SCRN)
 Q
 ;
 ;
GET ;
 N TMPREP S TMPREP=$$^W4MAIN("TMPREP")
 K @TMPREP
 K @$$^W4MAIN("TMPREPB")
 N DT,DT1,DT2,I,HBC,HZ,I
 S I=0
 S DT1=$$^%L1DC(%ARG("DAT1"),3)
 S DT2=$$^%L1DC(%ARG("DAT2"),3)
 S I=0
 S (SSUM,SHNH,SBON,SHZ,SUMD,HNHD,BOND,SHZD)=0
 ;
 F DT=DT1:1:DT2 D  I PRDAY,$G(%ARG("SIKD")) D SUMDAY(DT)
 .S PRDAY=0
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  D
 ..I '$D(@$$^W4ORD@(HZ,"VC")),'$D(@$$^W4ORD@(HZ,"CB","VC")) Q
 ..D FRM(HZ,DT)
 Q
 ;
 ;
CHKPRM(STAM) ;
 Q $$DATRNG^W4REPSCR(DAT1,DAT2)
 ;
SCRN(STAM) ;
 Q "W4VCREP"
 ;
TR ;
 N A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N HZ S HZ=$P(A,"\",2)
 W " style=""cursor:pointer;color:black"
 I A["--\--" W ";font-weight:bold;font-size:"_$$^W3FSZ(11)
 I A'["--\--" W ";font-size:"_$$^W3FSZ(11)
 W """"
 Q:'HZ
 W " onClick=""ShowOrder('"_HZ_"','ifr')"""
 Q
 ;
TD ;
 W " style=""text-align:center;cursor:pointer"""
 Q
 ;
 N IND,INDB,A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N HZ S HZ=$P(A,"\",2) Q:'HZ
 S IND=$G(@$$^W4MAIN("TMPREP")@("G",BG,"NVC"))
 S INDB=$G(@$$^W4MAIN("TMPREP")@("G",BG,"NVCB"))
 I 'IND,'INDB Q
 I IND D  Q
 .W " onClick=""ShowValueMsg('"_HZ_"','ifr')"""
 Q
 ;
GTRGTD(DOCH) ;
 I $D(@$$^W4MAIN("TMPREP")@("GTR"))#2 D
 .S @$$^W4MAIN("TMPREP")@("GTR")=$G(@$$^W4REPSCR@("W4VCREP","GTR"))
 M @$$^W4MAIN("TMPREP")@("GTD")=@$$^W4REPSCR@("W4VCREP","GTD")
 Q
 ;
 ;
FRM(HZ,DT) ;
  N (JB,%ARG,%REM,HZ,DT,I,SSUM,SHNH,SBON,SUMD,HNHD,BOND,SHZ,PRDAY)
  S DAT=$$^%L1DC(DT,1)
  ;
  S NVC="" F  S NVC=$O(@$$^W4ORD@(HZ,"CB","VC",NVC)) Q:NVC=""  D
  .S HNH=0
  .S STR=$G(^(NVC)) ;
  .S CARD=$G(^(NVC,"CARD"))
  .I CARD="" S CARD=$G(@$$^W4ORD@(HZ,"CB","VC",NVC,"IN","CARD"))
  .Q:CARD=""
  .S CARD=+CARD
  .S ASM=$$GET^W4GTVCH(HZ,NVC,"ASR","HZMLK")
  .I ASM S MASM(ASM)=""
  .S NAME=$$INVH^%L1FRM($$^WVPRS(STR,"ClientName"))
  .S SUM=$$GET^W4GTVCH(HZ,NVC,"ASR","ASR")
  .S HNH=$$GET^W4GTVCH(HZ,NVC,"ASR","LKHNH")
  .I 'SUM,'HNH Q
  .S PRDAY=1
  .S DAT=$ZD(DT,"DD.MM.YY")
  .S ST=DAT_"\"_HZ_"\"_NAME_"\"_CARD_"\"_ASM
  .S ST=ST_"\"_$J(SUM,2,2)_"\"_$J($G(HNH),2,2)_"\\"
  .S I=I+1
  .S SHZ=SHZ+1,SSUM=SSUM+SUM,SHNH=SHNH+HNH,SUMD=SUMD+SUM,HNHD=HNHD+HNH
  .S @$$^W4MAIN("TMPREP")@("G",I)=ST
  .S @$$^W4MAIN("TMPREP")@("G",I,"NVC")=NVC
  ;
  S NVCB="" F  S NVCB=$O(@$$^W4ORD@(HZ,"VC",NVCB)) Q:NVCB=""  D
  .S STR=$G(^(NVCB)) ;
  .I '$G(@$$^W4ORD@(HZ,"VC",NVCB,"DISC")) Q
  .I $D(@$$^W4ORD@(HZ,"VC",NVCB,"PRPAY")) Q
  .S CARD=$G(@$$^W4ORD@(HZ,"VC",NVCB,"CARD"))
  .I CARD="" S CARD=$G(@$$^W4ORD@(HZ,"VC",NVCB,"IN","CARD"))
  .Q:CARD=""
  .S CARD=+CARD
  .S ASM=$$^WVPRS(STR,"TransId")
  .I $D(MASM(ASM)) Q
  .S NAME=$$INVH^%L1FRM($$^WVPRS(STR,"ClientName"))
  .S SUM=0,HNH=0
  .S BON=$G(@$$^W4ORD@(HZ,"VC",NVCB,"DISC"))
  .I 'BON Q
  .S PRDAY=1
  .S ST=DAT_"\"_HZ_"\"_NAME_"\"_CARD_"\"_ASM
  .S ST=ST_"\\\"_$J(BON,2,2)
  .S I=I+1
  .S SHZ=SHZ+1,SBON=SBON+BON,BOND=BOND+BON
  .S @$$^W4MAIN("TMPREP")@("G",I)=ST
  .S @$$^W4MAIN("TMPREP")@("G",I,"NVCB")=NVCB
  Q
  ;
SUMDAY(DT) ;
 N ST
 S ST=$ZD(DT,"DD.MM.YY")_"\-------\------------\-------------\--------\"
 S ST=ST_$J(SUMD,2,2)_"\"_$J($G(HNHD),2,2)_"\"_$J($G(BOND),2,2)
 S I=I+1
 S @$$^W4MAIN("TMPREP")@("G",I)=ST
 S I=I+1
 S @$$^W4MAIN("TMPREP")@("G",I)=""
 S (SUMD,HNHD,BOND,SHZD)=0
 Q
