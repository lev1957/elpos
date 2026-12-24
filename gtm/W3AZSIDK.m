W3AZSIDK ; [ 30.10.17 20:59 ] [ 20.10.17 21:48 ] [ 20.12.10 14:57 ] 
 N (JB,%ARG,SRCH)
 I '$G(JB) W " JB number is not defined ! " Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D PUT^%W3DEB("W3AZSIDK","%ARG=[%ARG")
 ;;I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 ;;D PUT^%W1PRM("MSD",%ARG("MSD"))
 ;
 I $L($$MV2STRPRM) D MV2STR($$MV2STRPRM) D KILLSTRPRM
 ;
 I $L($$MV2AZORPRM) D MV2AZOR($$MV2AZORPRM) D KILLAZORPRM
 ;
 I $L($$SAVEPRM) D SAVE($$SAVEPRM) D KILLSAVE
 ;
 S NIR=$$NIR Q:NIR=""
 S AZOR=$$AZOR ;;Q:AZOR=""
 ;
 D PUT^%W3DEB("W3AZSIDK","NIR=NIR & AZOR= AZOR")
 I NIR D PUT^%W1PRM("CITY",NIR)
 I AZOR D PUT^%W1PRM("AZOR",AZOR)
 ;
 N N,I
 D TMPAZS,TMPAZSI
 ;
 W "<div align=""center"" >",!
 W "<span dir="""_$$^%W1DIR_""" style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)
  W ";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("DISTRICTSTREETSTABLE")_"</span>",!
 W "<br /><br />",!
 W "<span dir="""_$$^%W1DIR_""">"
 W "<b>"_$$^%W1DICT("DISTRICT")_"&nbsp;</b>"
 W "<select id=""azor"" dir="""_$$^%W1DIR_""" onChange=""parent.AzorChange('"_JB_"')"">",!
 D GETAZOR
 W "</select>",!
 W "</span>",!
 ;
 I $G(%ARG("SHOW"))=0 W "</div>",! Q
 ;
 W "<br /><br />",!
 ;
 W "<table id=""TblAzs"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"""
  W " width=""100%"" style=""background-color:white;color:black"">",!
  W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
   W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
  W " >"
   W "<th width=""40%"">"_$$^%W1DICT("STREETNAME")_"</th>"
   W "<th width=""15%"">"_$$^%W1DICT("MEHOME")_"</th>"
   W "<th width=""15%"">"_$$^%W1DICT("ADHOME")_"</th>"
   W "<th width=""15%"">"_$$^%W1DICT("SIGN")_"</th>"
  W "</tr>",!
 ;
 N NP S NP="",I=0 F  S NP=$O(@TMPAZS@(NP)) Q:NP=""  D
 .N A S A=$G(^(NP)) Q:A=""
 .W "<tr id=""trazs"_NP_""""
 .I $D(@TMPAZS@(NP,"NEW")) W " style=""background-color:#eaeaea"" "
 .W " >"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$NAME(A))_"&nbsp;</td>"
 .
 .W "<td align=""center""><input type=""text"" id=""mehome"_NP_""" size=""2"""
 .  W " maxlength=""4"" value="""_$$MEHOME(A)_""""
 .  W " onBlur=""OnBlur('mehome"_NP_"')"" onClick=""this.select()""/>"
 .W "</td>"
 .
 .W "<td align=""center"">"
 . W "<input type=""text"" id=""adhome"_NP_""" size=""2"" maxlength=""4"""
 . W " value="""_$$ADHOME(A)_""" onBlur=""OnBlur('adhome"_NP_"')"""
 . W " onClick=""this.select()"" />"
 .W "</td>",!
 .
 .W "<td align=""center"">"
 . W "<input type=""checkbox"" id=""chazs"_NP_""""
 .  W " onClick=""OnClickTbl('"_NP_"','TblAzs','trazs','chazs')"" />"
 . W "</td>",!
 .W "</td>",!
 .
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
NIR(STAM) ;
 I $G(%ARG("CITY")) Q $G(%ARG("CITY"))
 N NIR S NIR=$$GET^%W1PRM("CITY")
 I NIR=""!(NIR["UNDEF") Q ""
 Q NIR
 ;
FIRSTNIR(STAM) ;
 N W3AZR,OK D W3AZR S OK=0
 N NN,II S NN="",II=0 F  S NN=$O(@$$^W4GL("P1IR")@(NN)) Q:NN=""  D  Q:OK
 .N IRI S IRI=$$INV($G(^(NN))) Q:IRI=""
 .I $D(@W3AZR)>9 S OK=NN
 Q NN
 ;
NEW(NIR,AZOR) ;
 D TMPAZS,TMPAZSI
 K @TMPAZS,@TMPAZSI N NP S NP=0
 N IRI S IRI=$$IRI(NIR) Q:IRI=""
 D W3AZS
 D PUT^%W3DEB("W3AZSIDK-NEW","NIR=NIR&AZOR=AZOR&IRI=IRI&W3AZS=W3AZS")
 ;
 N IND S IND="" F  S IND=$O(@W3AZS@(IND)) Q:IND=""  D
 .N A S A=$G(^(IND)) Q:A'=AZOR
 .S NP=NP+1,@TMPAZS@(NP)=IND_":"_A
 .S @TMPAZSI@(IND)=NP
 Q
 ;
AZOR(STAM) ;
 N AZOR
 I $G(%ARG("AZOR")) Q %ARG("AZOR")
 S AZOR=$$GET^%W1PRM("AZOR")
 I AZOR=""!(AZOR["UNDEF") Q ""
 Q AZOR
 ;
SAVE(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 N NIR,OLDAZOR
 S NIR=$P(PRM,";") Q:NIR=""
 S OLDAZOR=$P(PRM,";",2) Q:OLDAZOR=""
 D PUT^%W3DEB("W3AZSIDK-SAVE","OLDAZOR=OLDAZOR & NIR=NIR")
 Q:$G(OLDAZOR)=""
 N IRI S IRI=$$IRI(NIR) Q:IRI=""
 D TMPAZS,W3AZS
 N NP,NAME,MEHOME,ADHOME
 ;
 N N S N="" F  S N=$O(@W3AZS@(N)) Q:N=""  D
 .I $G(^(N))=OLDAZOR K ^(N)
 ;
 S NP="" F  S NP=$O(@TMPAZS@(NP)) Q:NP=""  D
 .N A S A=$G(^(NP))
 .S NAME=$$NAME(A),MEHOME=$$MEHOME(A),ADHOME=$$ADHOME(A)
 .N IND S IND=$$IND(NAME,MEHOME,ADHOME)
 .S @W3AZS@(IND)=OLDAZOR
 Q
 ;
MV2STR(PRM) ;
 D TMPAZS,TMPAZSI
 S PRM=$$CLEAR^%L1FRM(PRM)
 I $E(PRM,$L(PRM))=";" S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q
 D PUT^%W3DEB("W3AZSIDK-MV2STR","PRM=PRM")
 N I,CD F I=1:1:$L(PRM,";") D
 .N NP S NP=$P(PRM,";",I) Q:NP=""
 .K @TMPAZS@(NP) D KILLTMPAZSI(NP)
 D CRTMPAZS
 Q
 ;
MV2AZOR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D TMPAZS,TMPAZSI
 I $E(PRM,$L(PRM))=";" S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q
 D PUT^%W3DEB("W3AZSIDK-MV2AZOR","PRM=PRM")
 N I,STR,NS F I=1:1:$L(PRM,";") D
 .S NS=$P(PRM,";",I)
 .S STR=$G(^[$$^W3MAIN]TMPSTR(JB,NS)) Q:STR=""
 .S MEHOME=1,ADHOME=999
 .S IND=$$IND(STR,MEHOME,ADHOME)
 .S @TMPAZSI@(IND)=""
 ;
 D CRTMPAZS
 Q
 ;
NAME(A) ;
 Q $$INV($$SPA^%L1FRM($P(A,":",1)))
 ;
MEHOME(A) ;
 Q $P(A,":",2)
 ;
ADHOME(A) ;
 Q $P(A,":",3)
 ;
MV2STRPRM(STAM) ;
 Q $G(%ARG("MV2STR"))
 ;
 N MV S MV=$$GET^%W1PRM("MV2STR")
 I MV["UNDEF" S MV=""
 Q MV
 ;
KILLSTRPRM ;
 D KILL^%W1PRM("MV2STR")
 Q
 ;
KILLAZORPRM ;
 D KILL^%W1PRM("MV2AZOR")
 Q
 ;
KILLSAVE ;
 D KILL^%W1PRM("SAVE")
 Q
 ;
MV2AZORPRM(STAM) ;
 Q $G(%ARG("MV2AZOR"))
 ;
 N MV S MV=$$GET^%W1PRM("MV2AZOR")
 I MV["UNDEF" S MV=""
 Q MV
 ;
SAVEPRM(STAM) ;
 Q $G(%ARG("SAVE"))
 ;
 N SV S SV=$$GET^%W1PRM("SAVE")
 I SV["UNDEF" S SV=""
 Q SV
 ;
IND(NAME,MEHOME,ADHOME)
 Q $$INV(NAME)_$J("",25-$L(NAME))_":"_MEHOME_":"_ADHOME
 ;
TMPAZS S TMPAZS="^[$$^W3MAIN]TMPAZS(JB)"
 Q
 ;
TMPAZS0 S TMPAZS0="^[$$^W3MAIN]TMPAZS0(JB)"
 Q
 ;
TMPSV ;
 D TMPAZS0,TMPAZS
 K @TMPAZS0
 M @TMPAZS0=@TMPAZS
 Q
 ;
TMPAZSI S TMPAZSI="^[$$^W3MAIN]TMPAZSI(JB)"
 Q
 ;
KILLTMPAZSI(NP) ;
 D TMPAZSI
 N N S N="" F  S N=$O(@TMPAZSI@(N)) Q:N=""  I ^(N)=NP K ^(N)
 Q
 ;
CRTMPAZS ;
 D TMPAZS,TMPAZSI K @TMPAZS
 N NP S NP=0
 N N S N="" F  S N=$O(@TMPAZSI@(N)) Q:N=""  D
 .S NP=NP+1
 .S @TMPAZS@(NP)=N_":"_$$AZOR
 .I $G(@TMPAZSI@(N))="" S @TMPAZS@(NP,"NEW")=""
 .S @TMPAZSI@(N)=NP
 Q
 ;
 ;
SELCITY ;
 W "<select id=""cityid"" onChange='AzorChange("_+JB_")' >"
 ;
 N W3AZR D W3AZR
 N NN,II S NN="",II=0 F  S NN=$O(@$$^W4GL("P1IR")@(NN)) Q:NN=""  D
 .N IRI S IRI=$$INV($G(^(NN))) Q:IRI=""
 .Q:$D(@W3AZR)<10
 .S II=II+1
 .W "<option value="""_NN_""""
 .I NN=$G(%ARG("CITY")) W " selected=""selected"""
 .W " >"_$$H2U^%L1FRM($G(@$$^W4GL("P1IR")@(NN)))_"</option>",!
 ;
 W "</select>",!
 Q
 ;
FIRSTAZOR(STAM) ;
 N NIR S NIR=$$FIRSTNIR
 I NIR="" Q ""
 N IRI S IRI=$$IRI(NIR) I IRI="" Q ""
 N W3AZR D W3AZR^W3AZRIDK
 ;
 N N S N="" F  S N=$O(@W3AZR@(N)) Q:N=""  Q:N'=""  
 Q N
 ;
 ;
GETAZOR ;
 N NIR S NIR=$$NIR
 Q:NIR=""
 D GETLIST(JB_";"_NIR)
 Q
 ;
GETLIST(PRM) ;
 D PUT^%W3DEB("W3AZSIDK-GETLIST","PRM=PRM")
 N I,A S I=0,A=""
 N AZOR S AZOR=$$AZOR
 N JB,NIR S JB=$P(PRM,";"),NIR=$P(PRM,";",2)
 I JB=""!(NIR="") Q ""
 ;
 N AZ S AZ=""
 N IRI S IRI=$$IRI(NIR) Q:IRI=""
 N W3AZR D W3AZR
 ;
 F  S AZ=$O(@W3AZR@(AZ)) Q:AZ=""  D
 .S NM=$$H2U^%L1FRM(^(AZ))
 .S A="<option value="""_AZ_""""
 .I AZOR'="",AZOR=AZ S A=A_" selected=""selected"""
 .I AZOR="",I=1 S A=A_" selected=""selected"""
 .S A=A_">"_NM_"</option>"
 .W A,!
 Q
 ;
NEWAZOR(PRM) ;
 D PUT^%W3DEB("W3AZSIDK-NEWAZOR","PRM=PRM")
 N CITY,AZOR
 S CITY=$P(PRM,";",1),AZOR=$P(PRM,";",2)
 I 'CITY Q
 D PUT^%W1PRM("CITY",CITY)
 I 'AZOR Q
 D PUT^%W1PRM("AZOR",AZOR)
 D NEW(CITY,AZOR)
 Q
 ;
INV(TXT) ;
 I $$^%W1DIR="LTR" Q TXT
 Q $$INV^%L1FRM(TXT)
 ;
KILLGL(PRM) ;
 N TMPAZS,TMPAZSI,TMPSTR
 D TMPAZS K @TMPAZS
 D TMPAZSI K @TMPAZSI
 D TMPSTR^W3AZSSTR K @TMPSTR
 D KILLSTRPRM
 D KILLAZORPRM
 D KILLSAVE
 D KILL^%W1PRM("AZOR")
 D KILL^%W1PRM("CITY")
 Q
 ;
INIT ;
 D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 N NIR S NIR=$$FIRSTNIR
 D PUT^%W1PRM("CITY",NIR)
 N AZOR S AZOR=$$FIRSTAZOR
 ;
 D PUT^%W1PRM("AZOR",AZOR)
 D PUT^%W1PRM("OLDAZOR",AZOR)
 I NIR,AZOR D NEW(NIR,AZOR)
 Q
 ;
SETHOME(PRM) ;
 N ID,VL,NS D TMPAZS
 S ID=$P(PRM,";") Q:ID=""
 S VL=$P(PRM,";",2)
 S NS=$E(ID,7,20) Q:'NS
 I ID["mehome" S $P(@TMPAZS@(NS),":",2)=VL
 I ID["adhome" S $P(@TMPAZS@(NS),":",3)=VL
 Q
 ;
IR(NIR)
 N IR S IR=$G(@$$^W4GL("P1IR")@(NIR))
 Q IR
 ;
IRI(NIR)
 Q $$INV($$IR(NIR))
 ;
W3AZS S W3AZS=$$^W4GL("W3AZS")_"($$COUNTRY,IRI)"
 Q
 ;
COUNTRY(STAM) ;
 S MSD=$$GET^%W1PRM("MSD") I 'MSD Q "IS"
 Q $$COUNTRY^W3R(MSD)
 ;
W3AZR ;
 D W3AZR^W3AZRIDK
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
