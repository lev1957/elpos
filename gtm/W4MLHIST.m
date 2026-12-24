W4MLHIST(CODE,VD) ; [ 01.06.23 15:15 ] [ 30.05.23 17:17 ] [ 17.10.14 15:45 ] 
 S CODE=$G(CODE)
 S VD=$G(VD)
 I CODE=""!(VD="") Q
 ;
 N DT,SUG,ORG,NOM,N,A
 I VD="IHB" S DOC="INVOICE"
 I VD="ITM" S DOC="DLVDOC"
 S GLINPI=$$I^W4INPDIR
 S GLML=$$^W4GL("W4ML")
 S SUG="I"
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 I $$FULL D
 .N HD S HD=""
 .I VD="IHB" S HD="INCOMEINVOICESLIST2ITEM"
 .I VD="IHBZ" S HD="DEBETINVOICESLIST2ITEM"
 .I VD="ITM" S HD="INCOMEDLVDOCLIST2ITEM"
 .I VD="ITZ" S HD="DLVBACKDOCLIST2ITEM"
 .I VD="ITK" S HD="TKDOCLIST2ITEM"
 .I VD="IHZ" S HD="SUPPLORDERLIST2ITEM"
 .D ^W4MLKOT(HD,CODE)
 ;
 W "<table width=""98%"" border=""1"" "
 W " dir="""_$$^%W1DIR_""" "
 W " style=""font-size:"_$$^W3FSZ(10)_";background-color:white"" "
 W " cellpadding=""0"" cellspacing=""0"" >",!
 W "<tr>"
  W "<th>"
   W $$^%W1DICT("DATE")
  W "</th>"
  W "<th>"
   W $$^%W1DICT("SUPPLCODE")
  W "</th>"
  W "<th>"
   W $$^%W1DICT("SUPPLNAME")
  W "</th>"
  W "<th>"
   W $$^%W1DICT("DOCNUMBER")
  W "</th>"
  W "<th>"
   W $$^%W1DICT("EM")
  W "</th>"
  W "<th>"
   W $$^%W1DICT("PRICE")
  W "</th>"
  W "<th>"
   W $$^%W1DICT("QUANT")
  W "</th>"
  ;
  I VD'="ITK" D
  .W "<th>"
  . W $$^%W1DICT("DISCOUNT")
  .W "</th>"
  .W "<th>"
  . W $$^%W1DICT("MHSFR")
  .W "</th>"
 W "</tr>"
 ;
 S END=0,K=0,MAX=99999999
 I '$G(%ARG("FULL")) S MAX=5
 ;
 I VD="ITK" D  G ET
 .N A0,A
 .S DT="" F  S DT=$O(@GLML@(CODE,DT),-1) Q:DT=""  D  Q:END
 ..S ORG="" F  S ORG=$O(@GLML@(CODE,DT,"I",ORG)) Q:ORG=""  D  Q:END
 ...S NOM="" F  S NOM=$O(@GLML@(CODE,DT,"I",ORG,VD,NOM),-1) Q:NOM=""  D  Q:END
 ....S A=$$GETITK(NOM,CODE) Q:'A
 ....S A=$P(A,"\",2,255)
 ....S K=K+1 I K>MAX S END=1 Q
 ....D LINE(DT,ORG,VD,NOM,A)
 .
 ;
 S DT="" F  S DT=$O(@GLINPI@(CODE,DT),-1) Q:DT=""  D  Q:END
 .S ORG="" F  S ORG=$O(@GLINPI@(CODE,DT,ORG)) Q:ORG=""  D  Q:END
 ..S NOM="" F  S NOM=$O(@GLINPI@(CODE,DT,ORG,VD,NOM),-1) Q:NOM=""  D  Q:END
 ...S N="" F  S N=$O(@$$GLINP(VD)@(NOM,N)) Q:N=""  I N D  Q:END
 ....S A=$G(^(N)) I $P(A,"\")=CODE D
 .....S K=K+1 I K>MAX S END=1 Q
 .....D LINE(DT,ORG,VD,NOM,A)
ET ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
GLINP(VD) ;
 I $G(VD)="ITK" Q $$^W4GL("W4IDK")
 Q $$^W4GL("W4INP")_"(ORG,VD)"
 ;
RKVH(TXT) ;
 I $G(TXT)="" Q "&nbsp;"
 Q $$H2U^%L1FRM(TXT)
 ;
FULL(STAM) ;
 Q $G(%ARG("FULL"))
 ;
 ;
LINE(DT,ORG,VD,NOM,A)
 W "<tr id=""org"_ORG_"vd"_VD_"nom"_NOM
  I $G(N) W "sh"_N_""" "
  W " style=""cursor:pointer"" "
  W " onClick=""ClickLine('"_ORG_"','"_VD_"','"_NOM_"','"_CODE_"')"" "
 W ">",!
  W "<td align=""center"">"
  W $ZD(DT,"DD.MM.YY")
  W "</td>"
 ;
  W "<td align=""center"">"
   W ORG
  W "</td>"
 ;
  W "<td>"
   W $$NBSP^%L1FRM(3)_$$RKVH($$NAME^W4SPK(ORG))
  W "</td>"
 ;
  W "<td style=""font-weight:bold;text-align:center"" >"
   W NOM
  W "</td>"
 ;
  W "<td align=""center"">"
   N EMHZ,EMHZ1 S EMHZ=$P(A,"\",7) S:'EMHZ EMHZ=1
   S EMHZ1=$G(@$$^W4GL("MLMIDA")@(EMHZ))
   I EMHZ1="",EMHZ=1 S EMHZ1="dcigi"
   W $$RKVH(EMHZ1)
  W "</td>"
 ;
  S SM=10
  W "<td "_$$PADDING(SM)_">"
   N PRC S PRC=$P(A,"\",3)
   W $J(PRC,2,2)
  W "</td>"
 ;
  I VD'="ITK" D
 . W "<td "_$$PADDING(SM)_">"
 .  N QN S QN=$P(A,"\",4)
 .  W $J(QN,1,1)
 . W "</td>"
 .
 . W "<td "_$$PADDING(SM)_">"
 .  N DISC S DISC=$P(A,"\",5)
 .  W $J(DISC,2,2)_"%"
 . W "</td>"
 .
 . W "<td "_$$PADDING(SM)_">"
 .  N MHAL S MHAL=0
 .  W $J(MHAL,2,2)
 . W "</td>"
 ;
 I VD="ITK" D
 . W "<td "_$$PADDING(SM)_" >"
 .  N QN S QN=$P(A,"\",5)
 .  W $J(QN,1,1)
 . W "</td>"
 W "</tr>",!
 Q
 ;
 ;
GETITK(NOM,CODE) ;
 N A,OK S OK=0
 N GL S GL=$$^W4GL("W4IDK")
 N N S N="" F  S N=$O(@GL@(NOM,N)) Q:N=""  D:N  Q:OK
 .S A=$G(^(N))
 .I $P(A,"\")=CODE S OK=N_"\"_A Q
 Q OK
 ;
PADDING(SM) ; 
 N PD
 S PD=$S($$^%W1DIR="RTL":"padding-right:"_SM,1:"padding-left:"_SM)
 Q " style="""_PD_""" "
 
 
 
 
 
 
