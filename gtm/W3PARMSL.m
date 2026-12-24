W3PARMSL ; [ 24.02.25 12:26 ] [ 12.11.24 17:55 ] [ 05.08.23 18:20 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3PARMSL","%ARG=[%ARG")
 D GL
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W $$^W4DVTBFX("98%"),!
 W "<table dir="""_$$^%W1DIR_""" id=""TblMsP"" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"">",!
 W "<thead class=""hdfix"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""20%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 I '$$DEP,'$$THN D
 .W "<th width=""20%"">"_$$^%W1DICT("NORMALPRICE")_"</th>"
 .W "<th width=""20%"">"_$$^%W1DICT("CUSTOMERPRICE")_"</th>"
 I $$DEP!$$THN D
 .W "<th width=""20%"">"_$$^%W1DICT("NORMALDEP")_"</th>"
 .W "<th width=""20%"">"_$$^%W1DICT("NEWDEP")_"</th>"
 ;
 W "<th width=""20%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 W "</thead>",! 
 ;
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .W "<tr id=""trmsp"_N_""" "
 . W $$STYLE^W4PRTVW(N)
 .W ">" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 .
 .N OLDVL S OLDVL=$S($$DEP!$$THN:$$H2U^%L1FRM($$DEP1^W4P(N,1)),1:$J($$MH^W4P(N),2,2))
 .W "<td align=""center"">"_OLDVL_"</td>"
 .N NEWVL
 .D
 ..S NEWVL=$G(@GL@(N))
 ..I NEWVL="" D  S BGR="yellow" Q
 ...I $$DEP!$$THN S NEWVL="NORM" Q
 ...S NEWVL=$$^%W1DICT("NORMAL")
 ..S BGR="white"
 ..I NEWVL,'$$DEP,'$$THN S NEWVL=$J(NEWVL,2,2)
 .
 .W "<td align=""center"">"
 .I '$$DEP,'$$THN D
 .. W "<input type=""text"" style=""background-color:"_BGR_""" "
 .. W "id=""newvl"_N_""" size=""6"" maxlength=""7"" value="""_NEWVL_""" "
 .. W "onClick=""this.select()"" "
 .. W "onKeyUp=""parent.CustomerPrice('"_N_"',this.value)"">"
 .I $$DEP!$$THN D
 .. W "<select id=""newvl"_N_""" "
 .. W " onChange=""parent.NewDep('"_N_"',this.value)"" "
 .. W ">"
 .. W "<option value=""NORM"" "
 .. I NEWVL="NORM" W " selected=""selected"" "
 .. W " >"_$$^%W1DICT("NORMAL")_"</option>",!
 .. N NN S NN="" F  S NN=$O(@$$^W4GL("DEP")@(NN)) Q:NN=""  D
 ... W "<option value="""_NN_""" "
 ... I NN=NEWVL W " selected=""selected"" "
 ... W ">"_NN_" "_$$H2U^%L1FRM($G(^(NN)))_"</option>",!
 .. W "</select>",!
 .W "</td>",!
 .
 .N ID,PROC S ID="chmsp"_N 
 .S PROC="OnClickTbl('"_N_"','TblMsP','trmsp','chmsp')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 W "</div>",!
 W "</div>",!
 Q
 ;
GL S GL="^[$$^W3MAIN]TMPPAR($$^%W1JB)"
 Q
 ;
 ;
SAVE ;
 N CD,NM,MH,DESC,GR,SHOW
 D GL
 ;
 D PUT^%W3DEB("W3PARMSL-SAVE","GL = GL")
 ;
 K @$$^W4GL($$GLOBNAME)
 ;
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .N VL S VL=$$SPA^%L1FRM($G(^(N)))
 .S VL=$TR(VL,",",".")
 .I $$ISNUM^%L1FRM(VL) D
 ..S @$$^W4GL($$GLOBNAME)@(N)=+$$SPA^%L1FRM(VL)
 ;
 Q
 ;
 ;
MVPR2MS(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 D PUT^%W3DEB("W3PARMSL-MVPR2MS","PRM=PRM & GL=GL")
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:$D(@GL@(CD))
 .S @GL@(CD)=""
 .S OK=1
 Q OK
 ;
MVMS2PR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 D PUT^%W3DEB("W3PARMSL-MVMS2PR","PRM=PRM & GL=GL")
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@GL@(CD))
 .K @GL@(CD)
 .S OK=1
 Q OK
 ;
 ;
GROUP ;
 W "<select "
 ;
 I FIRSTGR="KVPRT" D
 .W " id=""grprt"""
 .W " onChange=""ShowPrt()"" >",!
 .
 .I '$$^W4MUCHIT D
 ..W "<option value=""ALL"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 .D ^W4ABCKVZ
 .N NN,II,N S N="",II=0 F  S N=$O(@$$TMPABC^W4ABCKVZ@(N)) Q:N=""  D
 ..S NN=$G(^(N))
 ..S II=II+1
 ..W "<option value="""_NN_""""
 ..I NN=$$^W3FRSTGR W " selected=""selected"""
 ..W " >"_$$^W3SHOWKV(NN)_"</option>",!
 ;
 W "</select>",!
 Q
 ;
 ;
PAR2TMP ;
 D GL K @GL
 M @GL=@$$^W4GL($$GLOBNAME)
 Q
 ;
SETVL(PRM) ;
 D PUT^%W3DEB("W3PARMSL-SETVL","PRM=PRM")
 N CODP,VL
 S CODP=$P(PRM,";")
 S VL=$P(PRM,";",2)
 I CODP=""!(VL="") Q
 D GL
 S @GL@(CODP)=VL
 Q
 ;
GLOBNAME(STAM) ;
 I $$TAW Q "PARTA"
 I $$DEP Q "PARDEP"
 I $$THN Q "W4PRTDEP"
 Q "PARMS"
 ;
DLV(STAM) ;
 I $G(%ARG("TBL"))="DLV" Q 1
 I $$GETP^%W1PRM("TBL")="DLV" Q 1
 Q 0
 ;
TAW(STAM) ;
 I $G(%ARG("TBL"))="TAW" Q 1
 I $$GETP^%W1PRM("TBL")="TAW" Q 1
 Q 0
 ;
DEP(STAM) ;
 I $G(%ARG("TBL"))="DEP" Q 1
 I $$GETP^%W1PRM("TBL")="DEP" Q 1
 Q 0
 ;
THN(STAM) ;
 I $G(%ARG("TBL"))="THN" Q 1
 I $$GETP^%W1PRM("TBL")="THN" Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
