W4RSTGNT ; [ 17.06.26 10:58 ] [ 06.04.26 11:50 ] [ 20.11.25 12:40 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(%ARG("SHOW"))=0 Q
 ;
 D ^%W1ARG
 ;
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 ;
 W "<style>tr {font-weight:bold}</style>",! 
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<table width=""90%"" >",!
   W "<tr>"
    W "<td width=""93%"" "
     W "style=""text-align:center;font-family:sans-serif;font-size:"_$$^W3FSZ(14)_""" "
    W ">"
     W $$^%W1DICT("RSTGNETREPORT",MEDAT_"<>"_ADDAT)
    W "</td>"
    ;
   W "</tr>",!
   W "<tr>"
    W "<td colspan=""2"" style=""text-align:center;font-weight:bold;color:red"" >"
     W $$^%W1DICT("NOTSUCCESSSENDSONLY")
    W "</td>"
   W "</tr>",!
  W "</table>",!
  W "<br>",! 
  W "<br>",! 
  N MSDR S MSDR=$G(%ARG("MSDR"))
  I 'MSDR W " MSDR parameter is not defined ! " Q
  ;
  W "<table width=""100%"" id=""TbSnd"" align=""center"" style=""display:none"">",! 
   W "<tr><td colspan=7>"
    W "<table>",!
    D
     .D MMRKZ^W4MRKG(MSDR)
     .N N,I,J,IMAX
     .S N="",I=0 F  S N=$O(MMRKZ(N)) Q:N=""  S I=I+1
     .S IMAX=I,I=0,J=0
     .N II S N="" 
     .F  Q:I>IMAX  D
     ..W "<tr>"
     ..F J=1:1:20 S N=$O(MMRKZ(N)) Q:N=""  S I=I+1 Q:I>IMAX  D
     ...W "<td width=""5%"" style=""font-size:"_$$^W3FSZ(10)_";font-weight:normal"">" 
     ... W N_" "_$$H2U^%L1FRM(MMRKZ(N))
     ... W " <input type=""checkbox"" name=""mrkz"" id=""mrkz"_N_""" >" 
     ...W "</td>",!
     ..W "</tr>",!
    W "</table>",! 
   W "</td></tr>",!
   ;
   W "<tr>"
    W "<td width=""10%"">&nbsp;</td>"
    W "<td width=""25%"">" D ^%W1DAT("MEDTSND",$H-1,$$^%W1DICT("FROMDATE")) W "</td>"
    W "<td width=""25%"">" D ^%W1DAT("ADDTSND",$H-1,$$^%W1DICT("UNTILDATE")) W "</td>"
    ;
    W "<td width=""25%"" align=""center"" >" 
     W $$^%W1DICT("SIGNALL")_" "
     W "<input type=""checkbox"" id=""signall"" onClick=""SignAll()"" >"
    W "</td>"  
    ; 
    W "<td width=""10%"" id=""datsnd""></td>"
    ;
    W "<td align=""center"">" 
     W "<button style=""font-family:sans-serif;font-size:"_$$^W3FSZ(12)_";color:green"" "
      W "onClick=""Send()"" "
     W ">"
      W $$^%W1DICT("SEND")
     W "</button>",!
    W "</td>"
    ;
    W "<td align=""center"">" 
     W "<button style=""font-family:sans-serif;font-size:"_$$^W3FSZ(12)_";color:red"" "
      W "onClick=""CancelSend()"" "
     W ">"
      W $$^%W1DICT("CANCEL")
     W "</button>",!
    W "</td>"
   W "</tr>",!
  W "</table>",!
  ;
  W "<table id=""TbProt"" width=""90%"" >",!
   W "<tr>",!
    W "<th>"_$$^%W1DICT("DATE")_"</th>",!
    W "<th>"_$$^%W1DICT("ESEK")_"</th>",!
    W "<th>"_$$^%W1DICT("DEPARTREPORT")_"</th>",!
    W "<th>"_$$^%W1DICT("ITEMSSALEREP")_"</th>",!
    W "<th>"_$$^%W1DICT("WORKERCLOCKREPORT")_"</th>",!
    W "<th>"_$$^%W1DICT("LASTSENDTIME")_"</th>",!
   W "</tr>",!
  ;
  D GL
  ;
  S DTOLD="",I=0
  F DT=DT1:1:DT2 D 
  .S OKTR=0
  .S MSD="" F  S MSD=$O(@GL@(DT,MSD)) Q:MSD=""  D
  ..I $G(%ARG("MSD")),MSD'=%ARG("MSD") Q
  ..D REPMSD(DT,MSD)
  .I OKTR W "<tr><td colspan=""5"">&nbsp;</td></tr>",!
  ;
  W "</table>",!
  W "</div>",!
  Q
 ;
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
 N MSDR S MSDR=$G(%ARG("MSDR"))
 I MSDR,MSDRREP'=MSDR Q
 ;
 I $$RES1(MSDR,DT,MSD,"DEP")="OK",$$RES1(MSDR,DT,MSD,"ITM")="OK",$$RES1(MSDR,DT,MSD,"WRK")="OK" Q
 ;
 S I=I+1
 W "<tr "
 I '(I#2) W "style=""background-color:eaeaea"" "
 W ">"
  D TDDAT,TDMSD
  ;
  W "<td "_$$STYLE_">"
   W $$RES(DT,MSD,"DEP")
  W "</td>"
  W "<td "_$$STYLE_">"
   W $$RES(DT,MSD,"ITM")
  W "</td>"
  W "<td "_$$STYLE_">"
   W $$RES(DT,MSD,"WRK")
  W "</td>"
  W "<td align=""center"">"
   D
   .N DTLAST S DTLAST=$G(@GL@(DT,MSD)) Q:'DTLAST
   .W $ZD(DTLAST,"DD.MM.YY 24:60")
  W "</td>"
 W "</tr>",!
 ;
 S OKTR=1
 Q
 ;
 ;
TDDAT ;
  W "<td align=""center"">"
   I DT'=DTOLD W $ZD(DT,"DD.MM.YY") S DTOLD=DT
   I DT=DTOLD W "&nbsp;"
  W "</td>"
  Q
 ; 
 ;
TDMSD ;
  W "<td style=""cursor:pointer"" onClick=""ShowSnifProt('"_MSD_"','"_(DT1_"^"_DT2)_"','"_DT_"')"">"
   W MSD_" "_$$H2U^%L1FRM($$MSD^W3R(MSD))
  W "</td>"
 Q
 ; 
RES(DT,MSD,SUG) ; 
 N RES S RES=$$RES1(MSDR,DT,MSD,SUG)
 I RES="OK" Q "<span style=""color:darkgreen"">"_RES_"</span>"
 Q "<span style=""color:red"">"_RES_"</span>"
 ;
RES1(MSDR,DT,MSD,SUG)
 N RES S RES=$G(^|$$^W3MAIN|W4RSTGNET(MSDR,DT,MSD,SUG))
 Q RES
 ;
STYLE() ;
 Q "style=""text-align:center;font-weight:bold"" " 
 ;
 ;
SEND(JB,PRM) ; 
 ;;S ^AA("W4RSTGNT-SEND","PRM")=$G(PRM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N MSDR,MEDAT,ADDAT,DT,MEDT,ADDT,MSNIF,N,I 
 ;
 S MSDR=$P(PRM,";",1) I 'MSDR Q "NOMSDR"
 S MEDAT=$P(PRM,";",2) I 'MEDAT Q "NODAT"
 S ADDAT=$P(PRM,";",3) I 'ADDAT Q "NODAT"
 N MEDT,ADDT
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 ;
 S MSNIF=$P(PRM,";",4)
 ;
 F I=1:1:$L(MSNIF,"~") D
 .S N=$P(MSNIF,"~",I) Q:'N
 .D SEND2SNIF(MSDR,N,MEDAT_"^"_ADDAT) 
 .H 15*(ADDT-MEDT+1)
 ;
SENDE D PUT^%W1PRM("RSTGRES","END") Q
 ;
 ;
SEND2SNIF(MSDR,MSD,DAT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N GL,FL D GL
 S FL="/tmp/w4rstgnt"_MSDR_"-"_MSD
 C FL:(DELETE)
 O FL:(WRITE:NEWVERSION) U FL
  W "<Date>"_DAT_"</Date>",!
 C FL
 ;;S ^AA("W4RSTGNT-SEND2SNIF",MSDR,MSD)=$H_"\"_DAT
 N D,DT1,DT2
 S DT1=$$^%L1DC($P(DAT,"^",1),3)
 S DT2=$$^%L1DC($P(DAT,"^",2),3)
 I DT2<DT1 S DT2=DT1
 ;
 F D=DT1:1:DT2 S @GL@(D,MSD)=$H
 Q
 ;
GL ; 
 S GL="^[$$^W3MAIN]W4RSTGNET(MSDR)"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
