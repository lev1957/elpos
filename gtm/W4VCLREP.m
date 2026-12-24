W4VCLREP ; [ 23.10.14 10:03 ] [ 12.09.13 07:14 ] [ 23.09.11 12:50 ]
 N (JB,%ARG,%REM)
 Q:$G(%ARG("SHOW"))=0
 D ^W4IN
 D ^%W1ARG
 S PRDAY=$G(%ARG("SIKD"))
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
 N DT1,DT2
 ;
 S DT1=$$^%L1DC(%ARG("DAT1"),3)
 S DT2=$$^%L1DC(%ARG("DAT2"),3)
 ;
 D FRM(DT1,DT2)
 Q
 ;
 ;
CHKPRM(STAM) ;
 D PUT^%W3DEB("W4VCLREP-CHKPRM","MESUM=MESUM & ADSUM=ADSUM & DAT1=DAT1 & DAT2=DAT2")
 I '$$DATVLD(DAT1) Q "0;DATENOTVALID;;DAT1ID"_$$DATVLD(DAT1)
 I '$$DATVLD(DAT2) Q "0;DATENOTVALID;;DAT2ID"_$$DATVLD(DAT2)
 I $$^%L1DC(DAT2,3)<$$^%L1DC(DAT1,3) Q "0;RANGENOTVALID;;DAT1IDdd"
 ;;I MESUM>ADSUM Q "0;RANGENOTVALID;;MESUM"
 Q 1
 ;
DATVLD(DAT) ;
 Q $$DATVLD^W4REPSCR(DAT)
 ;
SCRN(STAM) ;
 Q "W4VCLREP"
 ;
TR ;
 N A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N CB S CB=$P(A,"\",2)
 W " style=""cursor:pointer;color:black"
 I A["--\--" W ";font-weight:bold;font-size:"_$$^W3FSZ(11)
 I A'["--\--" W ";font-size:"_$$^W3FSZ(11)
 W """"
 Q:'CB
 N LKH S LKH=$$LK^W4STRING("CB",CB)
 W " onClick=""ShowReceipt('"_CB_"','"_LKH_"','ifr')"""
 Q
 ;
TD ;
 W " style=""text-align:center;cursor:pointer"""
 Q
 ;
 N IND,INDB,A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N CB S CB=$P(A,"\",2) Q:'CB
 S IND=$G(@$$^W4MAIN("TMPREP")@("G",BG,"NVC"))
 S INDB=$G(@$$^W4MAIN("TMPREP")@("G",BG,"NVCB"))
 I 'IND,'INDB Q
 I IND D  Q
 .W " onClick=""ShowValueMsg('"_CB_"','ifr')"""
 Q
 ;
GTRGTD(DOCH) ;
 I $D(@$$^W4MAIN("TMPREP")@("GTR"))#2 D
 .S @$$^W4MAIN("TMPREP")@("GTR")=$G(@$$^W4REPSCR@("W4VCLREP","GTR"))
 M @$$^W4MAIN("TMPREP")@("GTD")=@$$^W4REPSCR@("W4VCLREP","GTD")
 Q
 ;
 ;
FRM(DT1,DT2) ;
  N (JB,%ARG,%REM,DT1,DT2,SSUM,SUMD,SCB,SCBD,PRDAY)
  S STRING=$G(@$$^WVG@("LKH")) Q:STRING=""
  S GCB=$$^W4GL("KLF")_"("""_STRING_""",""CB"")"
  S (SSUM,SUMD,SCB,SCBD)=0
  S DT0="",I=0
  ;
  S CB="" F  S CB=$O(@GCB@(CB)) Q:CB=""  D
  .S STR=$G(^(CB,"VC")) ;
  .S CARD=+$G(@GCB@(CB,"VC","CARD"))
  .S ASM=$G(@GCB@(CB,"VC","ASM"))
  .S LKHNAME=$G(@GCB@(CB,"VC","NAME"))
  .S SUM=$$TOT^W4LCBCR(CB)
  .S DAT=$$DAT^W4LCBCR(CB)
  .S DATCB=$$^%L1DC(DAT,1)
  .S DT=$$^%L1DC(DATCB,3)
  .I DT<DT1!(DT>DT2) Q
  .I DT'=DT0 D:DT0&PRDAY SUMDAY(DT0) S DT0=DT
  .S ST=DATCB_"\"_CB_"\"_LKHNAME_"\"_CARD_"\"_ASM
  .S ST=ST_"\"_$J(SUM,2,2)
  .S I=I+1
  .S SCB=SCB+1,SCBD=SCBD+1,SSUM=SSUM+SUM,SUMD=SUMD+SUM
  .S @$$^W4MAIN("TMPREP")@("G",I)=ST
  ;
  Q
  ;
  ;
SUMDAY(DT) ;
 N ST
 S ST=$ZD(DT,"DD.MM.YY")_"\-------\------------\-------------\--------\"
 S ST=ST_$J(SUMD,2,2)
 S I=I+1
 S @$$^W4MAIN("TMPREP")@("G",I)=ST
 S I=I+1
 S @$$^W4MAIN("TMPREP")@("G",I)=""
 S (SUMD,SCBD)=0
 Q
 ;
