W4STREET ; [ 17.06.26 11:00 ] [ 10.12.25 11:01 ] [ 09.12.25 14:46 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 D ^%W1HD("CITYSTREETSTABLE")
 W "<p></p>",!
 ;
 D TMP
 D GLIR
 ;
 D ^W4SBMBCK 
 W "<p></p>",!
 ;
 D ABCIR
 ;
 S CITY=+$G(%ARG("CITY"))
 ;
 W "<select id=""city"" onChange=""ChangeCity()"" >",!  
  W "<option value=""0"">-- "_$$^%W1DICT("CHOICE_CITY")_" --</option>",!
  S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
  .N A S A=$G(^(N))
  .S K=$P(A,"\",2) Q:'K
  .S A=$P(A,"\")
  .S CITY1=$$H2U^%L1FRM(A)
  .W "<option value="""_K_""" "
  .I K=CITY W " selected=""selected"" "
  .W ">"_CITY1_"</option>",!
 W "</select>",!
 I 'CITY Q 
 ;
 K @TMP
 I $$SPA^%L1FRM($G(%ARG("CITY")))="" Q 
 S CITY=$$SPA^%L1FRM(%ARG("CITY"))
 S CITY1=$G(@GLIR@(CITY))
 ;
 W "<p></p>",!
 W $$^%W1DICT("NEWSTREET")_$$NBSP^%L1FRM(2)
 W "<input type=""text"" id=""newstreet"" size=""40"" />"_$$NBSP^%L1FRM(2)
 W "<button "_$$^W4TOUCH_"=""AddStreet()"" >"_$$^%W1DICT("ADD")_"</button>",!
 W "<p></p>",!
 ;
 W "<table id=""TbStreet"" width=""40%"">",!
  W "<tr>"
   W "<th width=""5%"">&nbsp;</th>"
   W "<th>"
    W $$^%W1DICT("STREETNAME") 
   W "</th>" 
   W "<th>"
    W $$^%W1DICT("CHANGED") 
   W "</th>" 
 W "</tr>",!
 ;
 D GLST
 ;
 S CITYI=$$INVH^%L1FRM(CITY1)
 ;
 ;;S ^AA("W4STREET","CITY1")=CITY1
 ;;S ^AA("W4STREET","CITYI")=CITYI
 ;
 D TMPS K @TMPS
 S ST="",SH=0 F  S ST=$O(@GLST@(CITYI,ST)) Q:ST=""  D
 .S STI=$$INVH^%L1FRM(ST)
 .S SH=SH+1
 .S @TMPS@(SH)=CITYI_"~"_ST
 .W "<tr style=""height:30px"">"
 . W "<td><button "_$$^W4TOUCH_"=""DelStreet('"_SH_"')"" style=""height:"_$$^W4KF(25)_";width:"_$$^W4KF(25)_";""><hr style=""color:red;font-weight:bold""></button></td>"
 . W "<td align=""center""><input type=""text"" size=""40"" id=""street"_SH_""" value="""_$$H2U^%L1FRM(STI)_""" onChange=""StreetChanged('"_SH_"')"" /></td>"
 . W "<td width=""5%"" align=""center""><input type=""checkbox"" readonly=""readonly"" id=""chn"_SH_""" /></td>"
 .W "</tr>"
 ;
 W "</table>",!
 W "<p></p>",!
 D ^W4SBMBCK
 W "</div>",!
 Q
 ;
 ;
ABCIR ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S GL=$$^W4GL("P1IR")
 N N,NP,NM,J
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .I N<1 Q
 .S NP=$G(^(N)) Q:NP=""
 .S NM=$$SPA^%L1FRM(NP)
 .S NM=$$INV^%L1FRM(NM)
 .S NM=$E(NM,1,10)
 .S NM=NM_$J("",10-$L(NM))
 .F J=1:1 Q:'$D(@TMP@(NM_J))
 .S @TMP@(NM_J)=NP_"\"_N
 ;
 Q
 ;
 ;
GLIR ;
 S GLIR=$$^W4GL("P1IR")
 Q
 ;
GLST ;
 S GLST=$$^W4GL("P1STREET")_"(""IS"")"
 Q
 ;
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
 ;
TMPS ;
 S TMPS=$$^W4MAIN("TMPS")
 Q
 ;
DEL(PRM) ;
 N CITY,CITYI,STR
 S CITY=$P(PRM,"~")
 S STR=$P(PRM,"~",2)
 S STR=$$CNWEB^%L1FRM(STR)
 ;;S ^AA("W4STREET-DEL","PRM")=PRM
 ;;S ^AA("W4STREET-DEL","STR")=STR
 I CITY="" Q "NOTCITY"
 I STR="" Q "NOTSTREET"
 N GLIR D GLIR
 N GLST D GLST
 S CITY1=$G(@GLIR@(CITY))
 S CITYI=$$INVH^%L1FRM(CITY1)
 ;;S ^AA("W4STREET-DEL","CITYI")=CITYI
 K @GLST@(CITYI,STR)
 Q 1
 ;
 ;
SAVE(PRM,ADD) ;
 N CITY,CITY1,CITYI,SH,STR,CITYOLD,STROLD
 S SH=$P(PRM,"~") I 'SH,'$G(ADD) Q "NOTSH"
 S CITY=$P(PRM,"~",2) I CITY<1 Q "NOTCITY"
 S STR=$P(PRM,"~",3)
 S STR=$$CNWEB^%L1FRM(STR)
 I STR="" Q "NOTSTREET"
 N GLIR D GLIR
 N GLST D GLST
 S CITY1=$G(@GLIR@(CITY))
 S CITYI=$$INVH^%L1FRM(CITY1)
 D TMPS
 ;
 I '$G(ADD) D
 .N OLD S OLD=$G(@TMPS@(SH))
 .S CITYOLD=$P(OLD,"~")
 .S STROLD=$P(OLD,"~",2)
 .I $L(CITYOLD),$L(STROLD) D
 ..K @GLST@(CITYOLD,STROLD)
 ;
 S @GLST@(CITYI,STR)=$$INVH^%L1FRM(STR)
 Q 1
 ;
 ;
SAVEND ;
 D TMPS K @TMPS
 D TMP K @TMP
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
