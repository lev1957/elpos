W3MVCSAH ; [ 19.11.24 10:04 ] [ 18.11.24 03:39 ] [ 31.10.23 08:17 ] 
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
  W "<th width=""10%"">"_$$^%W1DICT("ORDERSUM")_"</th>"
  W "<th width=""7%"">"_$$^%W1DICT("DISCPERCENT")_"</th>"
  W "<th width=""7%"">"_$$^%W1DICT("SALERANGE")_"</th>"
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
 .W "<td align=""center"">" W $$TDAH(N) W "</td>",!
 .
 .W "<td align=""center"">" W $$TDTHUM(N) W "</td>",!
 .
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVE(PRM) ;
 D PUT^%W3DEB("W3MVCSAH-SAVE","PRM=PRM")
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
 S AH=$J($P(PRM,";",5),2,2)
 S THUM=$P(PRM,";",6)
 ;
 S @$$GLMVCS@(NOMST)=MEDAT_"\"_ADDAT_"\"_SUM_"\"_AH_"\"_THUM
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
 S %ARG("OLDDAT")=1
 Q $$STDT^%W1DAT("ADDAT"_N,"",DD,MM,YY)
 ;
TDSUM(N) ;
 Q "&nbsp;<input id=""sum"_N_""" type=""text"" size=""6"" maxlength=""6"" value="""_$$SUM(N)_""" "_$$ONFOCUS_" />&nbsp;"
 ;
TDAH(N) ;
 Q "<input type=""text"" id=""ah"_N_""" size=""5"" maxlength=""5"" value="""_$J($$AH(N),2,2)_""" "_$$ONFOCUS_" />"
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
AH(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",4)
 ;
THUM(NOMST) ;
 N A S A=$$ST(NOMST)
 Q $P(A,"\",5)
 ;
ST(NOMST) Q $G(@$$GLMVCS@(NOMST))
 ;
GLMVCS(STAM) ;
 Q $$^W4GL("W3MVCSAH")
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
