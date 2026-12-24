W4MNYALL ; [ 21.06.23 05:00 ] [ 19.07.22 11:14 ] [ 05.07.22 11:31 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(%ARG("SHOW"))=0 Q
 ;
 D ^%W1ARG
 ;
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<span style=""font-size:"_$$^W3FSZ(14)_""">"
    W $$^%W1DICT("MNYALLREP",MEDAT_"<>"_ADDAT)
  W "</span>",!
  W "<br><br>",! 
  ;
  W "<table width=""90%"" >",!
   W "<tr>",!
    I '$G(%ARG("SORT")) D
    .W "<th>"_$$^%W1DICT("DATE")_"</th>",!
    .W "<th>"_$$^%W1DICT("ESEK")_"</th>",!
    I $G(%ARG("SORT")) D
    .W "<th>"_$$^%W1DICT("ESEK")_"</th>",!
    .W "<th>"_$$^%W1DICT("DATE")_"</th>",!
    ;
    W "<th>"_$$^%W1DICT("MANYREPPD")_"</th>",!
    W "<th>"_$$^%W1DICT("ZREPPD")_"</th>",!
    W "<th>"_$$^%W1DICT("DIF")_"</th>",!
    W "<th>"_$$^%W1DICT("MANYREPCR")_"</th>",!
    W "<th>"_$$^%W1DICT("ZREPCR")_"</th>",!
    W "<th>"_$$^%W1DICT("DIF")_"</th>",!
    ;
    W "<th>"_$$^%W1DICT("NETSALES")_"</th>",!
    W "<th>"_$$^%W1DICT("DIF")_"</th>",!
    ;
    W "<th>"_$$^%W1DICT("CA")_"</th>",!
    W "<th>"_$$^%W1DICT("SENDED")_"</th>",!
    W "<th>"_$$^%W1DICT("CAJ")_"</th>",!
    W "<th>"_$$^%W1DICT("DIF")_"</th>",!
    ;
    I $G(%ARG("RSTG")) D
    .W "<th>"_$$^%W1DICT("RSTGPD")_"</th>",!
    .W "<th>"_$$^%W1DICT("DIF")_"</th>",!
    .W "<th>"_$$^%W1DICT("RSTGCR")_"</th>",!
    .W "<th>"_$$^%W1DICT("DIF")_"</th>",!
  ;
  W "</tr>",!
  ;
  S GL="^[$$^W3MAIN]W4MNYALL"
  ;
  S (SPD1,SCR1,SPD2,SCR2,SPD3,SCR3,SCR4,SCA,SCAS,SCAJ)=0
  S I=0
  ;
  S DTOLD=""
  I '$G(%ARG("SORT")) D
  .F DT=DT1:1:DT2 D
  ..S MSD="" F  S MSD=$O(@GL@(DT,MSD)) Q:MSD=""  D
  ...I $G(%ARG("MSD")),MSD'=%ARG("MSD") Q
  ...D REPMSD(DT,MSD)
  ;
  I $G(%ARG("SORT")) D
  .N VRM
  .D GL2VRM
  .S MSD="" F  S MSD=$O(@VRM@(MSD)) Q:MSD=""  D
  ..I $G(%ARG("MSD")),MSD'=%ARG("MSD") Q
  ..F DT=DT1:1:DT2 D REPMSD(DT,MSD)
  ;
  W "<tr style=""background-color:yellow;color:black;font-weight:bold"">",!
  D
  . W "<td>"
  .  W "&nbsp;"
  . W "</td>"
  . W "<td>"
  .  W "&nbsp;"
  . W "</td>"
  . W "<td>"
  .  W $J(SPD1,2,2)
  . W "</td>"
  . W "<td>"
  .  W $J(SPD2,2,2)
  . W "</td>"
  . W "<td>"
  .  W $$DIF(SPD2-SPD1)
  . W "</td>"
  . W "<td>"
  .  W $J(SCR1,2,2)
  . W "</td>"
  . W "<td>"
  .  W $J(SCR2,2,2)
  . W "</td>"
  . W "<td>"
  .  W $$DIF(SCR2-SCR1)
  . W "</td>"
  .
  . W "<td>"
  .  W $J(SCR4,2,2)
  . W "</td>"
  . W "<td>"
  .  W $$DIF(SCR4-SCR1)
  . W "</td>"
  .
  .W "<td>"
  . W $J(SCA,2,2)
  .W "</td>"
  .
  .W "<td>"
  . W $J(SCAS,2,2)
  .W "</td>"
  .
  .W "<td>"
  . W $J(SCAJ,2,2)
  .W "</td>"
  .
  .W "<td>"
  . W $$DIF(SCAS+SCAJ-SCA)
  .W "</td>"
  . 
  .I $G(%ARG("RSTG")) D
  .. W "<td>"
  ..  W $J(SPD3,2,2)
  .. W "</td>"
  .. W "<td>"
  ..  W $$DIF(SPD3-SPD1)
  .. W "</td>"
  ..;; W "<td>"
  ..;;  W $J(SCR3,2,2)
  ..;; W "</td>"
  ..;; W "<td>"
  ..;;  W $$DIF(SCR3-SCR1)
  ..;; W "</td>"
  ;
  W "</tr>'",!
  W "</table>",!
  W "</div>",! 
  Q
 ;
 ;
DIF(VL) ;
 N ST
 S ST="<span style=""color:"_$S(VL>0:"green",VL<0:"red",1:"grey")_""">"
  S ST=ST_$J(VL,1,1)
 S ST=ST_"</span>"
 Q ST
 ;
MEDAT(DT) ; 
 N DD S DD=+$ZD(DT,"DD") 
 N MM S MM=+$ZD(DT,"MM") 
 N YY S YY=$ZD(DT,"YY") 
 I DD=1 Q "01."_$S(MM=1:12,1:$$DOP^%L1FRM(MM-1))_"."_$S(MM=1:$$DOP^%L1FRM(YY-1),1:YY)
 Q "01."_$$DOP^%L1FRM(MM)_"."_YY
 ;
ADDAT(DT) ;
 Q $ZD(DT-1,"DD.MM.YY")
 ;
GAPNET(DT,MSD) ; 
 N MSDR,SUM S SUM=0
 S MSDR="" F  S MSDR=$O(^|$$^W3MAIN|W4GAPNET(MSDR)) Q:MSDR=""  D  Q:SUM
 .I $D(^(MSDR,DT,MSD)) D 
 ..S SUM=$P($G(^(MSD)),",",4)
 ;
 I 'SUM D
 .N OK S OK=0
 .S MSDR="" F  S MSDR=$O(^|$$^W3MAIN|W4GAPNET(MSDR)) Q:MSDR=""  D  Q:SUM
 ..I $G(DT1),$G(DT2) D
 ...N D F D=DT1:1:DT2 I $D(^|$$^W3MAIN|W4GAPNET(MSDR,D,MSD)) S OK=1 Q
 .I 'OK S SUM="?"
 Q SUM 
 ;
 ;
RZN(VL1,VL2) ; 
 I VL1-VL2>.4 Q 1
 I VL1-VL2<-.4 Q 1
 Q 0
 ;
MSDRREP(MSD) 
 N OK S OK=""
 N GL S GL="^|$$^W3MAIN|W3MSDR"
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D  Q:OK
 .I $D(@GL@(N,MSD)),$O(@GL@(N,MSD))'=""!($O(@GL@(N,MSD),-1)'="") S OK=N
 Q OK
 ;
 ;
REPMSD(DT,MSD) ;
 N MSDRREP,A
 S MSDRREP=$$MSDRREP(MSD) 
 I $G(%ARG("MSDR")),MSDRREP'=%ARG("MSDR") Q
 I $D(^[$$^W3MAIN]W4MNYNO(MSD)),$$^%L1DC($G(^[$$^W3MAIN]W4MNYNO(MSD)),3)<DT Q
 S A=$G(@GL@(DT,MSD))
 D PRS^%L1FRM(A,"PD1\CR1\PD2\CR2\PD3\CR3\CA\CAS\CAJ","\")
 S CR4=$$GAPNET(DT,MSD)
 N OK S OK=1
 D  Q:OK 
 .N DR S DR=1
 .I $$RZN(PD2,PD1) S OK=0 Q
 .I $$RZN(CR2,CR1) S OK=0 Q
 .I $G(%ARG("RSTG")),$$RZN(PD3,PD1) S OK=0 Q
 .I $G(%ARG("RSTG")),$$RZN(CR3,CR1) S OK=0 Q
 .I $G(%ARG("RSTG")),CR4'="?",$$RZN(PD1+CR1,CR4) S OK=0 Q
 .I $$RZN(CA,CAS+CAJ) S OK=0 Q
 ;
 S I=I+1
 W "<tr "
 I '(I#2) W "style=""background-color:eaeaea"" "
 W ">"
  I '$G(%ARG("SORT")) D TDDAT,TDMSD
  I $G(%ARG("SORT")) D TDMSD,TDDAT
  ;
  W "<td>"
   W $J(PD1,2,2) S SPD1=SPD1+PD1
  W "</td>"
  W "<td>"
   W $J(PD2,2,2) S SPD2=SPD2+PD2
  W "</td>"
  W "<td>"
   W $$DIF(PD2-PD1)
  W "</td>"
  W "<td>"
   W $J(CR1,2,2) S SCR1=SCR1+CR1
  W "</td>"
  W "<td>"
   W $J(CR2,2,2) S SCR2=SCR2+CR2
  W "</td>"
  W "<td>"
   W $$DIF(CR2-CR1)
  W "</td>"
 
  W "<td>"
   W $J(CR4,2,2) S SCR4=SCR4+CR4
  W "</td>"
  W "<td>"
   W $$DIF(CR4-PD1-CR1)
  W "</td>"
  
  ;;W "<td>"
  ;; W $J(CR3,2,2) S SCR3=SCR3+CR3
  ;;W "</td>"
  ;;W "<td>"
  ;; W $$DIF(CR3-CR1)
  ;;W "</td>"
 
 W "<td>"
  W $J(CA,2,2) S SCA=SCA+CA
 W "</td>"
 
 W "<td>"
  W $J(CAS,2,2) S SCAS=SCAS+CAS
 W "</td>"
 
 W "<td>"
  W $J(CAJ,2,2) S SCAJ=SCAJ+CAJ
 W "</td>"
 
 W "<td>"
  W $$DIF(CAS+CAJ-CA)
 W "</td>"
 Q
 ;
GL2VRM ; 
 S VRM=$$^W4MAIN("VRM")
 N GL S GL="^[$$^W3MAIN]W4MNYALL"
 N DT,MSD
 K @VRM
 F DT=DT1:1:DT2 Q:DT=""  D 
 .S MSD="" F  S MSD=$O(@GL@(DT,MSD)) Q:MSD=""  D 
 ..S @VRM@(MSD,DT)=""
 Q 
 ;
TDDAT ;
  W "<td align=""center"">"
   I '$G(%ARG("SORT")) D
   .I DT'=DTOLD W $ZD(DT,"DD.MM.YY") S DTOLD=DT
   .I DT=DTOLD W "&nbsp;"
   ;
   I $G(%ARG("SORT")) D
   .W $ZD(DT,"DD.MM.YY")
  W "</td>"
  Q
 ; 
 ;
TDMSD ;
  W "<td>"
   W MSD_" "_$$H2U^%L1FRM($$MSD^W3R(MSD))
  W "</td>"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
