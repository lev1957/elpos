W4TATSUG ; [ 14.06.23 06:43 ] [ 10.06.23 18:48 ] [ 10.08.21 11:50 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 Q:$G(%ARG("SHOW"))=0
 ;
 I '$D(%ARG("GR")) W "A group code is not defined ! " Q
 ;
 D GLTSUG
 S GR=%ARG("GR")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 W "<br />",!
 ;
 W "<table id=""Tbl"" dir="""_$$^%W1DIR_""" border=""1"""
  W " cellspacing=""0"" width=""94%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""7%"">&nbsp;</th>"
 W "<th width=""8%"">"_$$^%W1DICT("SUBGRCODE")_"</th>"
 W "<th width=""25%"">"_$$^%W1DICT("SUBGRNAME")_"</th>"
 W "<th width=""12%"">"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GLTSUG@(N)) Q:N=""  I N D
 .W "<tr>" S I=I+1
 .
 .W "<td align=""center"">"
 . W "<span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"""
 . W " onClick=""InsertRow('"_N_"')""> + </span><br />"
 . W "<span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""""
 . W " onClick=""DeleteRow('"_N_"')"" > - </span>"
 .W "</td>"
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">"
 . W "&nbsp;<input id=""name"_N_""" type=""text"" size=""24"" maxlength=""24"""
 . W " value="""_$$H2U^%L1FRM($$NM(GR,N))_""" onChange=""OnChange('"_N_"')"""
 . W " onKeyPress=""OnKeyPressNm("_N_")"" />&nbsp;"
 .W "</td>"
 .
 .W "<td align=""center"">"
 . W "<input name=""chn"" id=""chn"_N_""" type=""checkbox"""
 . W " disabled=""disabled"" />"
 .W "</td>"
 .
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;
 I $$KBVRT^W4PRM D ^W4KBABCL
 Q
 ;
 ;
SAVE(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D PUT^%W3DEB("W4TATSUG-SAVE","PRM=PRM")
 D GLTSUG
 N CD,NM,MH,DESC,GR,SHOW
 S GR=$P(PRM,";",1) I GR="" Q 0
 S CD=$P(PRM,";",2) I CD="" Q 0
 ;
 S NM=$$CLEAR^%L1FRM($$CNWEB^%L1FRM($P(PRM,";",3)))
 ;
 S @GLTSUG@(CD)=$S($$^%W1DIR="RTL":$$INVH^%L1FRM(NM),1:NM)
 Q 1
 ;
 ;
SAVEND(PRM) ;
 Q
 ;
EXIST(GR)
 N GLTSUG D GLTSUG
 I $D(@GLTSUG)>9 Q 1
 Q 0
 ;
D(PRM) ;
 N NIR,CD,COUNTRY,MSD
 D GLTSUG
 S GR=$P(PRM,";") Q:GR="" 0
 S CD=$P(PRM,";",2) Q:CD="" 0
 I '$D(@GLTSUG@(CD)) Q 0
 Q 1
 ;
DELROW(PRM) ;
 D GLTSUG
 D PUT^%W3DEB("W4TATSUG-DELROW","JB=JB & PRM=PRM")
 Q:'$G(JB)
 N GR,CD
 S GR=$P(PRM,";") Q:GR=""
 S CD=$P(PRM,";",2) Q:CD=""
 I $D(^[$$^W3MAIN]TMPDEL(JB,CD)) K ^(CD) Q
 S ^[$$^W3MAIN]TMPDEL(JB,CD)=$G(@GLTSUG@(CD))
 Q
 ;
NEWCOD(GR) ;
 N SH S SH=1
 I GR[";" S SH=$P(GR,";",2),GR=$P(GR,";")
 Q:$G(GR)="" "NOK"
 N GLTSUG
 D GLTSUG
 N A S A=$O(@GLTSUG@(SH))
 I A="" Q SH+1
 Q (SH+A)/2
 ;
SELGR ;
 W $$^%W1DICT("GROUP")_"&nbsp;&nbsp;"
 N FIRSTGR,GRSEL S:$G(%ARG("CDKV"))="" FIRSTGR=""
 S:$G(%ARG("CDKV")) GRSEL=%ARG("CDKV"),GRSEL("CDKV")=""
 W "<select id=""grid"" onChange=""ChangeGr()"">",!
 N PRM
 S PRM=$S($G(%ARG("ABCKV")):"A",1:"N")
 D ^W4SHOWKV(PRM,"VWKV^W4TATSUG("""_PRM_""")")
 W "</select>"
 W $$NBSP^%L1FRM(5)
 W $$^%W1DICT("ABC")
 W "<input id=""abcgrsort"" type=""checkbox"" onClick=""GroupSort(this)"" "
 I $G(%ARG("ABCKV")) W " checked=""checked"" "
 W " />"
 Q
 ;
VWKV(PRM) ;
 I '$$^W4VWGR(NN) Q
 S II=II+1
 W "<option value="""_NN_""""
 I '$D(GRSEL),$D(FIRSTGR),II=1 W " selected=""selected"""
 I $G(GRSEL),NN=GRSEL W " selected=""selected"""
 W " >"_$S(PRM="N":NN_" ",1:"")_$$^W3SHOWKV(NN)_"</option>"
 Q
 ;
NM(GR,CD) ;
 D GLTSUG
 Q $G(@GLTSUG@(CD))
 ;
SHOW(IRI,CD)
 D GLTSUG
 Q $P($G(@GLTSUG@(CD)),"\",2)
 ;
GLTSUG S GLTSUG=$$^W4GL("W4TATSUG")_"(GR)"
 Q
 ;
INV(TXT) ;
 I $$^%W1DIR="LTR" Q TXT
 Q $$INV^%L1FRM(TXT)
 ;
PUTPRM(PRM) ;
 N GL,GR
 S GR=$P(PRM,";") Q:GR=""
 D PUT^%W1PRM("GROLD",GR)
 Q
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
