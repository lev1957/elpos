W4GREMP ; [ 02.12.21 10:33 ] [ 01.08.21 14:31 ] [ 22.06.20 16:23 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W4GREMP","%ARG=[%ARG")
 D GL
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 ;
 I $D(%ARG("NOSHOW")) Q
 I $D(%ARG("CDKV")) D PUT^%W1PRM("CDKV",%ARG("CDKV"))
 ;
 W "<div align=""center"" >",!
 ;;W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("GROUPEMPTABLE")_"</span>",!
 W "<table id=""TblGre"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"">",!
 W "<caption style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("GROUPEMPTABLE")_"</caption>",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""20%"">"_$$^%W1DICT("EMPID")_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("EMPNAME")_"</th>"
 W "<th width=""20%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .N SUG S SUG=$$SUG(N)
 .I $G(%ARG("CDKV")),%ARG("CDKV")'=SUG Q
 .I $G(%ARG("PAIL")),'$$GET1^W4LEVPR(N,"PAIL") Q
 .W "<tr id=""trgre"_N_""" "
 .I '$$GET1^W4LEVPR(N,"PAIL") W "style=""background-color:pink"" "
 .W ">" S I=I+1
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$^W4NAME(N))_"&nbsp;</td>"
 .
 .W "<td align=""center""><input type=""checkbox"" id=""chgre"_N_""" onClick=""OnClickTbl('"_N_"','TblGre','trgre','chgre')"" /></td>"
 .W "</tr>",!
 W "</div>",!
 Q
 ;
GL S GL=$$^W4MAIN("TMPEMP")
 Q
 ;
FIRSTGR(STAM) ;
 N N S N=$O(@$$^W4GL("LEVKVZ")@(""))
 Q N
 ;
SAVE(PRM) ;
 N CD,NM,MH,DESC,GR,SHOW
 D GL
 M @$$^W4GNAME=@GL
 D ^%S2GLSV($$^W4GNAME,$$^W4FGIB)
 Q
 ;
MVPR2GRE(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 N KV S KV=$P(PRM,";")
 S PRM=$P(PRM,";",2,$L(PRM,";"))
 N OK S OK=0
 I KV="" Q 0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@GL@(CD))
 .D SETSUG(CD,KV) S OK=1
 Q OK
 ;
MVKV2EMP(PRM) ;
 ;;S ^AA("MVKV2EMP","PRM")=PRM
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@GL@(CD))
 .D SETSUG(CD,"") S OK=1
 Q OK
 ;
 ;
GROUP ;
 W "<select "
 ;
 I FIRSTGR="GRE" D
 .W " id=""grgre"""
 .W " onChange=""AskSave();ShowGre(this.value);ShowEmp()"""
 .W " >",!
 ;
 I FIRSTGR="EMP" D
 .W " id=""gremp"""
 .W " onChange=""ShowEmp(this.value)"""
 .W " >"
 .W "<option value=""NO"" selected=""selected"">"_$$^%W1DICT("NOGROUP")_"</option>",!
 .W "<option value=""ALL"" >"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 .D PUT^%W1PRM("KV","NO")
 ;
 N NN,II S NN="",II=0 F  S NN=$O(@$$^W4GL("LEVKVZ")@(NN)) Q:NN=""  D
 .S II=II+1
 .W "<option value="""_NN_""""
 .I $G(FIRSTGR)="GRE",II=1 W " selected=""selected"""
 .I FIRSTGR="EMP",$G(%ARG("CDKV")),NN=$G(%ARG("CDKV")) Q
 .W " >"_NN_" "_$$H2U^%L1FRM($G(@$$^W4GL("LEVKVZ")@(NN)))_"</option>",!
 ;
 W "</select>",!
 Q
 ;
EMP2TMP ;
 D GL K @GL
 M @GL=@$$^W4GNAME
 Q
 ;
SUG(OV) ;
 D GL
 Q $P($G(@GL@(OV)),"\")
 ;
SETSUG(OV,SUG) ;
 D GL
 S $P(@GL@(OV),"\")=SUG
 Q
 ;
ACTIVE ;
 W $$^%W1DICT("SHOWACTWORKERSONLY")
 W "&nbsp;&nbsp;<input id=""act"" type=""checkbox"" "
 W " onClick=""ShowActWorkersOnly(this)"" "
 I $G(%ARG("PAIL")) W "checked=""checked"" "
 W ">"
 Q
 
 
 
 
 
 
 
 
