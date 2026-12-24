W3CTYIDK ; [ 23.12.25 06:48 ] [ 22.12.25 18:51 ] [ 25.10.20 14:24 ] 
 N (JB,%ARG)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3CTYIDK","%ARG=[%ARG")
 D GL
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 S SRCH=$$INVH^%L1FRM($G(%ARG("SRCH")))
 ;
 N ABC S ABC=$G(%ARG("ABC"))
 I ABC="" D KILL^%W1PRM("W3CTYABC")
 I ABC?1N D SORT(ABC) D PUT^%W1PRM("W3CTYABC",ABC)
 S ABC=$$ABC
 ;
 D ^W3CTYX
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("CITIESTABLE")_"</span>",!
 ;
 W "<table width=""100%"" border=""0"" >",!
  W "<tr>"
   W "<td width=""30%"" >"
    W "<input type=""text"" size=""10"" id=""SRCH"" value="""_$$H2U^%L1FRM(SRCH)_""" />"
    W $$NBSP^%L1FRM(2)
    W "<input type=""button"" value="""_$$^%W1DICT("SEARCH")_""" onClick=""Search()""/>"
   W "</td>"
   W "<td>&nbsp;</td>" 
   W "<td>"
    W $$^%W1DICT("ABCSORT")_$$NBSP^%L1FRM(2)
    W "<input type=""checkbox"" id=""abc"" "_$S(ABC:"checked=""checked""",1:"")_" onclick=""Sort()"" />"
   W "</td>" 
  W "</tr>",!
 W "</table>",!
 ;
 S NPG=1 D KOT
 S RSIZE=30
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 . S I=I+1
 . I $$PRINT,I>RSIZE D
 . .W "</table>",!
 . .D PGBREAK S NPG=NPG+1
 . .D KOT S I=1
 .
 . N N1 S N1=$$IND(N)
 . W "<tr id=""trir"_N1_""""
 . D
 . .I $L(SRCH)," "_$$SHEM(A)_" "[(" "_SRCH_" ") W " style=""background-color:yellow"" " Q
 . .I $D(@GL@(N,"CUR")) W " style=""background-color:#eaeaea"""
 . W " >"
 .
 .  W "<td id=""cd"_N1_""">&nbsp;"_N1_"&nbsp;</td>"
 .
 .  W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM(A))_"&nbsp;</td>"
 .
 .  W "<td align=""center""><input type=""text"" size=""4"" value="""_$$DMSH(A)_""" onClick=""this.select()"" onKeyUp=""OnKeyUp('"_N1_"',this,2)"" /></td>"
 .
 .  W "<td align=""center""><input type=""text"" size=""2"" value="""_$$TIME(A)_""" onClick=""this.select()"" onKeyUp=""OnKeyUp('"_N1_"',this,3)"" /> </td>"
 .
 .  W "<td align=""center""><input type=""text"" size=""6"" value="""_$$BITDMSH(A)_""" onClick=""this.select()"" onKeyUp=""OnKeyUp('"_N1_"',this,4)"" /> </td>"
 .
 .  W "<td align=""center""><input type=""text"" size=""6"" value="""_$$MHMIN(A)_""" onClick=""this.select()"" onKeyUp=""OnKeyUp('"_N1_"',this,5)"" /> </td>"
 .
 .  I $$DLVWEB^W4DLVCSR!$$POLYGON^W4PRM,$$MSDR^W4PRM D
 .  .N MSDR S MSDR=$$MSDR^W4PRM
 .  .I '$$MM^W4PRM D  
 .  .. W "<td align=""center"">"
 .  ..  W "<select id=""rest"_N1_""" onChange=""OnChangeRest('"_N1_"',this,6)"" >",!
 .  ..   W "<option value=""0"">"_$$^%W1DICT("CHOICEREST")_"</option>",!
 .  ..   N NN S NN="" F  S NN=$O(^[$$^W3MAIN]W3MSDR(MSDR,NN)) Q:NN=""  D
 .  ..   .I NN=MSDR Q
 .  ..   .W "<option value="""_NN_""" "
 .  . .  .I $$REST(A)=NN W " selected=""selected"" "
 .  ..   .W ">"_NN_" "_$$NAME^W3MSD(NN)_"</option>",!
 .  ..  W "</select>",!
 .  .. W "</td>"
 .  .
 .  . W "<td align=""center"">"
 .  .  W "<select id=""map"_N_""" onChange=""OnChangeMap('"_N_"',this,7)"" >",!
 .  .   W "<option value=""0"">"_$$^%W1DICT("CHOICEMAP")_"</option>",!
 .  .   N NN S NN="" F  S NN=$O(@$$^W4GL("W4MAPPRM")@(NN)) Q:NN=""  D
 .  .   .W "<option value="""_NN_""" "
 .  .   .I $$MAP(A)=NN W " selected=""selected"" "
 .  .   .W ">"_$$H2U^%L1FRM($G(^(NN)))_"</option>",!
 .  .  W "</select>",!
 .  . W "</td>"
 .
 .I '$$PRINT D
 .  .I '$$ABC D
 .  ..W "<td align=""center"">"
 .  .. W "<img src=""w3vverx.jpg"" onClick=""Vverx('"_N1_"')"""
 .  .. W "<img src=""w3vniz.jpg"" onClick=""Vniz('"_N1_"')"""
 .  ..W "</td>"
 ..
 .  .W "<td align=""center""><input type=""checkbox"" id=""chir"_N1_""" onClick=""OnClickTbl('"_N1_"','TblIr','trir','chir')"" /></td>"
 . W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
GL S GL=$$^W4MAIN("TMPIR")
 Q
 ;
SHEM(A) Q $S($P(A,"\")="":"&nbsp;",1:$P(A,"\"))
DMSH(A) Q $S($P(A,"\",2)="":"&nbsp;",1:$P(A,"\",2))
TIME(A) Q $S($P(A,"\",3)="":"&nbsp;",1:$P(A,"\",3))
BITDMSH(A) Q $S($P(A,"\",4)="":"&nbsp;",1:$P(A,"\",4))
REST(A) Q $P(A,"\",6)
MAP(A) Q $P(A,"\",7)
MHMIN(A) Q $P(A,"\",5)
 ;
 ;
SAVE(PRM) ;
 N CD,NM,MH,DESC,GR,SHOW
 D GL
 K @$$^W4GL("P1IR")
 N N S N="" F  S N=$O(@GL@(N))  Q:N=""  D
 .N A S A=$G(^(N))
 .N I S I=$$IND(N)
 .S @$$^W4GL("P1IR")@(I)=$$SPA^%L1FRM($P(A,"\"))
 .N A67 S A67=$P(A,"\",6,7) S:A67'["\" A67=A67_"\"
 .S @$$^W4GL("P1IR")@(I,1)=$P(A,"\",2,4)_"\"_A67_"\"_$P(A,"\",5)
 Q
 ;
 ;
MVCT2IR(PRM) ;
 D GL N LAST,A,I,K,N
 I $$ABC D SORT(0)
 I $E(PRM,$L(PRM))=";" S PRM=$E(PRM,1,$L(PRM)-1)
 F I=1:1:$L(PRM,";") D
 .I '$P(PRM,";",I) Q
 .S LAST=$O(@GL@(99999),-1)+1
 .S @GL@(LAST)=$G(@$$^W4MAIN("TMPCTY")@($P(PRM,";",I)))
 I $$ABC D SORT(1)
 Q 1
 ;
 ;
MVIR2CT(PRM) ;
 D GL
 I $E(PRM,$L(PRM))=";" S PRM=$E(PRM,1,$L(PRM)-1)
 I $$ABC D SORT(0)
 N I,CD F I=$L(PRM,";"):-1:1 D
 .D DEL^%L1GSEQ(GL,$P(PRM,";",I))
 ;
 I $$ABC D SORT(1)
 Q 1
 ;
 ;
IR2TMP ;
 D GL K @GL
 N I S I=0
 S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D
 .N A,B S A=$G(^(N)),B=$G(^(N,1))
 .S I=I+1
 .N B13 S B13=$P(B,"\",1,3) I B13'["\" S B13=B13_"\\"
 .N B45 S B45=$P(B,"\",4,5) I B45'["\" S B45=B45_"\"
 .S @GL@(I)=A_"\"_B13_"\"_$P(B,"\",6)_"\"_B45
 Q
 ;
 ;
SWAP(NST,DRC) ;
 D GL
 D CLEAR
 N A,A0,NST0
 S A=$G(@GL@(NST))
 S NST0=$O(@GL@(NST),DRC) I NST0="" Q
 S A0=$G(@GL@(NST0))
 S @GL@(NST)=A0
 S @GL@(NST0)=A
 S @GL@(NST0,"CUR")=1
 Q
 ;
CLEAR ;
 D GL N N S N="" F  S N=$O(@GL@(N)) Q:N=""  K ^(N,"CUR")
 Q
 ;
ONKEYUP(PRM) ;
 N NOM,VL
 S SH=$$CLEAR^%L1FRM($$SPA^%L1FRM($P(PRM,";")))
 S NOM=$$CLEAR^%L1FRM($$SPA^%L1FRM($P(PRM,";",2)))
 S VL=$$CLEAR^%L1FRM($$SPA^%L1FRM($P(PRM,";",3)))
 D GL
 I '$$ABC S $P(@GL@(SH),"\",NOM)=$TR(VL,"?","")
 I $$ABC D
 .N N,SH1 S N="" F  S N=$O(@GL@(N)) Q:N=""  I $$IND(N)=SH S SH1=N Q
 .S $P(@GL@(SH1),"\",NOM)=$TR(VL,"?","")
 Q 1
 ;
 ;
MSDTO(IRI) ;
 S IRI=$$CNWEB^%L1FRM(IRI)
 S IR=$$INVH^%L1FRM(IRI)
 S IR=$$CITY^W3SP(IR)
 ;
 N N,A,A1,MSDTO S N="",MSDTO=""
 F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D  Q:$L(MSDTO)
 .S A=$G(^(N))
 .S A1=$G(^(N,1))
 .I A=IR D
 ..I $P(A1,"\",5) S MSDTO="M"_$P(A1,"\",5) Q 
 ..S MSDTO=$P(A1,"\",4)
 ;
 Q MSDTO
 ;
 ;
PRINT(STAM) ; 
 Q $G(%ARG("PRINT")) 
 ;
 ;
KOT ; 
 I $$PRINT W "<P>"_$$^%W1DICT("PAGE")_" "_NPG_"</P>",!
 W "<table id=""TblIr"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"">",!
 W "<thead class=""hdfix"" >",!
 ;
 W "<tr style=""background-color:"_$$FC^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
  W "<th width=""5%"">"_$$^%W1DICT("CITYCODE")_"</th>"
  W "<th width=""20%"">"_$$^%W1DICT("CITYNAME")_"</th>"
  W "<th width=""8%"">"_$$^%W1DICT("DLVPAY")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("DLVTIME")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("DELDLVPAY")_"</th>"
  W "<th width=""13%"">"_$$^%W1DICT("MHMIN")_"</th>"
  ;
  I $$DLVWEB^W4DLVCSR!$$POLYGON^W4PRM,$$MSDR^W4PRM D
  .I $$MSDR^W4PRM,'$$MM^W4PRM W "<th width=""20%"">"_$$^%W1DICT("RESTAURANT")_"</th>"
  .W "<th width=""10%"">"_$$^%W1DICT("MAP")_"</th>"
  ;
  I '$$PRINT D 
  .I '$$ABC W "<th width=""10%"">"_$$^%W1DICT("MOVE")_"</th>"
  .W "<th width=""10%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 W "</thead>",!
 Q
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">",!
 Q
 ;
EXCEL ;
 N FL,FLCSV
 S FL="W3CTY"_$$^W4MYDVN
 S FLCSV=$$DIRWEB^%W1PCEX_FL_".csv"
 W "<a href="""_FLCSV_"""><img src=""w3excel.png"" ></a>",!
 Q
 ;
IND(N) ;
 I $$ABC Q +$E(N,11,14)
 Q +N
 ;
ABC() ;
 Q $$GETP^%W1PRM("W3CTYABC")
 ;
 ;
SORT(ABC) ; 
 N IND,N,A,B,I 
 D GL
 N TMP1 S TMP1=$$^W4MAIN("TMP1") K @TMP1
 ;
 I ABC=0 D  Q
 .S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..S A=$G(^(N))
 ..S IND=+$E(N,11,14)
 ..N IR S IR=$P(A,"\") 
 ..S @TMP1@(IND)=A
 .K @GL M @GL=@TMP1 K @TMP1
 ;
 I ABC=1 D
 .S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 ..S A=$G(^(N))
 ..N IR S IR=$P(A,"\") 
 ..S I=I+1
 ..S IND=$$INDABC(IR,I)
 ..S @TMP1@(IND)=A
 .K @GL
 .M @GL=@TMP1 K @TMP1
 Q 
 ;
 ;
INDABC(IR,I) ; 
 N IND
 S IND=$$ENG^%L1FRM($$INVH^%L1FRM(IR),10)
 S IND=IND_$TR($J(I,4)," ",0)
 Q IND
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
