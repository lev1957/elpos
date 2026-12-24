W3PHRIDK ; [ 05.08.23 07:17 ] [ 03.08.23 05:54 ] [ 02.08.23 15:51 ] 
 N (JB,%ARG,SRCH)
 I '$G(JB) W " JB number is not defined ! " Q
 S SRCH=$$CNWEB^%L1FRM($G(SRCH))
 D PUT^%W3DEB("W3PHRIDK","%ARG=[%ARG")
 ;
 D GLCMN,GLEZH
 ;
 I $$GET^%W1PRM("MAINCHN") S %ARG("MAIN")=""
 ;
 I $D(%ARG("MAIN")) D PUT^%W1PRM("MAIN",%ARG("MAIN"))
 ;
 I $D(%ARG("CDMV2HR")) D MVCM2HR(%ARG("CDMV2HR"))
 I $D(%ARG("CDMV2CM")) D MVHR2CM(%ARG("CDMV2CM"))
 I $G(%ARG("SAVE")) D SAVE(%ARG("SAVE"))
 ;
 W "<div align=""center"" >",!
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$CAPTION_"</span>",!
 ;;W "<br /><br />",!
 ;
 S MAIN=$$MAIN
 W "<table dir="""_$$^%W1DIR_""" width=""100%"" >"
 W " <tr>"
 W "  <td>"
 W "   <select id=""main"" dir="""_$$^%W1DIR_""" onChange=""parent.MainChange('"_JB_"')"">",!
        D GETOPT
 W "   </select>",!
 W "  </td>"
 ;
 I $$^W4TABLET=2 W "</tr><tr>",!
 ;
 W "  <td "
 I $$^W4TABLET=2 W " align=""center"" "
 W ">"
 W " "_$$^%W1DICT("SHOWCHOICE")
 S MAIN=$$MAIN
 S CHECKED=""
 I $G(MAIN),$$MUST(MAIN) S CHECKED="checked=""checked"" "
 W "   <input id=""must"" type=""checkbox"" "_CHECKED_" />"
 W "  </td>"
 W " </tr>"
 W "</table>",! 
 ;
 Q:'MAIN
 ;
 W "<br /><br />",!
 ;
 W $$^W4DVTBFX("80%")
 W "<table id=""TblPhr"" dir="""_$$^%W1DIR_""" border=""1"" "
  W " onmousedown='return false'",!
  W " onclick='return true'",!
  W " cellspacing=""0"" width=""100%"" "
  W " style=""background-color:white;color:black"" "
 W ">",!
 W "<thead class=""hdfix"">",!
  W " <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
  W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W "  >"
 W "  <th width=""15%"">"_$$^%W1DICT("CMNTCODE")_"</th>"
 W "  <th width=""40%"">"_$$^%W1DICT("CMNTNAME")_"</th>"
 W "  <th width=""15%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "  <th width=""15%"">"_$$^%W1DICT("MOVE")_"</th>"
 W " </tr>",!
 W "</thead>",!
 ;
 N N,I
 D GL
 I $G(%ARG("NEW")) D GETTMP(MAIN)
 ;
 I $G(%ARG("SWAP")) D
 .S PRM=$P(%ARG("SWAP"),";",1,2)
 .S DRC=$P(%ARG("SWAP"),";",3)
 .D SWAP(PRM,DRC) ;
 ;
 N NP S NP="",I=0 F  S NP=$O(@GL@(MAIN,NP)) Q:NP=""  D
 .N N S N=$G(^(NP)) Q:N=""
 .W "<tr id=""trphr"_N_""""
 .I $D(@GL@(MAIN,NP,"CUR")) W " style=""background-color:#eaeaea"""
 .W " >" S I=I+1
 .
 .W "<td id=""cd"_N_""" "
 . W " onmousedown=""MouseDown(this,'"_I_"',event)"" "
 . W " onmouseover=""this.style.cursor='pointer';this.style.backgroundcolor='yellow'"" "
 . W " onmouseout=""this.style.backgroundColor='white'"" "
 . W ">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM(@GLCMN@(N))_"&nbsp;</td>"
 .
 .N ID,PROC
 .S ID="chphr"_N
 .S PROC="OnClickTbl('"_N_"','TblPhr','trphr','chphr')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .D ^W4VRXNIZ(N) 
 .W "</tr>",!
 W "</table>",!
 ;
 W "</div>",!
 W "</div>",!
 D PUT^%W1PRM("MAINCHN",0)
 Q
 ;
FIRSTGR(STAM) ;
 Q $$^W3FRSTGR
 ;
MAIN(STAM) ;
 I $G(%ARG("MAIN"))'="" Q %ARG("MAIN")
 Q $$GET^%W1PRM("MAIN")
 ;
SAVE(OLDMAIN) ;
 D PUT^%W3DEB("W3PHRIDK-SAVE","OLDMAIN=OLDMAIN")
 N NOMUST S NOMUST=$P(OLDMAIN,";",2)
 S OLDMAIN=$P(OLDMAIN,";")
 D PUT^%W3DEB("W3PHRIDK-SAVE","OLDMAIN=OLDMAIN")
 Q:$G(OLDMAIN)=""
 D GL,GLEZH
 N A S A=$G(@GLEZH@(OLDMAIN))
 ;
 K @GLEZH@(OLDMAIN)
 ;
 N NP S NP="" F  S NP=$O(@GL@(OLDMAIN,NP)) Q:NP=""  D
 .S CD=$G(^(NP)) Q:CD=""
 .S @GLEZH@(OLDMAIN,CD)=NP
 ;
 I $D(@GLEZH@(OLDMAIN))>9!(NOMUST="NO") S @GLEZH@(OLDMAIN)=NOMUST ; WAS A
 K @GL@(OLDMAIN)
 S ^[$$^W3MAIN]TMPSV($$^%W1JB)=1
 Q
 ;
 ;
DEL(OLDMAIN) ;
 D PUT^%W3DEB("W3PHRIDK-DEL","OLDMAIN=OLDMAIN")
 Q:$G(OLDMAIN)=""
 D GL,GLEZH
 K @GLEZH@(OLDMAIN)
 K @GL@(OLDMAIN)
 Q
 ;
MVCM2HR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL,GLCMN
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q
 D PUT^%W3DEB("W3PHRIDK-MVCM2HR","PRM=PRM")
 N MAIN S MAIN=$P(PRM,";") Q:MAIN=""
 N I,CD F I=2:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@GLCMN@(CD))
 .N LI S LI=$O(@GL@(MAIN,""),-1)+1
 .S @GL@(MAIN,LI)=CD,OK=1
 Q
 ;
MVHR2CM(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 N GL,GLCMN D GL,GLCMN
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q
 D PUT^%W3DEB("W3PHRIDK-MVHR2CM","PRM=PRM")
 N MAIN S MAIN=$P(PRM,";") Q:MAIN=""
 N I,CD F I=2:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@GLCMN@(CD))
 .N N S N="" F  S N=$O(@GL@(MAIN,N)) Q:N=""  I ^(N)=CD K ^(N)
 .S OK=1
 Q
 ;
GL S GL="^[$$^W3MAIN]TMPCMN(JB)"
 Q
 ;
GLOBORIG(STAM) ;
 N GLOBORIG
 S GLOBORIG=$$^W4GL("PAR")
 I $$GRADD S GLOBORIG=$$^W4GL("PARSUG")
 Q GLOBORIG
 ;
GROUP ;
 W "<select "
 ;
 I FIRSTGR="PHR" D
 .W " id=""grphr"""
 .W " onChange=""NewView("_JB_")"""
 .W " >",!
 .I $$^W4MUCHIT Q
 .W "<option value=""ALL"" selected=""selected"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 .D PUT^%W1PRM("CDKV","ALL")
 ;
 D ^W4ABCKVZ
 N N,NN,II S N="",II=0 F  S N=$O(@$$TMPABC^W4ABCKVZ@(N)) Q:N=""  D
 .S NN=$G(^(N)) Q:NN=""
 .S II=II+1
 .W "<option value="""_NN_""""
 .I NN=$$^W3FRSTGR W " selected=""selected"" "
 .W " >"_$$^W3SHOWKV(NN)_"</option>",!
 ;
 W "</select>",!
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
GETLIST(PRM) ;
 D PUT^%W3DEB("W3PHRIDK-GETLIST","PRM=PRM")
 N I,A S I=0,A=""
 N MAIN S MAIN=$G(%ARG("MAIN"))
 N JB,CDKV S JB=$P(PRM,";"),CDKV=$P(PRM,";",2)
 I JB="" Q
 I MAIN,'$$GRADD S CDKV=$$SUG^W4P(MAIN)
 N GLB S GLB=$$GLOBORIG
 I $$GRADD D
 .D ^W4ABCKVZ
 .S GLB=$$TMPABC^W4ABCKVZ
 ;
 N PRT,PRT0 S PRT0="" F  S PRT0=$O(@GLB@(PRT0)) Q:PRT0=""  D
 .S PRT=PRT0
 .I $$GRADD S PRT=$G(@GLB@(PRT0))
 .I $$NOSHOW(PRT) Q
 .S NM=$$NAME(PRT)
 .S I=I+1 I I=1,MAIN="" D PUT^%W1PRM("MAIN",PRT)
 .S A="<option value="""_PRT_""""
 .I MAIN'="",MAIN=PRT S A=A_" selected=""selected"""
 .I MAIN="",I=1 S A=A_" selected=""selected""" S MAIN=PRT
 .N NM1 S NM1=$S($$GRADD:$$^W3SHOWKV(PRT),1:PRT_" "_$$H2U^%L1FRM(NM))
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
 D PUT^%W3DEB("W3PHRIDK-SWAP","MAIN=MAIN & CD=CD& NST=NST")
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
 D GL N N S N="" F  S N=$O(@GL@(MAIN,N)) Q:N=""  K ^(N,"CUR")
 Q
 ;
GLCMN S GLCMN=$$^W4GL("P1CODH")
 Q
 ;
GLEZH S GLEZH=$$^W4GL("P1EZH")
 I $$GRADD S GLEZH=$$^W4GL("P1EZHK")
 Q
 ;
CAPTION(STAM) ;
 I '$$GRADD Q $$^%W1DICT("ITEMCOMMENTSTABLE")
 Q $$^%W1DICT("ITEMSGROUPCOMMENTSTABLE")
 ;
GRADD(STAM) ;
 Q +$$GET^%W1PRM("GRADD")
 ;
 ;
GETTMP(MAIN) ;
 N N,NP Q:$G(MAIN)=""
 D GL,GLEZH,GLCMN
 K ^[$$^W3MAIN]TMPSV($$^%W1JB) ;-- PRIZN IZM-YA
 ;
 K @GL@(MAIN) S NP=0
 S N="" F  S N=$O(@GLEZH@(MAIN,N)) Q:N=""  D
 .I '$D(@GLCMN@(N)) Q
 .S NP=@GLEZH@(MAIN,N)
 .I 'NP S NP=$O(@GL@(MAIN,""),-1)+1
 .I $D(@GL@(MAIN,NP)) S NP=$O(@GL@(MAIN,""),-1)+1
 .S @GL@(MAIN,NP)=N
 Q
 ;
NOSHOW(PRT) ;
 I $L($G(SRCH)) S CDKV="" ; -- 05/12/21
 I '$$GRADD,$G(CDKV),$$SUG^W4P(PRT)'=CDKV Q 1
 ;I '$$GRADD,$G(@$$^W4GL("W3PAR")@(PRT))=0 Q 1
 ;I $$GRADD,$G(@$$^W4GL("W3SUG")@(PRT))=0 Q 1
 I $G(%ARG("COMMENTSONLY")),$D(@GLEZH@(PRT))<10 Q 1
 N NM
 S NM=$$NAME(PRT)
 I $G(SRCH)'="",'$$^W1SRCH(SRCH,PRT,NM) Q 1
 Q 0
 ;
NAME(PRT) ;
 I '$$GRADD Q $$SHEM^W4P(PRT)
 Q $G(@$$^W4GL("PARSUG")@(PRT))
 ;
FIRSTMAIN(STAM) ;
 N GLEZH D GLEZH
 Q $O(@GLEZH@(""))
 ;
MUST(CD) ;
 I $G(CD)="" Q 0
 I '$$GRADD Q $$MUST^W4EZH(CD)
 Q $$MUSTGR^W4EZH(CD)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
