W3COUP ; [ 25.02.12 15:07 ] [ 30.10.10 15:00 ] [ 29.10.10 21:56 ]
 N (JB,%ARG,%REM,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 W "<div align=""center"" >",!
 W "<table id=""TblMvc"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""99%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
  W "<th width=""3%"">&nbsp;</th>"
  W "<th width=""10%"">"_$$^%W1DICT("SALECODE")_"</th>"
  W "<th width=""10%"">"_$$^%W1DICT("MEDATE")_"</th>"
  W "<th width=""10%"">"_$$^%W1DICT("ADDATE")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("DISCITEMCODE")_"</th>"
  W "<th width=""20%"">"_$$^%W1DICT("SALEASK")_"</th>"
  W "<th width=""10%"">"_$$^%W1DICT("DISCPERCENT")_"</th>"
  W "<th width=""10%"">"_$$^%W1DICT("DISCMAX")_"</th>"
  W "<th width=""10%"">"_$$^%W1DICT("MHMIN")_"</th>"
 W "</tr>",!
 N N,I D TMPCOUP
 K @TMPCOUP
 S N="",I=0 F  S N=$O(@$$GLCOUP@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .S I=I+1,@TMPCOUP@(I)=N_"\"_A
 ;
 F I=1:1 Q:'$D(@TMPCOUP@(I))  D
 .W "<tr id=""tr"_I_""">"
 .W " <td align=""center"">"
 . W $$OPER(I)
 .W " </td>",!
 .
 .W " <td align=""center"" dir=""LTR"">" W $$TDSALE(I) W " </td>",!
 .
 .W " <td align=""center"" dir=""LTR"">" W $$TDMEDAT(I) W " </td>",!
 .
 .W "<td align=""center"" dir=""LTR"">" W $$TDADDAT(I) W "</td>",!
 .
 .W "<td align=""center"" width=""15%"">" W $$TDCD(I) W "</td>",!
 .
 .W "<td id=""ask"_N_""" align=""center"">"_$$TDASK(I)_"&nbsp;</td>",!
 .
 .W "<td align=""center"">"_$$TDAHHNH(I)_"&nbsp;</td>",!
 .
 .W "<td align=""center"">"_$$TDMAX(I)_"&nbsp;</td>",!
 .
 .W "<td align=""center"">" W $$TDMHMIN(I) W "</td>",!
 .
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVE(PRM) ;
 N TMPCOUP
 D TMPCOUP
 N NOMST,SALECODE,MEDAT,ADDAT,CD,ASK,AHHNH,MAX,MIN
 S NOMST=$P(PRM,";")
 ;
 I $D(^[$$^W3MAIN]TMPDEL(JB,NOMST)) D  Q 1
 .K ^[$$^W3MAIN]TMPDEL(JB,NOMST)
 .K @TMPCOUP@(NOMST)
 ;
 S SALECODE=$P(PRM,";",2)
 S MEDAT=$P(PRM,";",3)
 S ADDAT=$P(PRM,";",4)
 S CD=$P(PRM,";",5)
 S ASK=$P(PRM,";",6)
 S ASK=$$CNWEB^%L1FRM(ASK)
 S ASK=$$INVH^%L1FRM(ASK)
 S AHHNH=$J($P(PRM,";",7),2,2)
 S MAX=$J($P(PRM,";",8),2,2)
 S MIN=$J($P(PRM,";",9),2,2)
 ;
 I SALECODE="" Q 0
 ;
 S @$$GLCOUP@(SALECODE)=MEDAT_"\"_ADDAT_"\"_CD_"\"_ASK_"\"_AHHNH_"\"_MAX_"\"_MIN
 Q 1
 ;
SAVEND K ^[$$^W3MAIN]TMPLAST(JB)
 K ^[$$^W3MAIN]TMPDEL(JB)
 D TMPCOUP K @TMPCOUP
 Q
 ;
 ;
OPER(N) ;
 Q "<span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" onClick=""InsertRow('"_N_"')""> + </span><br /><span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" onClick=""DelRow('"_N_"')"" > - </span>"
 ;
TDSALE(N) ;
 N TDSALE
 S TDSALE="&nbsp;<input id=""sale"_N_""" type=""text"" size=""5"" maxlength=""6"""
 S TDSALE=TDSALE_" value="""_$$SALE(N)_""" />&nbsp;"
 Q TDSALE
 ;
TDMEDAT(N)
 N DD,MM,YY
 N MEDAT S MEDAT=$$MEDAT(N)
 S DD=$E(MEDAT,1,2)
 S MM=$E(MEDAT,4,5)
 S YY=$E(MEDAT,7,8)
 Q $$STDT^%W1DAT("MEDAT"_N,"",DD,MM,YY)
 ;
TDADDAT(N)
 N DD,MM,YY
 N ADDAT S ADDAT=$$ADDAT(N)
 S DD=$E(ADDAT,1,2)
 S MM=$E(ADDAT,4,5)
 S YY=$E(ADDAT,7,8)
 Q $$STDT^%W1DAT("ADDAT"_N,"",DD,MM,YY)
 ;
TDCD(N) ;
 N TDCD
 S TDCD="&nbsp;<input id=""cd"_N_""" type=""text"" size=""5"" maxlength=""6"""
 S TDCD=TDCD_" onChange=""ChangeCd('"_N_"',this.value)"" "
 S TDCD=TDCD_" value="""_$$CD(N)_""" />&nbsp;"
 S TDCD=TDCD_"<img src=""w3filter.jpg"" onClick=""Find('cd"_N_"')"" />"
 S TDCD=TDCD_"<br><span id=""name"_N_""" style=""font-size:"_$$^W3FSZ(9)_";color:green"">"_$$NAME(N)_"</span>"
 Q TDCD
 ;
NAME(N) ;
 N NM S NM=$$SHEM^W3P($$CD(N))
 I $TR(NM," ","")="" Q "&nbsp;"
 Q "&nbsp;"_$$H2U^%L1FRM(NM)
 ;
TDASK(N) ;
 N TDASK
 S TDASK="&nbsp;<input id=""ask"_N_""" type=""text"" size=""25"" maxlength=""30"""
 S TDASK=TDASK_" value="""_$$H2U^%L1FRM($$ASK(N))_""" />&nbsp;"
 Q TDASK
 ;
TDAHHNH(N) ;
 N VL S VL=$$AHHNH(N)
 S VL=$J(VL,2,2)
 Q "<input type=""text"" id=""ahhnh"_N_""" size=""4"" maxlength=""5"" value="""_VL_""" />"
 ;
TDMAX(N) ;
 Q "<input type=""text"" id=""max"_N_""" size=""4"" maxlength=""5"" value="""_$J($$MAX(N),2,2)_""" />"
 ;
TDMHMIN(N) ;
 Q "<input type=""text"" id=""mhmin"_N_""" size=""4"" maxlength=""5"" value="""_$J($$MHMIN(N),2,2)_""" />"
 ;
DELROW(NOMST) ;
 Q:'$G(JB)
 I $D(^[$$^W3MAIN]TMPDEL(JB,NOMST)) K ^(NOMST) Q
 S ^[$$^W3MAIN]TMPDEL(JB,NOMST)=$G(@TMPCOUP@(NOMST))
 Q
 ;
NEWST(STAM) ;
 N A S A=$O(@TMPCOUP@(9999999),-1)+1
 I A'>$G(^[$$^W3MAIN]TMPLAST(JB)) D
 .S A=^[$$^W3MAIN]TMPLAST(JB)+1
 S ^[$$^W3MAIN]TMPLAST(JB)=A
 Q A
 ;
 ;
SALE(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",1)
 ;
MEDAT(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",2)
 ;
ADDAT(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",3)
 ;
CD(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",4)
 ;
ASK(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",5)
 ;
AHHNH(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",6)
 ;
MAX(NOMST) ;
 S A=$$ST(NOMST)
 Q $P(A,"\",7)
 ;
MHMIN(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",8)
 ;
ST(NOMST) N TMPCOUP D TMPCOUP
 Q $G(@TMPCOUP@(NOMST))
 ;
GLCOUP(STAM) ;
 Q $$^W4GL("W3COUP")
 ;
TMPCOUP ;
 S TMPCOUP=$$^W4MAIN("TMPCOUP")
 Q
 ;
