W3SETIDK ; [ 05.08.23 06:05 ] [ 04.08.23 16:00 ] [ 03.08.23 16:20 ] 
 ; --- %ARG("SETKIND")=1 - SET PRITIM TO B/L ; =2 - TO REPORT
 ; --- %ARG("SETKIND")=3 - SET PRITIM TO SALE
 N (JB,%ARG,SRCH)
 ;;W !,"W3SETIDK: SET="_$G(%ARG("SET"))_"  MSD="_$G(%ARG("MSD")),!
 I '$G(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3SETIDK","%ARG=[%ARG")
 I '$G(%ARG("SET")) Q
 I $G(%ARG("NEWSET")) Q
 ;;I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 ;
 ;;D NOSELECT^%W1JS
 ;
 D GL
 S SETKIND=$$SETKIND
 ;
 D PUT^%W1PRM("SET",%ARG("SET"))
 I $G(%ARG("SETKIND")) D PUT^%W1PRM("SETKIND",%ARG("SETKIND"))
 ;
 S SET=%ARG("SET")
 ;
 I $G(%ARG("FIRST")) D
 .D
 ..K @GL
 ..M @GL=@$$GLSET@(SET)
 ..I $G(%ARG("COPYSET")),$D(@GL)<10 D  Q
 ...N HD S HD=$G(@GL) K @GL
 ...M @GL=@$$GLSET@(%ARG("COPYSET"))
 ...I HD'="" S $P(@GL,"\")=$P(HD,"\")
 .
 .I $$SETKIND=1 D ^W3CRSET
 ;
 W "<div align=""center"" >",!
 W "<table dir="""_$$^%W1DIR_""">",!
 W " <tr style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_";text-align:center"" >"
  W " <td "
  I SETKIND=1 W "colspan=""3"" "
  W ">"
  I SETKIND=1 D
  .W $$^%W1DICT("SETITEMSTABLE")
  I SETKIND=2 D
  .W $$^%W1DICT("SETREPORTTABLE")
  I SETKIND=3 D
  .W $$^%W1DICT("SETITEMSTOSALE")
  W "</td>"
 W "</tr>",!
 ;
 W " <tr>"
 W "  <td "
  I SETKIND=1 W "colspan=""3"" "
 W "  >"_$$^%W1DICT("SETNAME")_"&nbsp;"
 W "   <input type=""text"" id=""nmset"" style=""text-align:center"" "
 W "    size=""20"" value="""_$$SETNAME_""" onChange=""CngNmSet(this.value)"" "
 W "   />"
 W "  </td>",!
 ;
 I SETKIND=1 D
 .W "  <td>"_$$^%W1DICT("SETMAX")_"</td>"
 .W "  <td dir=""LTR"" >"
 .W "   <input type=""text"" id=""qnmax"" style=""text-align:center"" size=""2"" onClick=""this.select()"" onKeyUp=""CngQnMax(this.value)"" value="""_$$QNMAX_""" />"
 .W "  </td>",!
 ;
 W " </tr>",!
 ;
 I SETKIND=1 D
 .D GETTMPAI
 .I $D(@TMPAI)>9 D
 ..W " <tr>"
 ..W "  <td colspan=""4"" >"
 ..W $$^%W1DICT("SETINUSE")_" : "
 ..W "    <select>",!
 ..D
 ...N AI,NMAI
 ...S AI="" F  S AI=$O(@TMPAI@(AI)) Q:AI=""  D
 ....S NMAI=$$SHEM^W4P(AI)
 ....W "<option>"_AI_" "_$$H2U^%L1FRM(NMAI)_"</option>",!
 ..W "    </select>",!
 ..W "  </td>"
 ..W "</tr>",!
 .
 .D CRGL1
 .I $D(@$$^W4MAIN("TMPSET1"))<10 D
 ..W "<tr>"
 ..W "  <td colspan=""4"">"
 .. W $$^%W1DICT("COPYFROM") W "&nbsp;"
 .. W "<select id=""copyfrom"" >",!
 .. W "<option value="""" selected=""selected"" >--- "_$$^%W1DICT("CHOICESET")_" ---</option>",!
 .. N NS,A S NS="" F  S NS=$O(@$$^W4GL("P1SETA")@(NS)) Q:NS=""  I $D(^(NS))>9 D
 ... S A=$G(^(NS))
 ... W "<option value="""_NS_""">"_NS_" "_$$H2U^%L1FRM($P(A,"\"))_"</option>",!
 .. W "</select>",!
 .. W "&nbsp;"
 .. W "<input type=""button"" value="""_$$^%W1DICT("SHOW")_""" "
 .. W " style=""color:blue"" onClick=""ShowSet()"" />"
 .. W " &nbsp;"
 .. W "<input type=""button"" value="""_$$^%W1DICT("DOCOPYTO")_""" "
 .. W " style=""color:green"" onClick=""CopySet()"" />"
 ..W "  </td>"
 .W " </tr>"
 ;
 W "</table>",!
 ;
 ;
 W $$^W4DVTBFX($S($$1024^W4WDSCR:80,1:90)_"%"),!
 W "<table id=""TblSet"" dir="""_$$^%W1DIR_""" border=""1"" "
  W " onmousedown='return false'",!
  W " onclick='return true'",!
  W " cellspacing=""0"" width=""100%"" "
  W " style=""background-color:white;color:black"">",!
 W "<thead class=""hdfix"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""7%"">#</th>"
 W "<th width=""10%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""26%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 I SETKIND=1 D
 .W "<th width=""10%"">"_$$^%W1DICT("ADDPRICE")_"</th>"
 .W "<th width=""10%"">"_$$^%W1DICT("QNDEF")_"</th>"
 I SETKIND=2!(SETKIND=3) D
 .W "<th width=""10%"">"_$$^%W1DICT("PRICE")_"</th>"
 ;
 W "<th width=""4%"">"_$$^%W1DICT("DELETE")_"</th>"
 ;
 I SETKIND=1 D
 .W "<th width=""16%"">&nbsp;</th>"
 W "</tr>",!
 W "</thead>",! 
 ;
 N N,I
 D CRGL1
 ;
 S NP="",I=0 F  S NP=$O(@GL1@(NP)) Q:NP=""  D
 .S N=$G(^(NP)) Q:N=""
 .S I=I+1
 .W "<tr id=""trset"_N_""" "
 . W $$STYLE^W4PRTVW(N)
 .W ">"
 .W "<td style=""background-color:lightyellow;font-size:"_$$^W3FSZ(9)_""">"
 . W " <img src=""w4printer.jpg"" onClick=""ShowPrint('"_N_"')"" />"
 .W " "_I_"</td>"
 .W "<td id=""cd"_N_""" "
 .I $$SETKIND=1 D
 ..W " onmousedown=""MouseDown(this,'"_I_"',event)"" "
 ..W " onmouseover=""this.style.cursor='pointer';this.style.backgroundcolor='yellow'"" "
 ..W " onmouseout=""this.style.backgroundColor='white'"" "
 .W ">&nbsp;"_N_"&nbsp;</td>",!
 .
 .W " <td align=""center"">&nbsp;"
 . W " <span id=""name"_N_""">"_$$H2U^%L1FRM($$SHEM^W4P(N))_"</span>"
 .W " &nbsp;</td>",!
 .
 .W "<td align=""center"" dir=""LTR"">"
 . I $$SETKIND=1 D
 ..N SZ S SZ=4 ;;I $$1024^W4WDSCR S SZ=3
 .. W " <input type=""text"" id=""mhset"_N_""" size="""_SZ_""" "
 .. W "value="""_$J($$MHSET(SET,N),2,2)_""" dir=""LTR"" "
 .. W "style=""text-align:center"" onClick=""this.select()"" "
 .. W "onKeyUp=""parent.SetChn()"" />"
 . I $$SETKIND=2!($$SETKIND=3) D
 .. W $J($$MH^W4P(N),2,2)
 .W "</td>",!
 .
 .I SETKIND=1 D
 ..W "<td align=""center"" dir=""LTR"" >"
 ..W " <input type=""text"" id=""qnset"_N_""" size=""2"" value="""_$$QNSET(SET,N)_""" dir=""LTR"" style=""text-align:center""  onClick=""this.select()"" onKeyUp=""parent.TestQn(this)"" />"
 ..W "</td>",!
 .
 .N ID S ID="chset"_N
 .N PROC S PROC="OnClickTbl('"_N_"','TblSet','trset','chset')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .I SETKIND=1 D
 ..W "<td align=""center"" id=""newnmb"_N_""">"
 ..N SZ S SZ=2 ;;I $$1024^W4WDSCR S SZ=1
 .. W "<input type=""text"" size="""_SZ_""" id=""newnp"_N_""" value="""" onClick=""this.select()"" />"
 .. W " " 
 .. W "<input type=""button"" value=""#"" onClick=""NewNp('"_N_"','"_I_"')"" />"
 ..W "</td>",!
 .
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 W "</div>",!
 Q
 ;
 ;
GL S GL="^[$$^W3MAIN]TMPSET($$^%W1JB)"
 Q
GL1 S GL1="^[$$^W3MAIN]TMPSET1($$^%W1JB)"
 Q
GL2 S GL2="^[$$^W3MAIN]TMPSET2($$^%W1JB)"
 Q
 ;
FIRSTGR(STAM) ;
 N N
 S N=$O(@$$GLSET@(""))
 Q N
 ;
 ;
SAVE(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 N SET S SET=$$GET^%W1PRM("SET") I '$G(SET) Q 0
 S SETKIND=$$SETKIND
 D PUT^%W3DEB("W3SETIDK-SAVE","PRM=PRM & SET=SET & SETKIND=SETKIND")
 ;
 I SETKIND=1 D
 .S ST=PRM
 .S CD=$$SPA^%L1FRM($P(ST,";"))
 .S MH=+$P(ST,";",3)
 .S QN=$$SPA^%L1FRM($P(ST,";",4))
 .D SETMH(SET,CD,MH)
 .D SETQN(SET,CD,QN)
 ;
 Q 1
 ;
 ;
SAVEND(PRM) ;
 D PUT^%W3DEB("W3SETIDK-SAVEND","PRM=PRM")
 S PRM=$$CLEAR^%L1FRM(PRM)
 N SETNAME,MAX,SETKIND
 S SETNAME=$$CNWEB^%L1FRM($P(PRM,";"))
 S MAX=$P(PRM,";",2)
 N SET D GL,GL1
 S SET=$$GET^%W1PRM("SET") I '$G(SET) Q 0
 S SETKIND=$$SETKIND
 ;
 N GLSET S GLSET=$$GLSET
 I $D(@GL)<10 Q 0
 K @GLSET@(SET) M @GLSET@(SET)=@GL
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S @(GLSET_"I")@(N,SET)=""
 K @GL,@GL1
 ;
 S @$$GLSET@(SET)=$$INVH^%L1FRM(SETNAME)
 ;
 I SETKIND=1 S $P(@$$GLSET@(SET),"\",2)=MAX
 I $D(@$$GLSET@(SET))<10 K @$$GLSET@(SET)
 ;
 I SETKIND=1 D UPDATE(SET)
 Q 1
 ;
 ;
SETMH(SET,CD,MH) S @$$^W4GL("MHSET")@(SET,CD)=$J(MH,2,2)
 Q
 ;
SETQN(SET,CD,QN) S @$$^W4GL("QNSET")@(SET,CD)=QN
 Q
 ;
UPDATE(SET) ;
 D UPD(SET,"P1EZA")
 D UPD(SET,"P1EZT")
 Q
 ;
MVPR2KV(PRM) ;
 D PUT^%W3DEB("W3SETIDK-MVPR2KV","PRM=PRM")
 N SETKIND S SETKIND=$$SETKIND
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL D CRGL1
 S PRM=$E(PRM,1,$L(PRM)-1)
 N SET S SET=$P(PRM,";")
 N QNMAX S QNMAX=$P(PRM,";",2)
 S PRM=$P(PRM,";",3,$L(PRM,";"))
 ;;W "SET="_SET_"  PRM="_PRM,!
 N OK,NP S OK=0
 I SET="" Q "0:NOSET"
 I PRM="" Q "0:NOPRM"
 ;
 S NP=$O(@GL1@(99999999),-1)
 I SETKIND=1 D
 .S $P(@GL,"\",2)=QNMAX
 ;
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@$$^W4GL("PAR")@(CD))
 .S NP=NP+1,OK=1
CHKEX .I $$EXIST(NP,CD) S NP=NP+1 G CHKEX
 .S @GL@(CD)=NP
 .I SETKIND=1 S @GL1@(NP)=CD
 Q OK
 ;
 ;
EXIST(NP,CD)
 N OK S OK=0
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D  Q:OK
 .I $G(^(N))=NP,N'=CD S OK=1
 Q OK
 ;
MVKV2PR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL D CRGL1
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .N NP S NP=+$G(@GL@(CD))
 .K @GL@(CD) S OK=1
 D CRGL1
 Q OK
 ;
GROUP ;
 W "<select "
 ;
 I FIRSTGR="KVPRT" D
 .W " id=""grprt"""
 .W " onChange=""ShowPrt(this.value)"""
 .W " >",!
 .I '$$^W4MUCHIT D
 ..W "<option value=""ALL"" selected=""selected"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 ..D PUT^%W1PRM("KV","NO")
 ;
 D ^W4ABCKVZ
 N N,II,NN S N="",II=0 F  S N=$O(@$$TMPABC^W4ABCKVZ@(N)) Q:N=""  D
 .S NN=$G(^(N)) Q:NN=""
 .;;I $G(@$$^W4GL("W3SUG")@(NN))=0 Q
 .S II=II+1
 .W "<option value="""_NN_""""
 .W " >"_$$^W3SHOWKV(NN)_"</option>",!
 ;
 W "</select>",!
 Q
 ;
 ;
SET ;
 N NEWSET S NEWSET=$$GETP^%W1PRM("NEWSET")
 W "<select id=""grset"" onChange=""AskSave();ShowPage(1)"" >",!
 N NN,II S NN="",II=0 F  S NN=$O(@$$GLSET@(NN)) Q:NN=""  D
 .S II=II+1
 .W "<option value="""_NN_""""
 .D
 ..I $G(%ARG("SET")),NN=%ARG("SET") W " selected=""selected""" Q
 ..I $G(FIRSTSET),II=1,'NEWSET W " selected=""selected""" Q
 ..I NEWSET,NN=NEWSET W " selected=""selected"""
 .W " >"_NN_" "_$$H2U^%L1FRM($$NMSET(NN))_"</option>",!
 W "</select>",!
 Q
 ;
 ;
NMSET(NN) Q $P($G(@$$GLSET@(NN)),"\")
 ;
SETNMSET(VL) D GL S $P(@GL,"\")=$$INVH^%L1FRM(VL) Q 1
 ;
QNMAX(STAM) D GL Q $P($G(@GL),"\",2)
 ;
SETQNMAX(VL) D GL S $P(@GL,"\",2)=VL Q 1
 ;
SETNAME(STAM) D GL Q $$H2U^%L1FRM($P($G(@GL),"\"))
 ;
MHSET(SET,PAR) ;
 N A S A=""
 I $$SETKIND=1 D
 .S A=$G(@$$^W4GL("MHSET")@(SET,PAR))
 .I 'A,$G(@$$^W4PRM@("MH2SET")) S A=$J($$MH^W4P(PAR),2,2)
 I $$SETKIND=2!($$SETKIND=3) S A=$J($$MH^W4P(PAR),2,2)
 I A="" Q "&nbsp;"
 Q A
 ;
QNSET(SET,PAR) ;
 N A S A=$G(@$$^W4GL("QNSET")@(SET,PAR))
 I A=0 Q "&nbsp;"
 Q A
 ;
SWAP(CD,DRC) ;
 D CRGL1
 S NST=$$GETPN(CD)
 S NST0=$O(@GL1@(NST),DRC) Q:'NST0
 S CD0=$G(@GL1@(NST0))
 S @GL1@(NST0)=CD
 S @GL1@(NST)=CD0
 S @GL@(CD0)=NST
 S @GL@(CD0,"CUR")=1
 S @GL@(CD)=NST0
 S @GL1@(NST0,"CUR")=1
 Q
 ;
SWAPN(PRM) ;
 N (JB,%ARG,PRM)
 D CRGL1 S NST=""
 D CLEAR
 S NST=+PRM,NST0=$P(PRM,";",2)
 S PR=0 I NST0>NST S PR=1
 G:'NST SWPNE G:'NST0 SWPNE
 S CD0=$G(@GL1@(NST0)) G:'CD0 SWPNE
 S OK=1
 D ADD^%L1GSEQ(GL1,NST+'PR,CD0,OK)
 D DEL^%L1GSEQ(GL1,NST0+PR)
 S @GL1@(NST,"CUR")=1
 S HD=$G(@GL)
 K @GL N CD
 S N="" F  S N=$O(@GL1@(N)) Q:N=""  D
 .S CD=$G(^(N)) Q:'CD
 .S @GL@(CD)=N
 ;
 S @GL@(CD0,"CUR")=1
 S @GL=HD
 Q 1
 ;
SWPNE Q 0
 ;
GETPN(CD) ;
 D GL
 Q +$G(@GL@(CD))
 ;
CLEAR ;
 D GL1 N N S N="" F  S N=$O(@GL1@(N)) Q:N=""  K ^(N,"CUR")
 Q
 ;
CRGL1 ;
 D GL,GL1,GL2 K @GL1,@GL2
 N N,NP,I S I=1,NP=0
 ;
 I $$SETKIND=2!($$SETKIND=3) D  Q
 .S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..S NP=NP+1,@GL1@(NP)=N
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S NP=+$G(^(N))
CC .I $D(@GL2@(NP)) S NP=NP+1 G CC
 .S @GL2@(NP)=N
 ;
 S I=0
 S N="" F  S N=$O(@GL2@(N)) Q:N=""  D
 .N CD S CD=$G(^(N)) Q:CD=""
 .S I=I+1,@GL1@(I)=CD S @GL@(CD)=I
 ;
 K @GL2
 Q
 ;
 ;
UPD(SET,TREE) ;
 N N,N1,N2,NSET
 S N="" F  S N=$O(@$$^W4GL(TREE)@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@$$^W4GL(TREE)@(N,N1)) Q:N1=""  D
 ..I $E(N1)'="A" Q
 ..S NSET=$E(N1,2,7) Q:NSET=""  Q:SET'=NSET
 ..S N2="" F  S N2=$O(@$$^W4GL("P1SETA")@(SET,N2)) Q:N2=""  D
 ...I $D(@$$^W4GL("MHSET")@(SET,N2)) S @$$^W4GL("MHT")@(N,N2)=@$$^W4GL("MHSET")@(SET,N2)
 ...I $D(@$$^W4GL("QNSET")@(SET,N2)) S @$$^W4GL("QNDEF")@(N,N2)=@$$^W4GL("QNSET")@(SET,N2)
 Q
 ;
NEWSET(PRM) ;
 N CD,NM
 S CD=$P(PRM,";")
 S NM=$$INVH^%L1FRM($P(PRM,";",2))
 I 'CD Q -1
 I '$L(NM) Q -2
 I $D(@$$GLSET@(CD)) Q -3
 S @$$GLSET@(CD)=NM
 D PUT^%W1PRM("NEWSET",CD)
 Q 1
 ;
DELSET(PRM) ;
 N CD,NM
 S CD=$P(PRM,";")
 I 'CD Q -1
 K @$$GLSET@(CD)
 Q 1
 ;
GETTMPAI ;
 S TMPAI=$$^W4MAIN("TMPAI") K @TMPAI
 N N S N="" F  S N=$O(@$$^W4GL("P1EZA")@(N)) Q:N=""  I $D(@$$^W4GL("P1EZA")@(N,"A"_SET)) S @TMPAI@(N)=""
 S N="" F  S N=$O(@$$^W4GL("P1EZT")@(N)) Q:N=""  I $D(@$$^W4GL("P1EZT")@(N,"A"_SET)) S @TMPAI@(N)=""
 Q
 ;
GLSET(STAM) ;
 N SETKIND
 S SETKIND=$$SETKIND
 I SETKIND=1 Q $$^W4GL("P1SETA")
 I SETKIND=3 Q $$^W4GL("P1SETM")
 Q $$^W4GL("P1SET")
 ;
SETKIND(STAM) ;
 I $G(%ARG("SETKIND")) Q %ARG("SETKIND")
 I $$GET^%W1PRM("SETKIND") Q $$GET^%W1PRM("SETKIND")
 Q 1
 ;
INIT ;-- IF FIRST
 K MSD D ^%W1ARG
 D CLR
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 Q
 ;
CLR ;
 D KILL^%W1PRM("SET")
 D GL,GL1,GL2
 K @GL,@GL1,@GL2
 D KILL^%W1PRM("NEWSET")
 Q
 ;
CONFLICT(CD,SET) ;
 I $$SETKIND'=1 Q 0
 N N,SETA,NSET,PRT,RES S N="",RES=""
 N P1EZA S P1EZA=$$^W4GL("P1EZA")
 N P1EZT S P1EZT=$$^W4GL("P1EZT")
 ;
 S RES=$$CONFL(P1EZA,CD,SET)
 S RES1=$$CONFL(P1EZT,CD,SET)
 S RES=RES_RES1
 I $E(RES,$L(RES))="~" S RES=$E(RES,1,$L(RES)-1)
 Q RES
 ;
CONFL(P1EZA,CD,SET) ;
 N N,SETA,NSET,RES S N="",RES=CD_"|"
 F  S N=$O(@P1EZA@(N)) Q:N=""  I $D(@P1EZA@(N,"A"_SET)) D
 .S SETA="" F  S SETA=$O(@P1EZA@(N,SETA)) Q:SETA=""  D
 ..S NSET=$E(SETA,2,20) Q:NSET=""
 ..I $D(@$$^W4GL("P1SETA")@(NSET,CD)),NSET'=SET S RES=RES_N_";"_NSET_"~"
 I RES'[";" S RES=""
 I $L(RES)>1 S RES=$E(RES,1,$L(RES)-1)
 Q RES
 ;
WD1() ; 
 I $$^W4TABLET=2 Q "51%" 
 Q "53%"
 ; 
WD2() 
 I $$^W4TABLET=2 Q "9%" 
 Q "7%"
 ; 
WD3()  
 Q "40%" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
