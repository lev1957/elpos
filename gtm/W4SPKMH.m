W4SPKMH ; [ 12.11.24 18:50 ] [ 01.06.23 15:23 ] [ 01.08.21 14:36 ] 
 N (JB,%ARG,SRCH)
 ;------------ RIGHT WINDOW -- SUPPLIER PRICE LIST -----------------
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W4SPKMH","%ARG=[%ARG")
 I '$D(@$$GLSPKMHSI) D CRGLSPKMHSI
 D GLTMPPAR
 ;
 S SPK=$G(%ARG("SPK")) Q:'SPK
 I $D(%ARG("SPK")) D PUT^%W1PRM("SPK",%ARG("SPK"))
 ;
 S LDT=+$H
 I LDT D
 .S LDAT=$ZD(LDT,"DD.MM.YY")
 ;
 D SHOWSPKMH(SPK,LDAT,GLTMPPAR,"IN")
 Q
 ;
 ;
SHOWSPKMH(SPK,DAT,GL,PRM) ;
 S PRM=$G(PRM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 D KOTSPK(SPK,DAT,PRM)
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .S DEL=$G(^(N,"DEL"))
 .D STR(N,$G(@GL@(N)),PRM,DEL)
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
KOTSPK(SPK,DAT,PRM) ;
 N (JB,%ARG,%REM,SPK,DAT,PRM,I)
 ;;W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" dir="""_$$^%W1DIR_""" >"
 W "<span style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" dir="""_$$^%W1DIR_""" >"
  W $$CAPTION(SPK,DAT)
 W "</span>",!
 ;
 S WD=100
 I $$VW(PRM) S WD=90
 W "<table id=""TblSpP"" border=""1"" cellspacing=""0"" width="""_WD_"%"" "
 W " style=""background-color:white;color:black"">",!
 W " <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W " ;color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W "  >"
 W "  <th>"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "  <th>"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "  <th>"_$$^%W1DICT("EM")_"</th>"
 ;
 I $$IN(PRM) D
 .W " <th>"_$$^%W1DICT("LASTPRICE")_"</th>"
 .W " <th>"_$$^%W1DICT("LASTDISC")_"</th>"
 ;
 W "  <th>"_$$^%W1DICT("SUPPLITEMCODE")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLIERPRICE")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLDISCOUNT")_"</th>"
 ;
 I $$VW(PRM) D
 .W " <th>"_$$^%W1DICT("PRICEAFTERDISCOUNT")_"</th>"
 ;
 ;
 I $$IN(PRM) D
 .W "  <th>"_$$^%W1DICT("LOPAIL")_"</th>"
 .W "  <th>"_$$^%W1DICT("SIGN")_"</th>"
 W " </tr>",!
 Q
 ;
 ;
STR(N,CONT,PRM,DEL) ;
 N (JB,%ARG,%REM,SPK,DAT,PRM,N,CONT,I,DEL)
 I '$D(I) S I=0
 W "<tr id=""trspkmh"_N_""" "
 I $G(%ARG("PRT"))=N W " style=""background-color:yellow"" "
 W ">" S I=I+1
 ;
 W "<td id=""cd"_N_""" style=""cursor:pointer"" "
  W " onClick=""ShowItemCard('"_N_"','ifr',parent,'&BACK=1')"" "
 W ">&nbsp;"_N_"&nbsp;</td>"
 ;
 W "<td>&nbsp;"_$$H2U^%L1FRM($$SHEMPAR(N))_"&nbsp;</td>"
 W "<td>&nbsp;"_$$H2U^%L1FRM($$EMSFR1^W4PRT(N))_"&nbsp;</td>"
 ;
 I $$IN(PRM) D
 .W "<td id=""mhspko"_N_""" "
 .W "  onMouseOver=""OpenPrice('"_N_"','mhspko','disco','I')"" "
 .W "  onMouseOut=""ClosePrice('"_N_"')"" "
 .W ">"_$J($$MHL(N),2,2)_" </td>"
 .W "<td id=""disco"_N_""" "
 .W "  onMouseOver=""OpenPrice('"_N_"','mhspko','disco','I')"" "
 .W "  onMouseOut=""ClosePrice('"_N_"')"" "
 .W ">"_$J($$DISC(N),2,2)_" </td>"
 ;
 N ITSP S ITSP=$P(CONT,"\",2),BGR="white"
 ;
 W "<td >"
 I $$IN(PRM) D
 .W " <input style=""background-color:"_BGR_""" type=""text"" "
 .W "  id=""spkitem"_N_""" size=""8"" maxlength=""13"" value="""_ITSP_""" "
 .W "  onClick=""this.select()"" onKeyUp=""parent.SupplierPrice('"_N_"',this.value,'CD')"">"
 ;
 I '$$IN(PRM) D
 .W $S(ITSP:ITSP,1:"&nbsp;")
 W "</td>",!
 ;
 N MHSP S MHSP=$P(CONT,"\")
 I MHSP="" S MHSP=$$^%W1DICT("NOTDEFINED"),BGR="yellow"
 I MHSP S MHSP=$J(MHSP,2,2),BGR="white"
 ;
 W "<td>"
  I $$IN(PRM) D
  .W " <input style=""background-color:"_BGR_""" type=""text"" "
  .W "  onMouseOver=""OpenPrice('"_N_"','mhspk','discspk')"" "
  .W "  onMouseOut=""ClosePrice('"_N_"')"" "
  .W "  id=""mhspk"_N_""" size=""4"" maxlength=""7"" value="""_MHSP_""" "
  .W "  onClick=""this.select()"" onKeyUp=""parent.SupplierPrice('"_N_"',this.value,'PRC')"">"
  ;
  I '$$IN(PRM) W MHSP
 W "</td>",!
 ;
 N DISCSPK S DISCSPK=$P(CONT,"\",3)
 I DISCSPK S DISCSPK=$J(DISCSPK,2,2),BGR="white"
 ;
 W "<td>"
  I $$IN(PRM) D
  .W " <input style=""background-color:"_BGR_""" type=""text"" "
  .W "  onMouseOver=""OpenPrice('"_N_"','mhspk','discspk')"" "
  .W "  onMouseOut=""ClosePrice('"_N_"')"" "
  .W "  id=""discspk"_N_""" size=""4"" maxlength=""7"" value="""_DISCSPK_""" "
  .W "  onClick=""this.select()"" onKeyUp=""parent.SupplierPrice('"_N_"',this.value,'DISC')"">"
  ;
  I '$$IN(PRM) W DISCSPK
 W "</td>",!
 ;
 I $$VW(PRM) D
 .W "<td>"
 . W $J(MHSP*(100-$G(DISCSPK))*.01,2,2)
 .W "</td>",!
 ;
 I $$IN(PRM) D
 .W "<td align=""center"">"
 .W " <input type=""checkbox"" id=""lopail"_N_""" "
 .I $G(DEL) W " checked=""checked"" "
 .W " onClick=""OnClickActive('"_N_"')"" />"
 .W "</td>"
 .
 .W "<td align=""center"">"
 .W " <input type=""checkbox"" id=""chspmh"_N_""" "
 .W " onClick=""OnClickTbl('"_N_"','TblSpP','trspkmh','chspmh')"" />"
 .W "</td>"
 ;
 W "</tr>",!
 Q
 ;
GLTMPPAR S GLTMPPAR="^[$$^W3MAIN]TMPPAR($$^%W1JB)"
 Q
 ;
SAVE(NEWSPK) ;
 N CD,NM,MH,DESC,GR,SHOW
 D GLTMPPAR
 N OLDSPK S OLDSPK=$$GET^%W1PRM("SPK")
 ;
 D PUT^%W3DEB("W4SPKMH-SAVE","OLDSPK=OLDSPK & NEWSPK=NEWSPK & GLTMPPAR = GLTMPPAR")
 N DT S DT=+$H
 ;
 I OLDSPK D
 .S N="" F  S N=$O(@GLTMPPAR@(N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..N DEL S DEL=0 I $D(^(N,"DEL")) S DEL=^("DEL")
 ..D DELSPKMH(OLDSPK,N,DT)
 ..I $$ISNUM^%L1FRM($P(A,"\"))!$P(A,"\",2) D
 ...I DEL S @$$GLSPKMH@(OLDSPK,N,DT,"DEL")=DEL
 ...D SETSPKMH(OLDSPK,N,DT,A)
 ;
 K @GLTMPPAR
 I $G(NEWSPK) D PAR2TMP(NEWSPK)
 Q
 ;
 ;
DEL(SPK) ;
 N CD,NM,MH,DESC,GR,SHOW
 D PUT^%W3DEB("W4SPKMH-DEL","SPK=SPK & GLTMPPAR = GLTMPPAR")
 Q:'$G(SPK)
 N LDT S LDT=$O(@$$GLSPKMHI@(SPK,99999),-1) Q:LDT=""
 K @$$GLSPKMHI@(SPK,LDT)
 N N S N="" F  S N=$O(@$$GLSPKMH@(SPK,N)) Q:N=""  D
 .D DELSPKMH(SPK,N,LDT)
 Q
 ;
MVPR2SPMH(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GLTMPPAR
 D PUT^%W3DEB("W4SPKMH-MVPR2SPMH","PRM=PRM & GLTMPPAR=GLTMPPAR")
 S PRM=$E(PRM,1,$L(PRM)-1)
 S PRM=$P(PRM,";",2,$L(PRM,";"))
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:$D(@GLTMPPAR@(CD))
 .S @GLTMPPAR@(CD)=""
 .S OK=1
 Q OK
 ;
MVSPMH2PR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GLTMPPAR
 D PUT^%W3DEB("W4SPKMH-MVSPMH2PR","PRM=PRM & GLTMPPAR=GLTMPPAR")
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@GLTMPPAR@(CD))
 .K @GLTMPPAR@(CD)
 .S OK=1
 Q OK
 ;
 ;
GROUP ;
 I FIRSTGR="SPK",'$$SMALL,'$G(%ARG("MHONLY")) D SUPPLINPUT Q
 ;
 W "<select "
 ;
 I FIRSTGR="KVPRT" D
 .W " id=""grprt"""
 .W " onChange=""ShowPrt()"" >",!
 .W "<option value=""ALL"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 .N NN,II S NN="",II=0 F  S NN=$O(@$$SUGP@(NN)) Q:NN=""  D
 ..;;I $G(@$$^W4GL("W3SUG")@(NN))=0 Q
 ..S II=II+1
 ..W "<option value="""_NN_""""
 ..I II=1 W " selected=""selected"""
 ..W " >"_$$H2U^%L1FRM($G(@$$SUGP@(NN)))_"</option>",!
 ;
 ;
 I FIRSTGR="SPK" D
 .W " id=""spk"""
 .W " onChange=""AskSave();ShowSpP(this.value);ShowPrt()"""
 .W " >",!
 .D GLSP
 .
 .I '$G(%ARG("MHONLY")) D
 ..N NN,II S NN=$$FIRST^W4SPK,II=0 ; N=999
 ..F  S NN=$O(@GLSP@(NN)) Q:NN=""  D HZGSPK(NN)
 .
 .I $G(%ARG("MHONLY")) D
 ..N NN,II S NN="",II=0
 ..F  S NN=$O(@$$GLSPKMH@(NN)) Q:NN=""  I $D(^(NN))>9 D HZGSPK(NN)
 ;
 ;
 W "</select>",!
 Q
 ;
 ;
HZGSPK(NN) ;
 S II=II+1
 W "<option value="""_NN_""""
 I II=1 W " selected=""selected"""
 W " >"_NN_"&nbsp;"_$J($$H2U^%L1FRM($$NAME^W4SPK(NN)),20)_"</option>",!
 Q
 ;
PAR2TMP(SPK) ;
 Q:'$G(SPK)
 D GLTMPPAR K @GLTMPPAR
 N N S N="" F  S N=$O(@$$GLSPKMH@(SPK,N)) Q:N=""  D
 .S LDT=$O(@$$GLSPKMH@(SPK,N,$H+1),-1) Q:LDT=""
 .I $D(@$$GLSPKMH@(SPK,N,LDT,"DEL")) Q
 .S @GLTMPPAR@(N)=$G(@$$GLSPKMH@(SPK,N,LDT))
 Q
 ;
FIRSTGR(STAM) ;
 N N,GLSP
 D GLSP
 S N=$$FIRST^W4SPK F  S N=$O(@GLSP@(N)) Q:N=""  I $$MAZAV^W4SPK(N) Q
 Q N
 ;
SETMH(PRM) ;
 D PUT^%W3DEB("W4SPKMH-SETMH","PRM=PRM")
 N CODP,VL,WHAT,TO
 S CODP=$P(PRM,";")
 S VL=$P(PRM,";",2)
 S WHAT=$P(PRM,";",3)
 S TO=$S(WHAT="CD":2,WHAT="DISC":3,1:1)
 I CODP=""!(VL="") Q
 D GLTMPPAR
 S $P(@GLTMPPAR@(CODP),"\",TO)=VL
 Q
 ;
SETACT(PRM) ;
 N CODP,VL
 S CODP=$P(PRM,";") I CODP="" Q
 S VL=$P(PRM,";",2)
 D GLTMPPAR
 I VL=1 S @GLTMPPAR@(CODP,"DEL")=$H
 I VL=0 K @GLTMPPAR@(CODP,"DEL")
 Q
 ;
SUPPLINPUT ;
 N GLSP D GLSP
 S:'$D(SPK) SPK=$O(@GLSP@($$FIRST^W4SPK))
 W "<table width=""100%"" border=""0"" cellpadding=""0"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
  W "<tr valign=""top"">"
     W "  <td width=""15%""> "_$$^%W1DICT("SUPPLIERNUMBER")_"</td>",!
     W "  <td width=""30%""><input type=""text"" id=""spk""  maxlength=""11"" size=""8"" value="""_SPK_""" onClick=""this.select()"" onKeyUp=""ChangeCd()"" onChange=""AskSave();Find('spk','spk','SPK','600px','120px')"" >",!
      W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" onClick=""Find('spk','spk','SPK','600px','120px')"" >",!
     W "  </td>",!
     W "  <td width=""8%"" >"_$$^%W1DICT("NAME")_"</td>",!
     W "  <td "_$$^%W1ALIGN_" ><input type=""text"" id=""spk1"" readonly=""readonly"" size=""24"" value="""_$$H2U^%L1FRM($$NAME^W4SPK(SPK))_""">",!
     W "  </td>",!
  W "</tr>",!
  ;
  W "<tr>"
  W " <td colspan=""4"">"
   W $$^%W1DICT("SHOWSUPPLIERSWITHPRICESLISTONLY")
   W "&nbsp;<input type=""checkbox"" id=""mhonly"""
   W $S($G(%ARG("MHONLY")):"checked=""checked""",1:"")
   W " onChange=""PageReload()"""
  W " </td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
SMALL(STAM) ;
 N N,I S N=$$FIRST^W4SPK,I=0
 N GLSP D GLSP
 F I=1:1 S N=$O(@GLSP@(N)) Q:N=""
 I I>50 Q 0
 Q 1
 ;
GLSPKMH(STAM) ;
 Q $$^W4GL("MLSPKMH")
 ;
GLSPKMHI(STAM) ;
 Q $$^W4GL("MLSPKMHI")
 ;
GLSPKMHP(STAM) ;
 Q $$^W4GL("MLSPKMHP")
 ;
GLSPKMHS(STAM) ;
 Q $$^W4GL("MLSPKMHS")
 ;
GLSPKMHSI(STAM) ;
 Q $$^W4GL("MLSPKMHSI")
 ;
CAPTION(SPK,DAT) ;
 N (JB,%ARG,%REM,SPK,DAT)
 S SPK=$G(SPK)
 I SPK="" S PRM=";"
 I SPK'="" S PRM=SPK_"<>"_$$NAME^W4SPK(SPK)_"<>"_DAT
 Q $$^%W1DICT("SUPPLPRICESLIST",PRM)
 ;
GLSP N GL D GL^W4SPK S GLSP=GL
 Q
 ;
SHEMPAR(PAR) ;
 Q $$MLNAME^W4MLPRT(PAR)
 ;
MHL(PAR) ;
 Q $$MHL^W4MLPRT(PAR)
 ;
DISC(PAR) ;
 Q $$DISC^W4MLPRT(PAR)
 ;
SUGP(STAM) ;
 Q $$GLSUGP^W4MLPRT
 ;
LASTDAT(SPK) ;
 N LDT
 S LDT=$O(@$$GLSPKMHI@(SPK,99999),-1)
 I 'LDT Q ""
 Q $ZD(LDT,"DD.MM.YY")
 ;
IN(PRM) ;
 Q $G(PRM)="IN"
 ;
VW(PRM) ;
 Q $G(PRM)="VW"
 ;
 ;
SETSPKMH(OLDSPK,N,DT,A,VD,NOM)
 ;
 I '$G(DT) Q
 S:$G(OLDSPK)="" OLDSPK=0
 I '$L($G(N)) Q
 ;
 I A["\" D
 .I $L($P(A,"\",2)) D
 ..S @$$GLSPKMHS@(OLDSPK,$P(A,"\",2))=N
 .
 .N J F J=1:1:$L(A,"\") D
 ..I $P(A,"\",J)="" Q
 ..S $P(@$$GLSPKMH@(OLDSPK,N),"\",J)=$P(A,"\",J)
 ..S $P(@$$GLSPKMH@(OLDSPK,N,DT),"\",J)=$P(A,"\",J)
 .
 .S @$$GLSPKMHI@(OLDSPK,DT,N)=""
 .S @$$GLSPKMHSI@(N,OLDSPK,DT)=""
 ;
 ;;S ^AA("W4SPKMH","A")=A
 ;;S ^AA("W4SPKMH","DT")=DT
 ;;S ^AA("W4SPKMH","N")=N
 I A'["\" D
 .S $P(@$$GLSPKMH@(OLDSPK,N),"\")=A
 .S $P(@$$GLSPKMH@(OLDSPK,N,DT),"\")=A
 .S @$$GLSPKMHI@(OLDSPK,DT,N)=""
 .S @$$GLSPKMHSI@(N,OLDSPK,DT)=""
 ;
 I $G(VD)'="",$G(NOM)'="" S @$$GLSPKMH@(OLDSPK,N,DT,"UPD")=VD_"\"_NOM
 S @$$GLSPKMHP@(N,DT,OLDSPK)=""
 Q
 ;
 ;
DELSPKMH(OLDSPK,N,DT) ;
 K @$$GLSPKMH@(OLDSPK,N,DT)
 K @$$GLSPKMHI@(OLDSPK,DT,N)
 K @$$GLSPKMHP@(N,DT,OLDSPK)
 K @$$GLSPKMHSI@(N,OLDSPK,DT)
 Q
 ;
CRGLSPKMHSI ;
 N SPK,PRT,DT,GLSPKMH,GLSPKMHSI
 S GLSPKMH=$$GLSPKMH
 S GLSPKMHSI=$$GLSPKMHSI
 S SPK="" F  S SPK=$O(@GLSPKMH@(SPK)) Q:SPK=""  D
 .S PRT="" F  S PRT=$O(@GLSPKMH@(SPK,PRT)) Q:PRT=""  D
 ..S DT="" F  S DT=$O(@GLSPKMH@(SPK,PRT,DT)) Q:DT=""  I DT D
 ...S @GLSPKMHSI@(PRT,SPK,DT)=""
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
