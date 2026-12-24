W3MVCS ; [ 03.09.25 09:17 ] [ 02.09.25 07:52 ] [ 10.08.25 12:43 ] 
 N (JB,%ARG,SRCH)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$D(JB) W " JB number is not defined ! " Q
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;;D CHOICE
 ;
 W "<table id=""TblMvc"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
  W "<th width=""3%"">&nbsp;</th>"
  W "<th width=""14%"">"_$$^%W1DICT("MEDATE")_"</th>"
  W "<th width=""14%"">"_$$^%W1DICT("ADDATE")_"</th>"
  I '$$LKM W "<th width=""10%"">"_$$^%W1DICT("ORDERSUM")_"</th>"
  I $$LKM W "<th width=""10%"">"_$$^%W1DICT("SALETOT")_"</th>"
  W "<th width=""11%"">"_$$^%W1DICT("PRIZECODE")_"</th>"
  W "<th width=""23%"">"_$$^%W1DICT("PRIZENAME")_"</th>"
  W "<th width=""6%"">"_$$^%W1DICT("QUANT")_"</th>"
  W "<th width=""7%"">"_$$^%W1DICT("COST")_"</th>"
  W "<th width=""7%"">"_$$^%W1DICT("SALEPRICE")_"</th>"
  W "<th width=""7%"">"_$$^%W1DICT("SALERANGE")_"</th>"
  W "<th width=""7%"">"_$$^%W1DICT("CHOICEAUTO")_"</th>"
 W "</tr>",!
 N N,I
 ;
 S N="",I=0 F  S N=$O(@$$GLMVCS@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .W "<tr id=""tr"_N_""">" S I=I+1
 .W " <td align=""center"">"
 . W $$OPER(N)
 .W " </td>",!
 .
 .W " <td align=""center"" dir=""LTR"">"
 . W $$TDMEDAT(N)
 .W " </td>",!
 .
 .W "<td align=""center"" dir=""LTR"">" W $$TDADDAT(N) W "</td>",!
 .
 .W "<td align=""center"">" W $$TDSUM(N) W "</td>",!
 .
 .W "<td align=""center"" width=""15%"">" W $$TDCD(N) W "</td>",!
 .
 .W "<td id=""name"_N_""" align=""center"">"_$$NAME1(N)_"&nbsp;</td>",!
 .
 .W "<td align=""center"">"_$$TDQN(N)_"</td>",!
 .
 .W "<td id=""cost"_N_""" align=""center"">"_$$COST(N)_"&nbsp;</td>",!
 .
 .W "<td align=""center"">" W $$TDMH(N) W "</td>",!
 .
 .W "<td align=""center"">" W $$TDTHUM(N) W "</td>",!
 .
 .W "<td align=""center"">" W $$TDISHUR(N) W "</td>",!
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVE(PRM) ;
 D PUT^%W3DEB("W3MVCS-SAVE","PRM=PRM")
 N NOMST,NM,MH,DESC,GR,SHOW
 S NOMST=$P(PRM,";")
 ;
 I $D(^[$$^W3MAIN]TMPDEL(JB,NOMST)) D  Q 1
 .K ^[$$^W3MAIN]TMPDEL(JB,NOMST)
 .K @$$GLMVCS@(NOMST)
 ;
 S MEDAT=$P(PRM,";",2)
 S ADDAT=$P(PRM,";",3)
 S SUM=$P(PRM,";",4)
 S CD=$P(PRM,";",5)
 S QN=$P(PRM,";",6)
 ;;S MH=$J($P(PRM,";",7),2,2)
 S MH=$P(PRM,";",7)
 S THUM=$P(PRM,";",8)
 S ISHUR=$P(PRM,";",9)
 ;
 S @$$GLMVCS@(NOMST)=MEDAT_"\"_ADDAT_"\"_SUM_"\"_CD_"\\"_MH_"\"_QN_"\"_THUM_"\"_ISHUR
 Q 1
 ;
SAVEND K ^[$$^W3MAIN]TMPLAST(JB)
 K ^[$$^W3MAIN]TMPDEL(JB)
 Q
 ;
 ;
OPER(N) ;
 Q "<span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" onClick=""InsertRow('"_N_"')""> + </span><br /><span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" onClick=""DeleteRow('"_N_"')"" > - </span>"
 ;
TDMEDAT(N)
 N DD,MM,YY
 N MEDAT S MEDAT=$$MEDAT(N)
 S DD=$E(MEDAT,1,2)
 S MM=$E(MEDAT,4,5)
 S YY=$E(MEDAT,7,8)
 S %ARG("OLDDAT")=1
 Q $$STDT^%W1DAT("MEDAT"_N,"",DD,MM,YY)
 ;
TDADDAT(N)
 N DD,MM,YY
 N ADDAT S ADDAT=$$ADDAT(N)
 S DD=$E(ADDAT,1,2)
 S MM=$E(ADDAT,4,5)
 S YY=$E(ADDAT,7,8)
 I $$1024^W4WDSCR S %W1DAT("NOEQ")=1
 S %ARG("OLDDAT")=1
 Q $$STDT^%W1DAT("ADDAT"_N,"",DD,MM,YY)
 ;
TDSUM(N) ;
 Q "&nbsp;<input id=""sum"_N_""" type=""text"" size=""6"" maxlength=""6"" value="""_$$SUM(N)_""" "_$$ONFOCUS_" />&nbsp;"
 ;
TDCD(N) ;
 N TDCD
 S TDCD="<div style=""display:inline-flex;align-items:center"">"
 S TDCD=TDCD_"&nbsp;<input id=""cd"_N_""" type=""text"" size=""8"" maxlength=""8"""
 S TDCD=TDCD_" onChange=""ChangeCd('"_N_"',this.value)"" "
 S TDCD=TDCD_" value="""_$$CD(N)_""" />&nbsp;"
 S TDCD=TDCD_"<img src=""w3filter.jpg"" style=""width:20px;height:20px"" onClick=""Find('cd"_N_"')"" />"
 S TDCD=TDCD_"</div>"
 Q TDCD
 ;
TDQN(N) ;
 N VL S VL=$$QN(N)
 I VL?.P S VL=1
 N ST S ST="<input type=""text"" id=""qn"_N_""" size=""2"" maxlength=""2"" "
 S ST=ST_" value="""_VL_""" onKeyUp=""OnQnKeyUp('"_N_"')"" "_$$ONFOCUS_" />"
 Q ST
 ;
TDMH(N) ;
 Q "<input type=""text"" id=""mh"_N_""" size=""4"" maxlength=""7"" value="""_$$MH(N)_""" "_$$ONFOCUS_" />"
 ;
TDTHUM(N) ;
 N ST
 S ST="<select id=""thum"_N_""" >"
 S ST=ST_"<option value=""0"" "_$$SELTH(N,0)_">"_$$^%W1DICT("RESTANDDLV")_"</option>"
 S ST=ST_"<option value=""1"" "_$$SELTH(N,1)_">"_$$^%W1DICT("RESTAURANT")_"</option>"
 S ST=ST_"<option value=""2"" "_$$SELTH(N,2)_">"_$$^%W1DICT("DELIVERY")_"</option>"
 S ST=ST_"<option value=""3"" "_$$SELTH(N,3)_">"_$$^%W1DICT("KIOSK")_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
TDISHUR(N) ;
 N ST S ST="<input type=""checkbox"" id=""ishur"_N_""" "
 I $$ISHUR(N) S ST=ST_"checked=""checked"" "
 S ST=ST_">"
 Q ST
 ;
DELROW(NOMST) ;
 Q:'$G(JB)
 I $D(^[$$^W3MAIN]TMPDEL(JB,NOMST)) K ^(NOMST) Q
 S ^[$$^W3MAIN]TMPDEL(JB,NOMST)=$G(@$$GLMVCS@(NOMST))
 Q
 ;
NEWST(STAM) ;
 N A S A=$O(@$$GLMVCS@(9999999),-1)+1
 I A'>$G(^[$$^W3MAIN]TMPLAST(JB)) D
 .S A=^[$$^W3MAIN]TMPLAST(JB)+1
 S ^[$$^W3MAIN]TMPLAST(JB)=A
 Q A
 ;
 ;
MEDAT(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",1)
 ;
ADDAT(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",2)
 ;
SUM(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $J($P(A,"\",3),2,2)
 ;
CD(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",4)
 ;
NAME(NOMST) ;
 N CD
 S CD=$$CD(NOMST) I CD="" Q ""
 Q $$SHEM^W3P(CD)
 ;
NAME1(NOMST)
 N NM S NM=$$NAME(NOMST)
 I $TR(NM," ","")="" Q "&nbsp;"
 Q "&nbsp;"_$$H2U^%L1FRM(NM)
 ;
QN(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",7)
 ;
COST(NOMST) ;
 N CD
 S CD=$$CD(NOMST) I CD="" Q ""
 N MH S MH=$$MH^W3P(CD)
 N QN S QN=$$QN(NOMST)
 Q $J(MH,2,2)_"*"_QN_"="_$J(MH*QN,2,2)
 ;
MH(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",6)
 ;
THUM(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",8)
 ;
ISHUR(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",9)
 ;
ST(NOMST) Q $G(@$$GLMVCS@(NOMST))
 ;
GLMVCS(STAM) ;
 I $$LKM Q $$^W4GL("WLMVC")
 Q $$^W4GL("W3MVC")_"(2)"
 ;
ONFOCUS(STAM) ;
 Q " onFocus=""this.select()"" "
 ;
SELTH(N,OPT)
 Q $S($$THUM(N)=OPT:"selected=""selected"" ",1:"")
 ;
CHOICE ; 
 W $$^%W1DICT("CHOICEONEITEMONLY")
 W "<input type=""radio"" name=""choice"">"
 W $$^%W1DICT("CHOICECOUPLEITEMS")
 W "<input type=""radio"" name=""choice"">"
 W "<br><br>",!
 Q
 ;
COST1(PRM) ;
 N NOMST S NOMST=$P(PRM,";")
 N QN S QN=$P(PRM,";",2)
 N CD
 S CD=$$CD(NOMST) I CD="" Q ""
 N MH S MH=$$MH^W3P(CD)
 Q $J(MH,2,2)_"*"_QN_"="_$J(MH*QN,2,2)
 ;
LKM() ; 
 Q $$GET^%W1PRM("LKM")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
