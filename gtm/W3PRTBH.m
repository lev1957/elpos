W3PRTBH ; [ 23.02.25 14:47 ] [ 09.01.24 14:32 ] [ 05.08.23 18:33 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3PRTBH","%ARG=[%ARG")
 D GL
 ;
 W "<div align=""center"" >",!
 ;
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"
  W $$KOT
 W "</span>",!
 ;
 W $$^W4DVTBFX("94%")
 W "<table id=""TblPrtBH"" dir="""_$$^%W1DIR_""" border=""1"" "
 W " cellspacing=""0"" width=""100%"" "
 W " style=""background-color:white;color:black"" "
 W ">",!
 ;
 W "<thead class=""hdfix"">",!
  W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
  W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
  W " >"
  W " <th width=""20%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
  W " <th width=""40%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
  I '$$VARPRICE D
  .W " <th width=""20%"">"_$$^%W1DICT("PRICE")_"</th>"
  W " <th width=""20%"">"_$$^%W1DICT("SIGN")_"</th>"
  W "</tr>",!
 W "</thead>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .W "<tr id=""trpbh"_N_""" "
 . W $$STYLE^W4PRTVW(N)
 .W ">" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 .
 .I '$$VARPRICE D
 ..W "<td align=""center"">"_$J($$MH^W4P(N),2,2)_" </td>"
 .
 .N ID,PROC S ID="chprtbh"_N
 .S PROC="OnClickTbl('"_N_"','TblPrtBH','trpbh','chprtbh')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 W "</div>",!
 W "</div>",!
 Q
 ;
 ;
GL S GL=$$^W4MAIN("TMPPAR")
 S GLOB=$$^W4GL("PRTBH")
 I $$GETP^%W1PRM("GLOB")'="" S GLOB=$$^W4GL($$GETP^%W1PRM("GLOB"))
 Q
 ;
FIRSTGR(STAM) ;
 Q $$^W3FRSTGR
 ;
SAVE(PRM) ;
 N CD,NM,MH,DESC,GR,SHOW
 D GL
 L +@GLOB:1
 K @GLOB
 M @GLOB=@GL
 L -@GLOB
 Q
 ;
MVPR2BH(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .S @GL@(CD)=""
 .S OK=1
 Q OK
 ;
MVBH2PR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .K @GL@(CD)
 .S OK=1
 Q OK
 ;
GROUP ;
 W "<select "
 ;
 I FIRSTGR="KVPRT" D
 .W " id=""grprt"""
 .W " onChange=""ShowPrt(this.value)"""
 .W " >"
 .I $$^W4MUCHIT Q
 .W "<option value=""ALL"" >"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 ;
 D ^W4ABCKVZ
 N NN,II,N S N="",II=0 F  S N=$O(@$$TMPABC^W4ABCKVZ@(N)) Q:N=""  D
 .S NN=$G(^(N)) Q:NN=""
 .W "<option value="""_NN_""""
 .S II=II+1 I NN=$$^W3FRSTGR W " selected=""selected"" "
 .W " >"_$$^W3SHOWKV(NN)_"</option>",!
 ;
 W "</select>",!
 Q
 ;
PAR2TMP ;
 D GL
 L +@GL:1
 K @GL
 M @GL=@GLOB
 L -@GL
 Q
 ;
PROTECT(STAM) ;
 I $G(%ARG("PROTECT")) Q 1
 I $$GETP^%W1PRM("PROTECT") Q 1
 Q 0
 ;
INIT ;
 D KILL^%W1PRM("GLOB")
 I $G(%ARG("GLOB"))'="" D PUT^%W1PRM("GLOB",GLOB)
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 S MSD=$$GETP^%W1PRM("MSD") D ^W3CSS
 D PAR2TMP
 Q
 ;
KOT(STAM) ;
 D GL
 I GLOB["PRTMB" Q $$^%W1DICT("PROTECTIONITEMS")
 I GLOB["W4NOMAM" Q $$^%W1DICT("ITEMSWITHOUTTAXES")
 I GLOB["W4ORDEND" Q $$^%W1DICT("ENDORDITEMSLIST")
 I GLOB["W4ORDENR" Q $$^%W1DICT("ENDORDRESTITEMSLIST")
 I GLOB["W6PAR" Q $$^%W1DICT("KIOSKITEMSLIST")
 I GLOB["W4NOITCN" Q $$^%W1DICT("NOITCOUNTLIST")
 I GLOB["W4NODPIT" Q $$^%W1DICT("NOSHOWDEPITLIST")
 I GLOB["W4ITACS" Q $$^%W1DICT("ACCESSORIESTABLE")
 I GLOB["W4IT1USE" Q $$^%W1DICT("ONEUSETABLE")
 I $$VARPRICE Q $$^%W1DICT("ITEMSWITHVARIABLEPRICE")
 Q $$^%W1DICT("ITEMSWITHOUTDISCOUNTTABLE")
 ;
VARPRICE(STAM) ;
 D GL
 I GLOB["P1BLRD" Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
