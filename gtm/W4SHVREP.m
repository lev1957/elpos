W4SHVREP(MEDAT,ADDAT) ; [ 20.12.26 10:14 ] [ 06.08.25 01:21 ] [ 13.05.25 14:35 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT)
 ;
 I $$EMV4^W4SNDEMV D
 .N MBC,PRM,ASM,FN
 .S PRM="GetBroadcastsSummaryByDate~"_MEDAT_"~"_ADDAT
 .D ^W4EMVREP(PRM)
 .;
 .I $D(MBC)>9 D
 ..S ASM="" F  S ASM=$O(MBC(ASM)) Q:ASM=""  D
 ...S FN=$G(MBC(ASM,"FN")) Q:'FN
 ...S PRM="GetTransDataByRicuzNo~"_FN_"~"_ASM
 ...D ^W4EMVREP(PRM)
 ;
 ;
 I $G(%ARG("DET")) D ^W4RKZSHD(MEDAT,ADDAT) Q
 ;
 S DUMP1=$$^W4GL("DUMP1")
 S DUMP=$$^W4GL("DUMP")
 ;
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 D PUT^%W3DEB("W4SHVREP","DT1=DT1 & DT2=DT2")
 ;
 D TMPREP^%W1FREP
 K @TMPREP
 K @$$^W4MAIN("TMPREPB")
 ;
TV S %SCRN="W4SHVREP"
 ;
 D PCPRM^W4DMANY(%SCRN)
 D GET(DT1,DT2)
 D DIVEXC^%W1PC1(%SCRN,"%W1FREPX",1)
 ;
 W "<div align=""center"">",!
 ;
 W "<span style=""font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_";color:brown"">"
  W $$^%W1DICT("MEDATE")_" &nbsp;<span style=""color:black"">"_MEDAT_"</span>"
  W "&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("ADDATE")_" &nbsp;"
  W "<span style=""color:black"">"_ADDAT_"</span>"
 W "</span>",!
 W "<br />"
  W "<span style=""font-size:"_$$^W3FSZ(12)_";"_$$FONTFM^W3CSS_";color:black"">"
   W $$^%W1DICT("SHVATERMINAL")_" "_$G(@$$^W4PRM@("ASH","MASOF"))
  W "</span>"
 W "<br /><br />",!
 ;
 W "<table id=""tbshd"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""5"" width=""70%"" >",!
 ;
 D KOT
 ;
 S (SHOV,SZHT)=0,SH=0
 ;
 F I=1:1 Q:'$D(@TMPREP@("G",I))  D
 .S ST=$G(^(I))
 .D PRS^%L1FRM(ST,"DAT\TIME\ASM\HOV\ZHT","\")
 .S SHOV=SHOV+HOV,SZHT=SZHT+ZHT
 .
 .W "<tr style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;cursor:pointer"" "
 . W " onClick=""ShowDetails(this,'"_ASM_"')"">",!
 .W " <td align=""center"">"_DAT_" "_$$H2U^%L1FRM($$^%L1DC(DAT,9))_"'</td>",!
 .W " <td align=""center"">"_TIME_"</td>",!
 .W " <td>"_ASM_"</td>",!
 .W " <td>"_$J(HOV,2,2)_"</td>",!
 .W " <td>"_$J(ZHT,2,2)_"</td>",!
 .W " <td dir=""LTR"" "_$$^%W1ALIGN_" >"_$J(HOV-ZHT,2,2)_"</td>",!
 .W "</tr>",!
 ;
 W "<tr style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;background-color:lightyellow;color:black"">",!
 W " <td align=""center"">"_$$^%W1DICT("TOTAL")_"</td>",!
 W " <td align=""center"">&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>"_$J(SHOV,2,2)_"</td>",!
 W " <td>"_$J(SZHT,2,2)_"</td>",!
 W " <td dir=""LTR"" "_$$^%W1ALIGN_" >"_$J(SHOV-SZHT,2,2)_"</td>",!
 W "</tr>",!
 ;
 W "</table>",!
 W "<br /><br >",!
 W " <div id=""divbut"" align=""center"">",!
 W "<table dir="""_$$^%W1DIR_""" "
 W " <tr>",!
 W "  <td>"
 D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,60")
 W "  </td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>"
 D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red",",,,60")
 W "  </td>",!
 W " </tr>",!
 W "</table>",!
 W " </div>",!
 ;
 K @$$^W4MAIN("TMPREP")
 K @$$^W4MAIN("TMPREPB")
 Q
 ;
 ;
KOT ;
 W "<tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white;font-size:"_$$^W3FSZ(12)_""">",!
 W " <th>"_$$^%W1DICT("DATE")_"</th>",!
 W " <th>"_$$^%W1DICT("TIME")_"</th>",!
 W " <th>"_$$^%W1DICT("AUTHNO")_"</th>",!
 W " <th>"_$$^%W1DICT("HOVA")_"</th>",!
 W " <th>"_$$^%W1DICT("ZHUT")_"</th>",!
 W " <th>"_$$^%W1DICT("NETO")_"</th>",!
 W "</tr>",!
 Q
 ;
GET(DT1,DT2) ;
 N IND,NOMSHD,ST,DAT,TIME,ASM,HOV,SH
 S SH=0
 D TMPREP^%W1FREP
 S IND=DT1_"000000"
 ;
 F  S IND=$O(@DUMP1@(IND)) Q:IND=""  D
 .S DT=$E(IND,1,5)
 .I DT<DT1!(DT>DT2) Q
 .S NOMSHD=$G(@DUMP1@(IND)) Q:'NOMSHD
 .S ST=$G(@DUMP@(NOMSHD)) Q:ST?.P
 .S DAT=$P(ST,"|",7)
 .I $L(DAT)=10 S DAT=$E(DAT,1,2)_"."_$E(DAT,4,5)_"."_$E(DAT,9,10)
 .S TIME=$P(ST,"|",6)
 .S ASM=$P(ST,"|",5)
 .S HOV=$P(ST,"|",3)
 .S ZHT=$P(ST,"|",2)
 .S STEX=DAT_"\"_TIME_"\"_ASM_"\"_$J(HOV,2,2)_"\"_$J(ZHT,2,2)_"\"_$J(HOV-ZHT,2,2)
 .S SH=SH+1,@TMPREP@("G",SH)=STEX
 Q
 
 
 
 
 
 
 
 
 
