W3PRTIDK ; [ 04.11.26 13:41 ] [ 23.03.26 19:20 ] [ 08.02.26 14:54 ] 
 N (JB,%ARG,SRCH)
 I $G(%ARG("NOSHOW")) Q
 I '$D(JB) W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 ;
 I $L($G(SRCH)) D
 .I $E(SRCH,1,2)="&#" D
 ..S SRCH=$$U2H^%L1FRM(SRCH)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 D CRTMPPAR
 D CREX
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""100%"">",!
  W "<tr>"
  ;
  I '$$CSR D
  .W "<td>" 
  .S CHECKDESC=""
  .I $$NOSHOWDESC S CHECKDESC=" checked=""checked"" "
  .W $$^%W1DICT("SHOWITEMSDESCSHORT")_"&nbsp;"
  .W "<input id=""showdescshort"" type=""checkbox"" "_CHECKDESC_" OnChange=""ShowPrt()"" />"
  .W "</td>"
  ;
 W "<td>"
  W $$^%W1DICT("FASTADDITEMS"),$$NBSP^%L1FRM(2)
  W "<input type=""checkbox"" id=""fastadd"" />"
 W "</td>"
 ;
 W "<td>"
  W "<input type=""button"" value="""_$$^%W1DICT("CREATEORUPDATESET")_""" onClick=""CreateSet()"" />"
 W "</td>"
 ;
 W "<td width=""40%"" align=""center"">"
  W "<select id=""showprt"" onChange=""ReView()"">",!
   W "<option value=""1"" "_$S($$SHOWPRT=1:" selected=""selected""",1:"")_">"_$$^%W1DICT("SHOWALLITEMS")_"</option>",!
   W "<option value=""2"" "_$S($$SHOWPRT=2:" selected=""selected""",1:"")_">"_$$^%W1DICT("SHOWOPENITEMSONLY")_"</option>",!
   W "<option value=""3"" "_$S($$SHOWPRT=3:" selected=""selected""",1:"")_">"_$$^%W1DICT("SHOWCLOSEDITEMSONLY")_"</option>",!
  W "</select>",!
 W "</td>"
 ; 
 W "<td align=""center"">"
  D SHOWORD
 W "</td>"
 W "</tr>",!
 W "</table>",!
 W "<br>",!
 ;
 W $$^W4DVTBFX("80%"),!
 ;
 W "<div id=""wrap"" style=""overflow-x:auto"" dir="""_$$^%W1DIR_""">",!
 
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" "
 W "cellspacing=""0"" width=""98%"" style=""font-size:"_$$^W3FSZ(10)_""" >",!
 W "<thead class=""hdfix"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 ;
 W "<th width=""15px"">&nbsp;</th>"
 W "<th width=""80px"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""120px"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th width=""25px"">"_$$^%W1DICT("PRICE")_"</th>"
 W "<th width=""80px"">"_$$^%W1DICT("ITEMDESC")_"</th>"
 ;
 I '$$NOPIC D
 .W "<th width=""80px"">"_$$^%W1DICT("PICTURE")_"</th>"
 ;
 I $$CSR D
 .W "<th width=""70px"">"_$$^%W1DICT("COLOR")_"</th>"
 .W "<th width=""35px"">"_$$^%W1DICT("WEIGHT")_"</th>"
 ;
 I '$$CSR D
 .W "<th width=""120px"">"_$$^%W1DICT("GROUP")_"</th>"
 I $$CSR D
 .W "<th width=""100px"">"_$$^%W1DICT("GROUP")_" / "_$$^%W1DICT("PRINTER")_"</th>"
 W "<th width=""25px"">"_$$^%W1DICT("SHOW")_"</th>"
 W "<th width=""25px"">"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 W "</thead>",!
 ;
 S K="",I=0 F  S K=$O(@$$^W4MAIN("TMPPAR")@(K)) Q:K=""  D
 .S N=$G(^(K)) Q:N=""
 .I $$SHOWPRT=2,'$$SHOW(N) Q
 .I $$SHOWPRT=3,$$SHOW(N) Q
 .S I=I+1
 ;
 I $G(%ARG("CDKV")),'$$^W4VWGR(%ARG("CDKV")),I>$$MAXGR^W4MUCHIT D  Q
 .W "<tr><td colspan=""10"" style=""text-align:center;font-size:"_$$^W3FSZ(18)_";color:red"">"
 . W $$^%W1DICT("TOOMUCHITEMSINGROUP")
 .W "</td></tr></table></div>",!
 ;
 S K="",I=0 F  S K=$O(@$$^W4MAIN("TMPPAR")@(K)) Q:K=""  D
 .S N=$G(^(K)) Q:N=""
 .W "<tr id=""tr"_N_""" "
 . I '$$SHOW(N) W " style=""background-color:pink"" "
 .W ">" S I=I+1
 .I $$SHOWPRT=2,'$$SHOW(N) W "</tr>",! Q
 .I $$SHOWPRT=3,$$SHOW(N) W "</tr>",! Q
 .
 .W "<td align=""center"" "
 . I $$CSR'=2,$D(@$$^W4GL("PLUTOTI")@(N)) D
 .. W " onClick=""InsertRow('"_N_"')"" "
 .W ">"
 .
 .I $$PRTNET D  G TDNAME
 ..W "&nbsp;</td>"
 ..W "<td>"_$$NBSP^%L1FRM(5)_N_"</td>"
 .
 . W "<span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" "
 .  I $$CSR'=2,'$D(@$$^W4GL("PLUTOTI")@(N)) D
 ..  W " onClick=""InsertRow('"_N_"')"" "
 . W ">"
 . W " + "
 . W "</span><br />"
 .
 . I '$D(@$$^W4GL("PLUTOTI")@(N)) D
 .. W "<span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" "
 .. W " onClick=""DeleteRow('"_N_"')"" > - </span>"
 .W "</td>",!
 .
 .W "<td id=""cd"_N_""" "
 .I $$ONEGLPAR^W3PRM D
 .. W " onClick=""ClickPar(this,'"_N_"')"" "
 .. W " style=""cursor:pointer"" "
 .W ">&nbsp;"_N_"&nbsp;"
 .I $$NEWMLY^W3PRM D
 ..D EZM(N)
 .W "</td>",!
 .
TDNAME .W "<td align=""center"">"
 . W $$ITEMNAME(N)
 .W "</td>",!
 .
 .W "<td align=""center"">"
 . W $$INPMH(N)
 . I $$NEWMLY^W3PRM D
 .. W "<br><span id=""foodcost"_N_""" style=""font-size:"_$$^W3FSZ(9)_";color:blue"" >&nbsp;"
 .. I $D(@$$GLEZM^W4EZM@($$^W4PK(N,1)))>9 D
 ...  W $$^%W1DICT("FOODCOST")_" "_$$FOODCOST^W4EZMIDK($$^W4PK(N,1))
 .. W "</span>"
 .W "</td>"
 .
TDDESC .W "<td align=""center"">"
 . N WD S WD=30
 . I $$NOSHOWDESC S WD=16
 . D DESC(N,WD)
 .W "</td>"
 .
 .I '$$NOPIC D
 ..W "<td onClick=""OnChange('"_N_"');Upload('"_N_"',event)"" ><img src="""_$$PIC^W4P(N)
 ..I $D(^[$$^W3MAIN]TMPIMG(JB,N)) W "?stat="_$R(1000)
 ..W """"
 ..W " width=""100"" height=""67"" /></td>"
 .
 .I $$CSR D
 ..W "<td><div id=""itclr"_N_""" onClick=""OnChange('"_N_"');ItemColor(event,'"_N_"')"" "
 ..W " style=""text-align:center;background-color:"_$$BGIT(N,1)_";color:"_$$FGIT(N,1)_";font-weight:bold;width:100%;height:100%;cursor:pointer"""
 ..W ">PREVIEW</div>"
 ..W "</td>"
 ..
 ..W "<td align=""center"">"
 .. W "<input name=""weight"" type=""checkbox"" id=""weight"_N_""" "
 .. I $$MSK^W4P(N) W " checked=""checked"""
 .. W " onClick=""OnChange('"_N_"')"" />"
 ..W "</td>"
 .
 .W "<td align=""center"">" N GRSEL,GRSELPAR
 . S GRSEL=$$SUG^W4P(N),GRSELPAR=""
 . D GROUP
 . I GRSEL,$D(@$$^W4GL("W4TATSUG")@(GRSEL))>9 D
 .. W $$SUBGR(N_";"_GRSEL) 
 . I $$CSR,'$$SUPER^W3PRM W $$PRINTER(N)
 .W "</td>",!
 .
 .N SHOW S SHOW=$$SHOW(N)
 .N CHECKED,DIS S CHECKED=$P(SHOW,";"),DIS=$P(SHOW,";",2)
 .W "<td align=""center"">"
 .W "<input name=""show"" type=""checkbox"" id=""show"_N_""""
 .I CHECKED W " checked=""checked"""
 .I DIS W " disabled=""disabled"" "
 .W " onClick=""OnChangeShow('"_N_"')"" />"
 .W "</td>"
 .
 .W "<td align=""center""><input name=""chn"" id=""chn"_N_""" type=""checkbox"" disabled=""disabled"" /></td>"
 .W "</tr>",!
 W "</table>",!
 W "</div>",! ;; -- wrap
 W "</div>",!
 W "</div>",!
 ;;S ^AA("W3PRTIDK-FIN")=$H
 ;
 I $$KBVRT^W4PRM D ^W4KBABCL
 Q
 ;
 ;
INPMH(N) ;
 N MHIT S MHIT=$P($G(@$$^W4GL("PAR")@(N)),"**",2) I MHIT'["%" S MHIT=$J(MHIT,2,2)
 N MHLMAM S MHLMAM=""
 I '$G(%ARG("LMAM")),$$LMAM^W4PRM S MHLMAM=$J(MHIT*100/(100+$$MAM^W4PRM),2,2)
 I $G(%ARG("LMAM")) D
 .S MHIT=$J(MHIT*100/(100+$$MAM^W4PRM),2,2)
 N ST
 I $$PRTNET S ST=MHIT Q ST
 ;
 S ST=" <input type=""text"" id=""mh"_N_""" size=""7"" maxlength=""14"" "
 S ST=ST_" style=""font-size:"_$$^W3FSZ(10)_" """
 S ST=ST_" value="""_$G(MHIT)_""" onKeyUp=""OnChange('"_N_"')"" "
 S ST=ST_" onChange=""OnChange('"_N_"')"" onFocus=""this.select()"" />"
 I MHLMAM'="" S ST=ST_"<br><span style=""color:grey"">"_MHLMAM_"</span>"
 Q ST
 ;
 ;
GROUP ;
 I $$PRTNET,$G(N) D  Q
 .W "<span style=""font-weight:bold"">"_$$H2U^%L1FRM($$SUG1^W4P(N))_"</span>"
 ;
 W "<select "
 I '$D(GRSEL)!$D(GRSEL("CDKV")) D
 .W " id=""arrgrid"" "
 .W " onChange="""_$S($G(N):"OnChange('"_N_"');",1:"")_"ChangeGroup(this)"""
 ;
 I $D(GRSEL),'$D(GRSEL("CDKV")),$D(N) D
 .W " id=""gr"_N_""" onChange=""OnChangeGr('"_N_"')"""
 W " >"
 D  ; I '$$^W4MUCHIT D
 .W "<option value=""ALL"" "
 .I $G(%ARG("CDKV"))="ALL" W " selected=""selected"" "
 .W ">"_$$^%W1DICT("ALLGROUPS")_"</option>"
 ;
 I '$$SUPER^W3PRM D
 .W "<option value=""NO"" "
 .I $G(%ARG("CDKV"))="NO" W " selected=""selected"" "
 .W ">"_$$^%W1DICT("NOGROUP")_"</option>"
 ;
 N PRM
 S PRM=$S($G(%ARG("ABCKV")):"A",1:"N")
 D ^W4SHOWKV(PRM,"VWKV^W3PRTIDK("""_PRM_""")")
 W "</select>"
 ;
 Q
 ;
 ;
VWKV(PRM) ;
 ;;I $$SUPER^W3PRM,'$$^W4VWGR(NN) Q  ; -- 02/12/21 --> COMMENT
 S II=II+1
 W "<option value="""_NN_""""
 I '$D(GRSEL),$D(FIRSTGR),II=1 W " selected=""selected"""
 I $G(GRSEL),NN=GRSEL W " selected=""selected"""
 W " >"_$S(PRM="N":NN_" ",1:"")_$$^W3SHOWKV(NN)_"</option>"
 Q
 ;
SUBGR(PRM) ;
 N PAR,GR
 S PAR=$P(PRM,";")
 S GR=$P(PRM,";",2)
 Q:$G(GR)="" ""
 Q:$G(PAR)="" ""
 ;
 N ST S ST="<br><select id=""subgr"_PAR_""" onChange=""OnChange('"_PAR_"')"" > "
 ;
 S ST=ST_"<option value=""0"" >"_$$^%W1DICT("CHOICESUBGR")_"</option>"
 N NN S NN="" F  S NN=$O(@$$^W4GL("W4TATSUG")@(GR,NN)) Q:NN=""  D
 .N A S A=$G(^(NN))
 .S ST=ST_"<option value="""_NN_""" "
 .I NN=$$TATSUG^W4P(PAR) S ST=ST_" selected=""selected"" "
 .S ST=ST_">"_$$H2U^%L1FRM(A)_"</option>"
 S ST=ST_"</select>"
 ;
 Q ST
 ;
 ;
SELSORT ;
 W "<select id=""sort"" onChange=""ChangeSort()"" >"
  W "<option value=""0"" "_$$OPTSORT(0)_" >"_$$^%W1DICT("SORTPERITEMCODE")_"</option>",!
  W "<option value=""1"" "_$$OPTSORT(1)_" >"_$$^%W1DICT("SORTPERITEMORDERING")_"</option>",!
  W "<option value=""2"" "_$$OPTSORT(2)_" >"_$$^%W1DICT("SORTPERABC")_"</option>",!
 W "</select>",!
 Q
 ;
OPTSORT(SORT)
 I $G(%ARG("SORT"))=SORT Q " selected=""selected"" "
 Q ""
 ;
SRCH(SRCH,PAR) ;
 Q $$^W1SRCH(SRCH,PAR)
 ;
FIRSTGR(STAM) ;
 Q $$^W3FRSTGR
 ;
EXIST(GR,PAR)
 N PARSID S PARSID=$$^W4GL("P1PARSID")
 N EX,N S EX=0
 S N="" F  S N=$O(@PARSID@(GR,N)) Q:N=""  D  Q:EX
 .I $G(^(N))=PAR S EX=1
 Q EX
 ;
SAVE(PRM) ;
 N CD,NM,NML,MH,DESC,GR,SHOW,CLR,WEIGHT,CHN,PRINTER,EZM
 D PUT^%W3DEB("W3PRTIDK-SAVE","PRM=PRM")
 ;;W PRM,!
 S PRM=$$CLEAR^%L1FRM(PRM)
 S CD=$P(PRM,"~") I CD=0 Q 0
 I 'CD,'$$^W4LKH Q 0
 S CD=$$FUNC^%UCASE(CD)
 ;
 I $D(^[$$^W3MAIN]TMPDEL(JB,CD)) D  Q 1
 .K @$$^W4GL("W3PAR")@(CD)
 .K @$$^W4GL("L1TIP")@("MTK",CD)
 .K ^[$$^W3MAIN]TMPDEL(JB,CD)
 .D ^W3DEL(CD)
 .K @$$^W4GL("PAR")@(CD)
 ;
 S NML=""
 S NM=$$CNWEB^%L1FRM($P(PRM,"~",2))
 I NM["^^" S NML=$P(NM,"^^",2),NM=$P(NM,"^^")
 S NM=$TR(NM,"\*","/X")
 S MH=$P(PRM,"~",3)
 ;;D SVPRE^P1PARI(CD,MH)
 S DESC=$$CNWEB^%L1FRM($P(PRM,"~",4))
 S GR=$P(PRM,"~",5)
 S SUBGR=$P(PRM,"~",6)
 S CLR=$P(PRM,"~",7)
 S WEIGHT=$P(PRM,"~",8)
 S SHOW=$P(PRM,"~",9)
 S PRINTER=$P(PRM,"~",11)
 S EZM=$P(PRM,"~",12)
 ;
 S NM=$S($$^%W1DIR="RTL":$$INVH^%L1FRM(NM),1:NM)
 ;
 ;;I '$$ONEGLPAR^W4MLPRT D
 D
 .S $P(@$$^W4GL("PAR")@(CD),"**")=NM
 .S $P(@$$^W4GL("PAR")@(CD),"**",2)=$S(MH["%":MH,1:$J(MH,2,2))
 ;
 S $P(@$$^W4GL("PAR")@(CD),"**",3)=WEIGHT
 S $P(@$$^W4GL("PAR")@(CD),"**",5)=GR
 S $P(@$$^W4GL("PAR")@(CD),"**",15)=SUBGR
 ;;D SVPOST^P1PARI(CD)
 ;
 S $P(@$$^W4GL("PAR")@(CD),"**",11)=$$SPA^%L1FRM($$FUNC^%UCASE(PRINTER))
 S $P(@$$^W4GL("PAR")@(CD),"**",12)=$$SPA^%L1FRM(CLR)
 S $P(@$$^W4GL("PAR")@(CD),"**",14)=$$SPA^%L1FRM($$FUNC^%UCASE(NML))
 ;
 S @$$^W4GL("W3PAR")@(CD)=+SHOW
 I SHOW K @$$^W4GL("PRTNO")@(CD)
 ;
 I $$ONEGLPAR^W4MLPRT D ^W4SETNMH(CD,NM,MH)
 I EZM D ^W4EZM11(CD,NM,MH)
 ;
 I DESC["==",DESC'[" == ",DESC'?.P S DESC=$$RPL^%L1FRM(DESC,"=="," == ")
 I DESC'[" == " D
 .S DESC=$S($$^%W1DIR="RTL":$$INVH^%L1FRM(DESC),1:DESC)
 I DESC[" == " D
 .S DESC=$P(DESC," == ")_" == "_$$INVH^%L1FRM($P(DESC," == ",2))
 ;
 I $G(GR),$G(CD) D
 .N PARSID S PARSID=$$^W4GL("P1PARSID")
 .I '$$EXIST(GR,CD) D
 ..S @PARSID@(GR,$O(@PARSID@(GR,99999),-1)+1)=CD
 ;
 K @$$^W4GL("L1TIP")@("MTK",CD)
 S @$$^W4GL("L1TIP")@("MTK",CD)=NM
 S @$$^W4GL("L1TIP")@("MTK",CD,1)=DESC
 ;
 S CHN=$P(PRM,"~",10)
 I CHN D
 .N MSD S MSD=$$GET^%W1PRM("MSD")
 .I $$MSL(MSD) D
 ..D PUT^%W1PRM("MSD",MSD)
 ..I $$TRNPICP^W3TRM(MSD,CD)
 Q 1
 ;
 ;
SAVEND(MSD) K ^[$$^W3MAIN]TMPLAST(JB)
 N GLPAR S GLPAR=$$^W4GL("PAR")
 N GR,SUBGR,A
 ;
 N N S N="" F  S N=$O(@GLPAR@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S GR=$P(A,"**",5)
 .S SUBGR=$P(A,"**",15)
 .I GR="" S $P(@GLPAR@(N),"**",15)="" Q
 .I GR,SUBGR,'$D(@$$^W4GL("W4TATSUG")@(GR,SUBGR)) S $P(@GLPAR@(N),"**",15)=""
 .
 .I $$DELIS^W4PRM,GR=2,$D(@$$^W4GL("MHT")@(N)) D  ;-- PRITIM MEYUHADIM
 ..N N2
 ..S N2="" F  S N2=$O(@$$^W4GL("MHT")@(N,N2)) Q:N2=""  I N2 D
 ...S @$$^W4GL("MHT")@(N,N2)=$P(@GLPAR@(N2),"**",2)
 ...S @$$^W4GL("MHSET")@(N,N2)=@$$^W4GL("MHT")@(N,N2)
 ;
 K ^[$$^W3MAIN]TMPDEL(JB)
 Q:'$G(MSD)
 D PUT^%W3DEB("W3PRTIDK-SAVEND","MSD=MSD")
 ;
 I $$MSL(MSD) D
 .D PUT^%W1PRM("MSD",MSD)
 .J SEND^W3TRM(JB)
 ;
 I $G(@$$^W4PRM@("BOLET")) D
 .D ^W4PARMSK
 Q
 ;
MSL(MSD) ;
 I '$G(@$$^W4PRM@("IT2WEB")) Q 0
 Q $$GETREST^W3TRM(MSD)
 ;
DELROW(CD) ;
 Q:'$G(JB)
 I $D(^[$$^W3MAIN]TMPDEL(JB,CD)) K ^(CD) Q
 S ^[$$^W3MAIN]TMPDEL(JB,CD)=$G(@$$^W4GL("PAR")@(CD))
 Q
 ;
 ;
NEWCOD(KV) ;
 N I,A S A=""
 I $$^W4MM,$G(KV) D  Q A
 .N NEWCD
 .F I=1:1:9999 D  Q:$L(A)
 ..S NEWCD=$P(KV,"-")_"-"_$TR($J(I,4)," ",0)
 ..I '$D(@$$^W4GL("PAR")@(NEWCD)) D
 ...N OK S OK=1
 ...N K
 ...F K=1:1:9999 I $G(@$$^W4MAIN("TMPPAR")@(K))=NEWCD S OK=0 Q
 ...I OK S A=NEWCD
 ;
 N LCD S LCD=$O(@$$^W4GL("PAR")@(99999999),-1)
 N A S A=$$^W4CDSUPR(LCD+1)
 I $G(KV) D
 .N N S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 ..I $$SUG^W3P(N)=KV S LCD=N
 ;
 I LCD D
 .I '$D(@$$^W4GL("PAR")@($$^W4CDSUPR(LCD+1))) S A=$$^W4CDSUPR(LCD+1) Q
 .N J F J=1:1 Q:'$D(@$$^W4GL("PAR")@($$^W4CDSUPR(LCD+J)))
 .S A=$$^W4CDSUPR(LCD+J)
 ;
 I A'>$G(^[$$^W3MAIN]TMPLAST(JB)) D
 .S A=^[$$^W3MAIN]TMPLAST(JB)+1
 .S A=$$^W4CDSUPR(A)
 S ^[$$^W3MAIN]TMPLAST(JB)=A
 Q A
 ;
 ;
UPLEND ;
 N UE,I S UE=0
 F I=1:1:30 S UE=$$GET^%W1PRM("UE") Q:UE  H 1
 Q
 ;
CRTMPPAR ;
 N N,I,K,KV
 S KV=$G(%ARG("CDKV"))
 S K=0
 N TMPPRT S TMPPRT=$$^W4MAIN("TMPPRT")
 ;
 K @TMPPRT
 M @TMPPRT=@$$^W4GL("PAR")
 ;
 K @$$^W4MAIN("TMPPAR")
 ;
 I $G(%ARG("SORT"))=2!$$SUPER^W3PRM D  G ENDPRT
 .N W4ABC S W4ABC("GL")="TMPPRT"
 .D ^W4ABCKVZ
 .S N="",I=0 F  S N=$O(@$$^W4MAIN("TMPABC")@(N)) Q:N=""  D
 ..N CD S CD=$G(^(N)) Q:CD=""
 ..D SETTMPPAR(CD)
 ;
 I '$G(%ARG("SORT"))!($D(@$$^W4GL("P1PARSID"))<9)!'KV D  Q
 .S N="",I=0 F  S N=$O(@TMPPRT@(N)) Q:N=""  D SETTMPPAR(N)
 ;
 D
 .N NP,MMM,K
 .S NP="",K=0 F  S NP=$O(@$$^W4GL("P1PARSID")@(KV,NP)) Q:NP=""  D
 ..S PAR=$G(^(NP)) Q:PAR=""
 ..D SETTMPPAR(PAR)
 ..S MMM(PAR)=""
 .S N="",I=0 F  S N=$O(@TMPPRT@(N)) Q:N=""  I '$D(MMM(N)) D SETTMPPAR(N)
 ;
ENDPRT K @TMPPRT
 Q
 ;
 ;
SETTMPPAR(PAR) ;
 N SUG S SUG=$$SUG^W4P(PAR)
 I KV,KV'=SUG,'$L($G(SRCH)) Q
 I KV="NO",SUG'?.P,SUG'="NO",SUG'="ALL" Q
 I $L($G(SRCH)),'$$SRCH(SRCH,PAR) Q
 S K=K+1
 S @$$^W4MAIN("TMPPAR")@(K)=PAR
 Q
 ;
BGIT(N,DFLT) ;
 Q $$BGIT^W4P(N,DFLT)
 ;
FGIT(N,DFLT) ;
 Q $$FGIT^W4P(N,$G(DFLT))
 ;
NOPIC(STAM) ;
 Q $G(%ARG("NOPICTURES"))
 ;
CSR(STAM) ;
 Q $G(%ARG("CSR"))
 ;
NOSHOWDESC(STAM) ;
 I $$CSR Q 1
 Q +$G(%ARG("NOSHOWDESC"))
 ;
ITEMNAME(PAR) ;
 N ST,SZNM,SZNM1 S SZNM=50 I $$1024^W4WDSCR S SZNM=30
 S ST="<table dir="""_$$^%W1DIR_""" align=""center"">"
 ;
 I $$PRTNET D  Q ST
 .S ST=ST_"<tr><td style=""font-weight:bold"">"_$$H2U^%L1FRM($$SHEM^W4P(PAR))_"</td></tr>"
 .
 .I $$SHEML^W4PRM!'$$NOPCLOAZ^W4PRM!$$HSBENG^W4PRM D
 ..S ST=ST_"<tr><td>"
 .. S ST=ST_$$^%W1DICT("ENGLISHNAME")
 ..S ST=ST_"</td></tr>"
 ..S ST=ST_"<tr><td>"
 .. S ST=ST_$$H2U^%L1FRM($$SHEML^W4P(PAR))
 ..S ST=ST_"</td></tr>"
 .S ST=ST_"</table>"
 ;
 S SZNM1=SZNM I $$^W4MYDVN=1 S SZNM1=SZNM-5
 S ST=ST_"<tr><td><input id=""name"_PAR_""" type=""text"" size="""_SZNM1_""" "
 S ST=ST_" maxlength="""_SZNM_""" "
 S ST=ST_" style=""font-weight:bold"" "
 S ST=ST_" value="""_$$H2U^%L1FRM($$SHEM^W4P(PAR))_""" "
 S ST=ST_" onChange=""OnChange('"_PAR_"')"" onKeyUp=""OnChange('"_PAR_"')"" />"
 I $$TELEPHONE^W4PRM,$G(@$$^W4GL("W4MSDPRT")@(PAR)) D
 .N MSDPRT S MSDPRT=^(PAR) Q:'MSDPRT
 .S ST=ST_"<br><span style=""color:red"">"_MSDPRT_" "_$$H2U^%L1FRM($$MSD^W3R(MSDPRT))_"</span>"
 S ST=ST_"</td></tr>"
 ;
 I $$SHEML^W4PRM!'$$NOPCLOAZ^W4PRM!$$HSBENG^W4PRM D
  .S ST=ST_"<tr><td >"
  . S ST=ST_$$^%W1DICT("ENGLISHNAME")
  .S ST=ST_"</td></tr>"
  .
  .S ST=ST_"<tr><td>"
  .S ST=ST_" <input id=""engname"_PAR_""" type=""text"" dir=""LTR"" "
  .S ST=ST_"  size="""_SZNM_""" maxlength="""_SZNM_""" "
  .S ST=ST_"  value="""_$$H2U^%L1FRM($$SHEML^W4P(PAR))_""" "
  .S ST=ST_"  onChange=""OnChange('"_PAR_"')"" "
  .S ST=ST_" onKeyUp=""OnChange('"_PAR_"')"" />"
  .S ST=ST_"</td></tr>"
 ;
 I '$$SUPER^W3PRM S ST=ST_"<tr><td>"_$$^W4PARLNK(PAR)_"</td></tr>"
 D
 .N SUG S SUG=$$SUG^W4P(PAR) Q:'SUG
 .N GL S GL=$$^W4GL("P1EZKI")
 .I $D(@GL@(SUG))>9 D
 ..S ST=ST_"<tr><td><button "_$$^W4TOUCH_"=""ClickGrAdd('"_SUG_"')"">"_$$^%W1DICT("ADDS2GROUP",SUG)_"</button></td></tr>"
 S ST=ST_"</table>"
 Q ST
 ;
 ;
DESC(N,WD) ;
 I $$DESCENG^W4PRM D  Q
 .W "<textarea id=""desc"_N_""" rows=""2"" cols="""_WD_""" "
 .W "style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_""" "
 .W "onChange=""OnChange('"_N_"')"" onKeyUp=""OnChange('"_N_"')"" >"
 .W $$DESC^W4P(N,"H")_"</textarea>"
 .W "<br>"_$$^%W1DICT("ENGLISH")_"<br>"
 .W "<textarea id=""desceng"_N_""" rows=""2"" cols="""_WD_""" "
 .W "style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_""" "
 .W "onChange=""OnChange('"_N_"')"" onKeyUp=""OnChange('"_N_"')"" >"
 .W $$DESC^W4P(N,"E")_"</textarea>"
 ;
 W "<textarea id=""desc"_N_""" rows=""3"" cols="""_WD_""" "
 W "style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_""" "
 W "onChange=""OnChange('"_N_"')"" onKeyUp=""OnChange('"_N_"')"" >"
 W $$DESC^W4P(N,"A")_"</textarea>"
 Q
 ;
 ;
PRINTER(PAR) ;
 N PRINT S PRINT=$$PRINT^W4P(PAR)
 S:PRINT=""&'$D(@$$^W4GL("PAR")@(PAR)) PRINT="G"
 ;
 N ST S ST="<br>"_$$^%W1DICT("PRINTER")
 I PAR,PRINT="G" D
 .N PRINTG S PRINTG=$$PRINTG^W3PRMDP(PAR) Q:PRINTG=""
 .S ST=ST_" <span dir=""LTR"" style=""color:grey""> [ "_PRINTG_" ]</span>"
 S ST=ST_"<br><input type=""text"" size=""25"" dir=""LTR"" "
 S ST=ST_"id=""printer"_PAR_""" "
 S ST=ST_" onChange=""OnChange('"_PAR_"')"" "
 S ST=ST_" onMouseOver=""ShowPrinters(this,event)"" "
 S ST=ST_" onMouseOut=""ClosePrinters()"" "
 S ST=ST_"value="""_PRINT_""" />"
 Q ST
 ;
 ;
CHKCD(PRM) ;
 N CD S CD=$P(PRM,";")
 N CDFROM S CDFROM=$P(PRM,";",2)
 N D S D=$D(@$$^W4GL("PAR")@(CD))
 I D Q D
 ;
 I CD>$G(^[$$^W3MAIN]TMPLAST(JB)) S ^(JB)=CD
 ;
 I $G(CDFROM) D COPY(CDFROM,CD)
 ;
 Q 0
 ;
 ;
COPY(CDFROM,CD) ;
 I $G(CDFROM)=""!($G(CD)="") Q
 I '$D(@$$^W4GL("PAR")@(CDFROM)) Q
 I $D(@$$^W4GL("PAR")@(CD)) Q
 ;
 M @$$^W4GL("PAR")@(CD)=@$$^W4GL("PAR")@(CDFROM)
 ;
 D COPYLINK(CDFROM,CD)
 ;
 I $D(@$$^W4GL("L1TIP")@("MTK",CDFROM)) D
 .M @$$^W4GL("L1TIP")@("MTK",CD)=@$$^W4GL("L1TIP")@("MTK",CDFROM)
 ;
 S ^[$$^W3MAIN]TMPLAST(JB,"COPY",CD)=CDFROM
 Q
 ;
 ;
COPYLINK(CDFROM,CD) ;
 I $G(CDFROM)=""!($G(CD)="") Q
 ;
 I '$D(@$$^W4GL("P1EZA")@(CD)),$D(@$$^W4GL("P1EZA")@(CDFROM)) D
 .M @$$^W4GL("P1EZA")@(CD)=@$$^W4GL("P1EZA")@(CDFROM)
 ;
 I '$D(@$$^W4GL("P1EZT")@(CD)),$D(@$$^W4GL("P1EZT")@(CDFROM)) D
 .M @$$^W4GL("P1EZT")@(CD)=@$$^W4GL("P1EZT")@(CDFROM)
 I '$D(@$$^W4GL("P1EZR")@(CD)),$D(@$$^W4GL("P1EZR")@(CDFROM)) D
 .M @$$^W4GL("P1EZR")@(CD)=@$$^W4GL("P1EZR")@(CDFROM)
 ;
 I '$D(@$$^W4GL("P1EZI")@(CD)),$D(@$$^W4GL("P1EZI")@(CDFROM)) D
 .M @$$^W4GL("P1EZI")@(CD)=@$$^W4GL("P1EZI")@(CDFROM)
 .N N S N="" F  S N=$O(@$$^W4GL("P1EZI")@(CD,N)) Q:N=""  D
 ..S @$$^W4GL("P1EZ")@(N,CD)=$G(@$$^W4GL("P1EZ")@(N,CDFROM))
 ;
 I '$D(@$$^W4GL("P1EZ")@(CD)),$D(@$$^W4GL("P1EZ")@(CDFROM)) D
 .M @$$^W4GL("P1EZ")@(CD)=@$$^W4GL("P1EZ")@(CDFROM)
 .N N S N="" F  S N=$O(@$$^W4GL("P1EZ")@(CD,N)) Q:N=""  D
 ..S @$$^W4GL("P1EZI")@(N,CD)=$G(@$$^W4GL("P1EZI")@(N,CDFROM))
 ;
 I '$D(@$$^W4GL("P1EZH")@(CD)),$D(@$$^W4GL("P1EZH")@(CDFROM)) D
 .M @$$^W4GL("P1EZH")@(CD)=@$$^W4GL("P1EZH")@(CDFROM)
 ;
 Q
 ;
 ;
KILLCOPY ;
 N CD S CD="" F  S CD=$O(^[$$^W3MAIN]TMPLAST(JB,"COPY",CD)) Q:CD=""  D
 .D ^W3DEL(CD)
 ;
 K ^[$$^W3MAIN]TMPLAST(JB,"COPY")
 Q
 ;
SHOW(N) ;
 Q $$^W4PRTVW(N)
 ;
SVGRMDP(PRM) ;
 N GRMDP,KV
 S KV=$P(PRM,";")
 S GRMDP=$P(PRM,";",2,10)
 I KV D PUTGRMDP^W3PRMDP(KV,GRMDP)
 Q 1
 ;
SHOWPRT(STAM) ;
 I $G(%ARG("SHOWPRT"))="" Q 2
 Q $G(%ARG("SHOWPRT"))
 ;
EZM(N)  ;
 N EZM S EZM=$$GLEZM^W4EZM
 I '$D(@EZM@("K"_N)),'$$ONEGLPAR^W3PRM D  Q
 .W "<br>"
 .W "<span style=""color:blue;font-size:"_$$^W3FSZ(9)_""">"
 .W $$^%W1DICT("TREE11")_"</span>&nbsp;"
 .W "<input type=""checkbox"" id=""ezm"_N_""" "
 .W " onChange=""OnChange('"_N_"')"" onClick=""Tree11('"_N_"')"" />"
 .W "<br>",!
 .W "<div id=""divtree"_N_""">"
 .D ^W4BUTTON("newtree"_N,$$^%W1DICT("CREATEITTREE"),"CreateTree('"_N_"')","color:blue")
 .W "</div>",!
 ;
 W "<div id=""divtree"_N_""" >"
  W "<br>&nbsp;",!
  D ^W4BUTTON("showtree"_N,$$^%W1DICT($S($$ONEGLPAR^W3PRM:"SHOWITEMCARD",1:"SHOWITTREE")),"ShowTree('"_N_"')","color:blue")
 W "</div>",!
 Q  
 ;
SIDPRT ; 
 D ^W4BUTTON("sidprt",$$^%W1DICT("CHANGEITEMSORDER"),"OpenItemsOrderTable('"_$G(%ARG("CDKV"))_"')","background-color:#eaeaea")
 Q
 ;
SHOWORD ; 
 W $$^%W1DICT("ORDERNUMBER")_" " 
 W "<input type=""text"" id=""ord"" size=""6"" /> "
 W "<input type=""button"" value="""_$$^%W1DICT("SHOW")_""" onClick=""ShowOrd()""/>"
 Q
 ;
PRTNET(STAM) ; 
 I $$PRTNET^W4PRM Q 1
 Q 0 
 ;
 ;
CREX ; 
 N K,I,N,SUG,SUG1
 N TMPEX S TMPEX=$$^W4MAIN("TMPPAREX") K @TMPEX
 ;
 S K="",I=0 F  S K=$O(@$$^W4MAIN("TMPPAR")@(K)) Q:K=""  D
 .S N=$G(^(K)) Q:N=""
 .I $$SHOWPRT=2,'$$SHOW(N) Q
 .I $$SHOWPRT=3,$$SHOW(N) Q
 .S SUG=+$$SUG^W4P(N)
 .S SUG1=$$SUG1^W4P(N)
 .S I=I+1
 .S @TMPEX@(SUG,N)=SUG_"*"_$$RKV(SUG1)_"*"_N_"*"_$$RKV($$SHEM^W4P(N))_"*"_$$MH^W4P(N)_"*"_$$MSK^W4P(N)
 ;
 N TMPOUT S TMPOUT=$$^%W1GLPRM K @TMPOUT
 N A,A1 S A="liwy*xign*hixt my*hixt cew*dveaw my*dveaw 'qn",A1=""
 N J F J=$L(A,"*"):-1:1 S A1=A1_$P(A,"*",J)_"*"
 S @TMPOUT@("GLOUT",1)=$E(A1,1,$L(A1)-1)
 ;
 S I=1
 S SUG="" F  S SUG=$O(@TMPEX@(SUG)) Q:SUG=""  D
 .S N="" F  S N=$O(@TMPEX@(SUG,N)) Q:N=""  D
 ..S I=I+1
 ..S @TMPOUT@("GLOUT",I)=$G(@TMPEX@(SUG,N))
 ;
 S %W1PCEX("NOHD")=""
 S %W1PCEX("NOHD1")=""
 D DIVEXC^%W1PC1("W3PRT","%W1PCEX")
 Q
 ;
RKV(VL) ; 
 S VL=$TR(VL,","," ") 
 Q VL 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

