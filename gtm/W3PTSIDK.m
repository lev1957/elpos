W3PTSIDK ; [ 09.03.26 09:30 ] [ 31.12.25 15:39 ] [ 24.12.24 16:30 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3PTSIDK","%ARG=[%ARG")
 ;
 S MAIN=$$MAIN
 ;
 I $D(%ARG("CDMV2AD")) D MVPR2AD(%ARG("CDMV2AD"))
 I $D(%ARG("CDMV2PR")) D MVAD2PR(%ARG("CDMV2PR"))
 I $G(%ARG("SAVE")) D SAVE(%ARG("SAVE"))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 D KOT
 ;
 W $$^W4DVTBFX($S($$1024^W4WDSCR:65,1:80)_"%"),!
 W "<table id=""TblPts"" dir="""_$$^%W1DIR_""" border=""1"" "
  W "cellspacing=""0"" width=""100%"" "
  W "style=""background-color:white;color:black"" "
  W " onmousedown='return false'",!
  W " onclick='return true'",!
 W " >",!
 W "<thead class=""hdfix"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
  W "<th width=""12%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th width=""40%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("NORMALPRICE")_"</th>"
  I '$$EZD D
  .W "<th width=""12%"">"_$$^%W1DICT("ADDITIONPRICE")_"</th>"
  .I '$$GRADD W "<th width=""12%"">"_$$^%W1DICT("QNDEF")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 W "</thead>",!
 ;
 N N,I
 D GL
 ;
 I '$$GRADD,'$$EZD,$G(%ARG("COPYFROM")) D ADD2TMP(%ARG("COPYFROM"),MAIN) G VW
 I $G(%ARG("NEW")) D ADD2TMP(MAIN) Q:$G(%ARG("NOSHOW"))
 ;
 I $G(%ARG("SWAP")) D
 .S PRM=$P(%ARG("SWAP"),";",1,2)
 .S DRC=$P(%ARG("SWAP"),";",3)
 .D SWAP(PRM,DRC) ;
 ;
VW ;
 D SHOWCONT(MAIN)
 ;
 W "</table>",!
 W "</div>",!
 W "</div>",!
 Q
 ;
SHOWCONT(MAIN) ;
 I $G(MAIN)="" Q
 N NP S NP="",I=0 F  S NP=$O(@GL@(MAIN,NP)) Q:NP=""  D
 .N N S N=$P($G(^(NP)),";") Q:N=""
 .W "<tr id=""trpts"_N_""""
 .I $D(@GL@(MAIN,NP,"CUR")) W " style=""background-color:#eaeaea"""
 .I '$D(@GL@(MAIN,NP,"CUR")),$$SHOW^W4PRTVW(N)=0 W " style=""background-color:pink"""
 .W " >" S I=I+1
 .
 .W "<td id=""cd"_N_""" "
 . W " onmousedown=""MouseDown(this,'"_I_"',event)"" "
 . W " onmouseover=""this.style.cursor='pointer';this.style.backgroundcolor='yellow'"" "
 . W " onmouseout=""this.style.backgroundColor='white'"" "
 .W ">&nbsp;"_N_"&nbsp;"
 .W "</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 .
 .W "<td align=""center"">"_$J($$MH^W4P(N),2,2)_" </td>"
 .I '$$EZD D
 ..W "<td align=""center"">"
 .. W "<input type=""text"" size=""6"" maxlength=""7"" "
 .. ;;S MHT=$P($G(@GL@(MAIN,NP)),";",2)
 .. S MHT=$$MHT(MAIN,N)
 .. I MHT="" S MHT=$$MH^W4P(N)
 .. W " id=""mht"_N_""" onKeyUp=""OnChangePrc(this,'"_MAIN_"','"_NP_"','"_N_"')"" "
 .. W " value="""_$J(MHT,2,2)_""" "
 .. W " onClick=""this.select()"" "
 .. W " />"
 ..W "</td>",!
 ..
 ..I '$$GRADD D
 ...W "<td align=""center"">"
 ... W "<input type=""text"" size=""3"" maxlength=""3"" "
 ... N QNDEF S QNDEF=$G(@$$^W4GL("QNDEF")@(MAIN,N))
 ... W " id=""qn"_N_""" onKeyUp=""OnChangeQn(this,'"_MAIN_"','"_NP_"','"_N_"')"" "
 ... W " value="""_QNDEF_""" "
 ... W " onClick=""this.select()"" "
 ... W " />"
 ...W "</td>",!
 .
 .N ID,PROC
 .S ID="chpts"_N
 .S PROC="OnClickTbl('"_N_"','TblPts','trpts','chpts')"
 .D ^W4TDCHBX(ID,PROC)
 .W "</tr>",!
 Q
 ;
 ;
FIRSTGR(STAM) ;
 Q $$^W3FRSTGR
 ;
MAIN(STAM) ;
 N MAIN
 I $G(%ARG("MAIN"))'="" Q %ARG("MAIN")
 S MAIN=$$GETP^%W1PRM("MAIN")
 I MAIN Q MAIN
 S MAIN=$O(@$$^W4GL($$GLOBNAME)@(""))
 D PUT^%W1PRM("MAIN",MAIN)
 Q MAIN
 ;
CHNPRC(PRM) ;
 N GL D GL
 N CDMAIN,NP,CDT,MHT,QNDEF
 S MHT=$P(PRM,";")
 S CDMAIN=$P(PRM,";",2)
 S NP=$P(PRM,";",3)
 S CDT=$P(PRM,";",4)
 S QNDEF=$P(PRM,";",5)
 I $L(CDMAIN),NP,CDT D
 .S $P(@GL@(CDMAIN,NP),";")=CDT
 .S $P(@GL@(CDMAIN,NP),";",2)=MHT
 Q 1
 ;
CHNQN(PRM) ;
 N GL D GL
 N CDMAIN,NP,CDT,MHT,QNDEF
 S QNDEF=$P(PRM,";")
 S CDMAIN=$P(PRM,";",2)
 S NP=$P(PRM,";",3)
 S CDT=$P(PRM,";",4)
 I $L(CDMAIN),NP,CDT D
 .S $P(@GL@(CDMAIN,NP),";")=CDT
 .S $P(@GL@(CDMAIN,NP),";",3)=QNDEF
 Q 1
 ;
SAVE(OLDMAIN) ;
 N (JB,%ARG,OLDMAIN)
 S MUSTADD=1
 S IMBLI=0
 S ADDSFREE=0
 S MAXADD=1
 ;
 ;;S ^AA("W3PTSIDK","OLDMAIN")=OLDMAIN
 ;;S ^AA("W3PTSIDK","GLOLDMAIN")=$G(@$$^W4GL($$GLOBNAME)@(OLDMAIN))
 ;
 I OLDMAIN[";" D
 .S MAXADD=$P(OLDMAIN,";",2)
 .S MUSTADD=$P(OLDMAIN,";",3)
 .S IMBLI=$P(OLDMAIN,";",4)
 .S ADDSFREE=$P(OLDMAIN,";",5)
 .S OLDMAIN=$P(OLDMAIN,";",1)
 ;
 ;;S ^AA("W3PTSIDK","MAXADD")=MAXADD
 ;
 D PUT^%W3DEB("W3PTSIDK-SAVE","OLDMAIN=OLDMAIN")
 Q:$G(OLDMAIN)=""
 ;
 D GL
 N A S A=$G(@$$^W4GL($$GLOBNAME)@(OLDMAIN))
 ;
 D DELMAIN(OLDMAIN) 
 ;
 N NP,CD,MHT
 S NP="" F  S NP=$O(@GL@(OLDMAIN,NP)) Q:NP=""  D
 .N A S A=$G(^(NP))
 .S CD=$P(A,";") Q:CD=""
 .S MHT=$P(A,";",2)
 .S QNDEF=$P(A,";",3)
 .
 .I $$EZD D  Q
 ..S @$$^W4GL($$GLOBNAME)@(OLDMAIN,CD)=""
 ..S @$$^W4GL($$GLOBNAMEI)@(CD)=OLDMAIN
 .
 .S @$$^W4GL($$GLOBNAME)@(OLDMAIN,CD)=NP
 .S @$$^W4GL($$GLOBNAMEI)@(CD,OLDMAIN)=$J(MHT,2,2)
 .I $$GRADD S @$$^W4GL("MHTG")@(OLDMAIN,CD)=$J(MHT,2,2)
 .I '$$GRADD D
 ..S @$$^W4GL("MHT")@(OLDMAIN,CD)=$J(MHT,2,2)
 ..S @$$^W4GL("QNDEF")@(OLDMAIN,CD)=QNDEF
 ;
 I $$EZD G ESAVE
 ;
 ;;S @$$^W4GL($$GLOBNAME)@(OLDMAIN)=$S($D(@GL@(OLDMAIN))#2:@GL@(OLDMAIN),1:A)
 ;
 S $P(@$$^W4GL($$GLOBNAME)@(OLDMAIN),"\")=MAXADD
 S $P(@$$^W4GL($$GLOBNAME)@(OLDMAIN),"\",2)=$S(MUSTADD=0:"-",1:"")
 S $P(@$$^W4GL($$GLOBNAME)@(OLDMAIN),"\",3)=IMBLI
 S $P(@$$^W4GL($$GLOBNAME)@(OLDMAIN),"\",4)=ADDSFREE
 ;
ESAVE S ^[$$^W3MAIN]TMPSV($$^%W1JB)=1
 Q
 ;
 ;
DEL(OLDMAIN) ;
 D PUT^%W3DEB("W3PTSIDK-DEL","OLDMAIN=OLDMAIN")
 Q:$G(OLDMAIN)=""
 D DELMAIN(OLDMAIN)
 D GL K @GL
 Q
 ;
DELMAIN(OLDMAIN) ;
 I $G(OLDMAIN)="" Q
 K @$$^W4GL($$GLOBNAME)@(OLDMAIN)
 I '$$EZD,'$$GRADD K @$$^W4GL("QNDEF")@(OLDMAIN)
 ;
 D
 .N N S N=""
 .I $$EZD D  Q
 ..F  S N=$O(@$$^W4GL($$GLOBNAMEI)@(N)) Q:N=""  I $G(^(N))=OLDMAIN K ^(N)
 .F  S N=$O(@$$^W4GL($$GLOBNAMEI)@(N)) Q:N=""  K ^(N,OLDMAIN)
 Q
 ;
 ;
MVPR2AD(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q
 D PUT^%W3DEB("W3PTSIDK-MVPR2AD","PRM=PRM")
 N MAIN S MAIN=$P(PRM,";") Q:MAIN=""
 N I,CD F I=2:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@$$^W4GL("PAR")@(CD))
 .N LI S LI=$O(@GL@(MAIN,""),-1)+1
 .S @GL@(MAIN,LI)=CD_";"_$J($$MH^W4P(CD),2,2),OK=1
 Q
 ;
MVAD2PR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q
 D PUT^%W3DEB("W3PTSIDK-MVAD2PR","PRM=PRM")
 N MAIN S MAIN=$P(PRM,";") Q:MAIN=""
 N I,CD F I=2:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@$$^W4GL("PAR")@(CD))
 .N N S N="" F  S N=$O(@GL@(MAIN,N)) Q:N=""  I $P($G(^(N)),";")=CD K ^(N)
 .S OK=1
 Q
 ;
GL S GL="^[$$^W3MAIN]TMPADD(JB)"
 Q
 ;
GROUP ;
 W "<select "
 ;
 I FIRSTGR="PTS" D
 .W " id=""grpts"""
 .W " onChange=""NewView("_JB_")"""
 .W " >",!
 .I $$^W4MUCHIT Q
 .W "<option value=""ALL"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 .D PUT^%W1PRM("CDKV","ALL")
 ;
 I FIRSTGR="PRT" D
 .W " id=""grprt"""
 .W " onChange=""ShowPrt("_JB_",'')"""
 .W " >",!
 .I $$^W4MUCHIT Q
 .W "<option value=""ALL"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 ;
 D ^W4ABCKVZ
 N N,NN,II S N="",II=0 F  S N=$O(@$$TMPABC^W4ABCKVZ@(N)) Q:N=""  D
 .S NN=$G(^(N)) Q:NN=""
 .S II=II+1
 .W "<option value="""_NN_""""
 .;;I $G(%ARG("KV"))="",FIRSTGR="PRT",NN=$$^W3FRSTGR W " selected=""selected"""
 .I NN=$$^W3FRSTGR W " selected=""selected"""
 .W " >"_$$^W3SHOWKV(NN)_"</option>",!
 ;
 W "</select>",!
 Q
 ;
OPT ;
 W "<option value="""_NN_""""
 I NN=$$^W3FRSTGR W " selected=""selected"""
 W " >"_$$^W3SHOWKV(NN)_"</option>",!
 Q
 ;
GETOPT ;
 I '$$GRADD D
 .N CDKV S CDKV=$S($G(%ARG("CDKV")):%ARG("CDKV"),1:$$GET^%W1PRM("CDKV")) Q:CDKV=""
 .D GETLIST(JB_";"_CDKV)
 ;
 I $$GRADD D GETLIST(JB)
 Q
 ;
 ;
GETLIST(PRM) ;
 D PUT^%W3DEB("W3PTSIDK-GETLIST","PRM=PRM")
 N I,A S I=0,A=""
 N MAIN S MAIN=$G(%ARG("MAIN"))
 N MAINCHN S MAINCHN=$$GET^%W1PRM("MAINCHN")
 I MAINCHN S MAIN="" D PUT^%W1PRM("MAINCHN",0)
 N JB,CDKV S JB=$P(PRM,";"),CDKV=$P(PRM,";",2)
 I MAIN,'$$GRADD S CDKV=$$SUG^W4P(MAIN)
 I JB="" Q
 ;
 N GLB S GLB=$$^W4GL($$GLOBORIG)
 ;
 I GLB["PARSUG" D
 .D ^W4ABCKVZ
 .S GLB=$$TMPABC^W4ABCKVZ
 ;
 ;
 I $L(SRCH) S CDKV="" ; -- 05/12/21
 N PRT,PRT0 S PRT0="" F  S PRT0=$O(@GLB@(PRT0)) Q:PRT0=""  D
 .S PRT=PRT0
 .I $$GLOBORIG["PARSUG" S PRT=$G(@GLB@(PRT0))
 .;;I CDKV,$$SUG^W4P(PRT)'=CDKV,'$G(%ARG("ADDSONLY")),$G(SRCH)="" Q  ; -- 22/10/24
 .I CDKV,$$SUG^W4P(PRT)'=CDKV,$G(SRCH)="" Q
 .I $$NOSHOW(PRT) Q
 .I $G(%ARG("ADDSONLY")),$D(@$$^W4GL($$GLOBNAME)@(PRT))<10 Q  ; -- 22/10/24
 .I '$$GRADD,'$$EZD,$$^W4EZAT(PRT) Q
 .S NM=$$NM(PRT)
 .I $G(SRCH)'="",'$$^W1SRCH(SRCH,PRT,NM) Q
 .S I=I+1 I I=1,MAIN="" D PUT^%W1PRM("MAIN",PRT)
 .S A="<option value="""_PRT_""""
 .I MAIN'="",MAIN=PRT S A=A_" selected=""selected"""
 .I MAIN="",I=1 S A=A_" selected=""selected""" S MAIN=PRT
 .N NM1 S NM1=$S($$GLOBORIG["PARSUG":$$^W3SHOWKV(PRT),1:PRT_" "_$$H2U^%L1FRM(NM))
 .S A=A_">"_NM1_"</option>"
 .W A,!
 ;
 I MAIN D PUT^%W1PRM("MAIN",MAIN) S %ARG("MAIN")=MAIN
 Q
 ;
PUTCDKV(PRM) ;
 N JB,CDKV S JB=$P(PRM,";"),CDKV=$P(PRM,";",2)
 I JB=""!(CDKV="") Q
 D PUT^%W1PRM("CDKV",CDKV)
 Q
 ;
SWAP(PRM,DRC) ;
 N MAIN,CD
 S MAIN=$P(PRM,";")
 S CD=$P(PRM,";",2)
 I MAIN=""!(CD="") Q
 D GL N NAT,NST0 S NST=""
 D CLEAR
 S NST=$$GETPN(MAIN,CD)
 D PUT^%W3DEB("W3PTSIDK-SWAP","MAIN=MAIN & CD=CD& NST=NST")
 Q:'NST
 N A,A0,NST0
 S A=$G(@GL@(MAIN,NST))
 S NST0=$O(@GL@(MAIN,NST),DRC) I NST0="" Q
 S A0=$G(@GL@(MAIN,NST0))
 S @GL@(MAIN,NST)=A0
 S @GL@(MAIN,NST0)=A
 S @GL@(MAIN,NST0,"CUR")=1
 Q
 ;
SWAPN(PRM) ;
 N (JB,%ARG,PRM)
 ;
 S MAIN=$$GETP^%W1PRM("MAIN") I 'MAIN G SWPNE
 D GL S NST=""
 D CLEAR
 S NST=+PRM,NST0=$P(PRM,";",2)
 S PR=0 I NST0>NST S PR=1
 ;
 G:'NST SWPNE G:'NST0 SWPNE
 S A0=$G(@GL@(MAIN,NST0)) G:A0="" SWPNE
 S OK=1
 N GLM S GLM=$E(GL,1,$L(GL)-1)_","""_MAIN_""")"
 ;
 D ADD^%L1GSEQ(GLM,NST+'PR,A0,OK)
 D DEL^%L1GSEQ(GLM,NST0+PR)
 S @GLM@(NST,"CUR")=1
 Q 1
 ;
SWPNE Q 0
 ;
GETPN(MAIN,CD) ;
 D GL N N,NP S NP=""
 S N="" F  S N=$O(@GL@(MAIN,N)) Q:N=""  I $G(^(N))=CD S NP=N Q
 Q NP
 ;
CLEAR ;
 D GL N K
 K @$$^W4MAIN("VRM") S K=0
 N N S N="" F  S N=$O(@GL@(MAIN,N)) Q:N=""  K ^(N,"CUR") D
 .S K=K+1 M @$$^W4MAIN("VRM")@(K)=@GL@(MAIN,N)
 K @GL@(MAIN)
 M @GL@(MAIN)=@$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRM")
 Q
 ;
GRADD(STAM) ;
 Q +$$GET^%W1PRM("GRADD")
 ;
MHT(MAIN,N) ;
 I $G(N)="" Q ""
 N MHT
 S MHT=$$MH^W4P(N)
 I '$$GRADD,$L($G(MAIN)),$G(@$$^W4GL("MHT")@(MAIN,N))'="" S MHT=$G(^(N))
 I $$GRADD,$L($G(MAIN)),$G(@$$^W4GL("MHTG")@(MAIN,N))'="" S MHT=$G(^(N))
 Q $J(MHT,2,2)
 ;
ADD2TMP(MAIN,TO) ;
 I $G(MAIN)="" Q
 I $G(TO)="" S TO=MAIN
 K ^[$$^W3MAIN]TMPSV($$^%W1JB)
 N GL D GL
 K @GL@(TO)
 N N,NP,MHT S NP=0
 ;
 N GLOBNAME S GLOBNAME=$$GLOBNAME
 S MAX=$G(@$$^W4GL(GLOBNAME)@(MAIN))
 ;
 I TO'=MAIN K @$$^W4GL("MHT")@(TO)
 ;
 S N="" F  S N=$O(@$$^W4GL(GLOBNAME)@(MAIN,N)) Q:N=""  D
 .I '$D(@$$^W4GL("PAR")@(N)) Q
 .I $$NOPAR^W4PRTVW(N) Q
 .S NP=@$$^W4GL(GLOBNAME)@(MAIN,N)
 .I 'NP S NP=$O(@GL@(MAIN,""),-1)+1
 .I $D(@GL@(TO,NP)) S NP=$O(@GL@(TO,""),-1)+1
 .S MHT=$$MHT(MAIN,N)
 .S @GL@(TO,NP)=N_";"_MHT
 .I TO'=MAIN S @$$^W4GL("MHT")@(TO,N)=MHT ; ***
 ;
 S @GL@(TO)=MAX
 Q
 ;
 ;
GLOBNAME(STAM) ;
 I $$EZD Q "W4EZDI"
 I $$GRADD Q "P1EZKI"
 Q "P1EZI"
 ;
GLOBNAMEI(STAM) ;
 I $$EZD Q "W4EZD"
 I $$GRADD Q "P1EZK"
 Q "P1EZ"
 ;
GLOBORIG(STAM) ;
 I $$GRADD Q "PARSUG"
 Q "PAR"
 ;
NOSHOW(PRT) ;
 I $$GLOBORIG="PAR",$G(@$$^W4GL("W3PAR")@(PRT))=0 Q 1
 I $$GLOBORIG="PARSUG",$G(@$$^W4GL("W3SUG")@(PRT))=0 Q 1
 Q 0
 ;
NM(PRT) ;
 N NM I $G(PRT)="" Q ""
 S NM=$$SHEM^W4P(PRT)
 I $$GLOBORIG="PARSUG" S NM=$G(@$$^W4GL("PARSUG")@(PRT))
 Q NM
 ;
CAPTION(STAM) ;
 I $$EZD Q $$^%W1DICT("ITEMSREPORTTREE")
 I $$GRADD Q $$^%W1DICT("ITEMSGROUPADDSTABLE")
 Q $$^%W1DICT("ITEMADDSTABLE")
 ;
SEARCHCAPTION(STAM) ;
 I $$GRADD Q $$^%W1DICT("SEARCHITEMSGROUP")
 Q $$^%W1DICT("SEARCHITEM")
 ;
FIRSTMAIN ;
 N A S A=$O(@$$^W4GL($$GLOBNAME)@(""))
 D PUT^%W1PRM("MAIN",A)
 Q
 ;
MAXADD(MAIN) ;
 N MAX I $G(MAIN)="" Q 99
 D GL
 S MAX=$S($D(@GL@(MAIN))#2:$P(@GL@(MAIN),"\"),1:$P($G(@$$^W4GL($$GLOBNAME)@(MAIN)),"\"))
 ;;S MAX=$TR(MAX,"!^<> ","")_$TR(MAX,"1234567890","")
 I 'MAX S MAX=99
 Q MAX
 ;
ADDSFREE(MAIN) ;
 I $G(MAIN)="" Q ""
 D GL
 S AF=$S($D(@GL@(MAIN))#2:$P(@GL@(MAIN),"\",4),1:$P($G(@$$^W4GL($$GLOBNAME)@(MAIN)),"\",4))
 Q AF
 ;
CHNMAXADD(PRM) ;
 N MAIN S MAIN=$P(PRM,";") Q:MAIN=""
 N MAX S MAX=+$P(PRM,";",2)
 D GL
 S $P(@GL@(MAIN),"\")=MAX
 Q
 ;
MUSTADD(PAR) ;
 I $G(PAR)="" Q 0
 I $P($G(@$$^W4GL($$GLOBNAME)@(PAR)),"\",2)="-" Q 0
 Q 1
 ;
IMBLI(PAR) ;
 I $G(PAR)="" Q 0
 Q +$P($G(@$$^W4GL($$GLOBNAME)@(PAR)),"\",3)
 ;
SELFROM ;
 W $$^%W1DICT("CHOICEITEM2COPY")
 W "&nbsp;"
 W "<select id=""from"" onChange=""ChangeFrom()"">",!
 W "<option value="""" >"_$$^%W1DICT("CHOICEDATA")_"</option>"
 N PRT S PRT="" F  S PRT=$O(@$$^W4GL("PAR")@(PRT)) Q:PRT=""  D
 .I PRT=$G(MAIN) Q
 .I $D(@$$^W4GL("P1EZI")@(PRT))<10 Q
 .S NM=$$NM(PRT)
 .S A="<option value="""_PRT_""""
 .S A=A_">"_PRT_" "_$$H2U^%L1FRM(NM)_"</option>"
 .W A,!
 W "</select>",!
 W "&nbsp;"
 W "<input type=""button"" style=""color:grey"" disabled=""disabled"" id=""showfrom"" onClick=""ShowFrom()"" value="""_$$^%W1DICT("SHOW")_""" />",!
 W "<input type=""button"" style=""color:grey"" disabled=""disabled"" id=""copyfrom"" onClick=""CopyFrom()"" value="""_$$^%W1DICT("COPY")_""" />",!
 Q
 ;
KOT ; 
 W "<table width=""100%"" >"
 W " <tr>"
 W "  <td colspan=""4"" "_$S($$^W4TABLET=2:$$^%W1ALIGN,1:"align=""center"" ")_">"
 W "   <span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$CAPTION_"</span>",!
 W "  </td>"
 W " </tr>",!
 ;
 W " <tr>"
 W "  <td>"
 W "   <select id=""main"" dir="""_$$^%W1DIR_""" onChange=""parent.MainChange('"_JB_"')"" "
  I $G(%ARG("GRMAIN")) W " disabled=""disabled"" "
 W ">",!
  D GETOPT
 W "   </select>",!
 W "  </td>"
 I $$EZD W "</tr></table>" Q
 ;
 I $$^W4TABLET=2!$$1024^W4WDSCR W "</tr><tr>"
 ;
 W "  <td>"
 W "   <span>"_$$^%W1DICT("MAXADD")_"</span>&nbsp;"
 W "    <input type=""text"" dir=""LTR"" id=""maxadd"" value="""_$$MAXADD(MAIN)_""" onBlur=""ChangeMaxAdd()"" onFocus=""this.select()"" size=""3"" maxlength=""3"" >",!
 W "  <td>"
 W " </tr>",!
 ;
 W " <tr>"
  W "<td colspan=""3"">",!
   W "<table width=""100%"">",!
    W "<tr>"
     I $$^W4ELPOS D
     .W "<td>"_$$^%W1DICT("MUSTADD")_" "
     . W "<input type=""checkbox"" id=""mustadd"" "
     .  I $$MUSTADD(MAIN) W " checked=""checked"" "
     . W ">",!
     .W "</td>",!
     D 
     .N WD S WD=25 I $$1024^W4WDSCR S WD=28
     .W "<td width="""_WD_"%"">"
     I $$^W4PIZZA(MAIN) D
     .W $$^%W1DICT("IMBLI")_" "
     .W "  <input type=""checkbox"" id=""imbli"" "
     . I $$IMBLI(MAIN) W " checked=""checked"" "
     .W ">",!
     W "&nbsp;</td>"
     ;
     I $$^W4TABLET=2 W "</tr><tr>"
     ;
     W "<td>"
     W $$^%W1DICT("NUMBERADDSFREE")_" "
     W "<input type=""text"" id=""addsfree"" value="""_$$ADDSFREE(MAIN)_""" onFocus=""this.select()"" size=""2"" maxlength=""2"" >",!
    W "</td>"
   W "</tr></table></td>",!
 W "</tr>",!
 
 I '$$GRADD D
 .W "<tr><td colspan=""2"">" D SELFROM W "</td></tr>",!
 W " </tr>",!
 W "</table>",!
 ;
 ;;W "<br />",!
 ;
 I MAIN="" W "</div>" Q
 ;
 I $$^W4EZAT(MAIN),'$$GRADD D  W "</div>",! Q
 .W "<script>",!
 .W "MsgA(""ITSLUNCH"")",!
 .W "</script>",!
 ;
 I $$^W4TABLET'=2 D 
 .W "<span style=""color:red"">"
 . W $$^%W1DICT("TOMOVEITEMCLICKIT")
 .W "</span>",!
 Q
 ;
EZD(STAM) ; 
 Q +$$GETP^%W1PRM("EZD")
 ;
SHOWADDSONLY(STAM) ;
 Q $$^%W1DICT("SHOWITEMSADDSONLY")
 ;;Q $$^%W1DICT("SHOWEXISTTREEONLY")
 
INIT ; 
 D ^%W1ARG,^W3CSS
 I $G(%ARG("EZD")) D PUT^%W1PRM("EZD",+$G(%ARG("EZD"))) Q 
 D PUT^%W1PRM("GRADD",+$G(%ARG("GRADD")))
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
