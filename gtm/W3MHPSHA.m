W3MHPSHA ; [ 18.12.25 17:08 ] [ 12.11.24 17:53 ] [ 14.02.24 05:56 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3MHPSHA","%ARG=[%ARG")
 D GL
 ;
 S MHP=$G(%ARG("MHP")) Q:'MHP
 I $D(%ARG("MHP")) D PUT^%W1PRM("MHP",%ARG("MHP"))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$CAPTION(MHP)_"</span>",!
 ;
 W $$^W4DVTBFX("94%"),!
 W "<table dir="""_$$^%W1DIR_""" id=""TblMhP"" border=""1"" "
  W "cellspacing=""0"" width=""100%"" "
  W "style=""background-color:white;color:black"" "
 W ">",!
 W "<thead class=""hdfix"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""20%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th width=""20%"">"_$$^%W1DICT("NORMALPRICE")_"</th>"
 W "<th width=""20%"">"_$$^%W1DICT("PRICELISTPRICE")_"</th>"
 W "<th width=""20%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 W "</thead>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .W "<tr id=""trmhp"_N_""" "
 . W $$STYLE^W4PRTVW(N)
 .W ">" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 .
 .W "<td align=""center"">"_$J($$MH^W4P(N),2,2)_" </td>"
 .S BGR="white"
 .N MHR S MHR=$G(@GL@(N)) I MHR="" S MHR=$$^%W1DICT("NORMAL"),BGR="yellow"
 .I MHR S MHR=$J(MHR,2,2)
 .
 .W "<td align=""center""><input type=""text"" style=""background-color:"_BGR_""" id=""mhr"_N_""" size=""6"" maxlength=""7"" value="""_MHR_""" onClick=""this.select()"" onKeyUp=""parent.PriceListPrice('"_N_"',this.value)""></td>"
 .
 .N ID,PROC S ID="chmhp"_N
 .S PROC="OnClickTbl('"_N_"','TblMhP','trmhp','chmhp')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 W "</div>",!
 W "</div>",!
 Q
 ;
GL S GL=$$^W4MAIN("TMPPAR")
 Q
 ;
SAVE(NEWMHP) ;
 Q:'$G(PRM)
 N CD,NM,MH,DESC,GR,SHOW
 D GL
 N OLDMHP S OLDMHP=$$GET^%W1PRM("MHP")
 ;
 N MEYOM,ADYOM,MESHAA,ADSHAA,MHPNAME,REST,DLV
 ;
 S MEYOM=$P(NEWMHP,";",2)
 S ADYOM=$P(NEWMHP,";",3)
 S MESHAA=$P(NEWMHP,";",4)
 S ADSHAA=$P(NEWMHP,";",5)
 S MHPNAME=$$CNWEB^%L1FRM($P(NEWMHP,";",6))
 S MHPNAME=$$INVH^%L1FRM(MHPNAME)
 S REST=$P(NEWMHP,";",7)
 S DLV=$P(NEWMHP,";",8)
 S NEWMHP=+NEWMHP
 ;
 D PUT^%W3DEB("W3MHPSHA-SAVE","OLDMHP=OLDMHP & NEWMHP=NEWMHP & GL = GL")
 I OLDMHP D
 .K @$$GLMHP@(OLDMHP)
 .N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..I $$ISNUM^%L1FRM(^(N)) D
 ...S @$$GLMHP@(OLDMHP,N)=@GL@(N)
 .S @$$GLMHP@(OLDMHP)=$$DOP(MESHAA)_"\"_$$DOP(ADSHAA)_"\"_MEYOM_"\"_ADYOM_"\"_MHPNAME
 .I REST&'DLV S $P(@$$GLMHP@(OLDMHP),"\",7)=1
 .I 'REST&DLV S $P(@$$GLMHP@(OLDMHP),"\",7)=2
 ;
 K @GL
 I $G(NEWMHP) D PAR2TMP(NEWMHP)
 Q
 ;
DEL(MHP) ;
 Q:'$G(MHP)
 N CD,NM,MH,DESC,GR,SHOW
 D GL
 D PUT^%W3DEB("W3MHPSHA-DEL","MHP=MHP & GL = GL")
 Q:'$G(MHP)
 I MHP D
 .K @$$GLMHP@(MHP)
 K @GL
 Q
 ;
MVPR2MHP(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 D PUT^%W3DEB("W3MHPSHA-MVPR2MHP","PRM=PRM & GL=GL")
 S PRM=$E(PRM,1,$L(PRM)-1)
 S PRM=$P(PRM,";",2,$L(PRM,";"))
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:$D(@GL@(CD))
 .S @GL@(CD)=""
 .S OK=1
 Q OK
 ;
MVMHP2PR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 D PUT^%W3DEB("W3MHPSHA-MVMHP2PR","PRM=PRM & GL=GL")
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
 W "<select ",!
 W " id=""grprt"""
 W " onChange=""ShowPrt()""",!
 W ">",!
 I '$$^W4MUCHIT D
 .W "<option value=""ALL"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 ;
 D ^W4ABCKVZ
 N NN,II,N S N="",II=0 F  S N=$O(@$$TMPABC^W4ABCKVZ@(N)) Q:N=""  D
 .S NN=$G(^(N)) Q:NN=""
 .;;I $G(@$$^W4GL("W3SUG")@(NN))=0 Q
 .S II=II+1
 .W "<option value="""_NN_""""
 .I NN=$$^W3FRSTGR W " selected=""selected"""
 .W " >"_$$^W3SHOWKV(NN)_"</option>",!
 W "</select>",!
 Q
 ;
 ;
MHP(MHP) ;
 W "<table width=""100%"" border=""0"" cellpadding=""0"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "<tr>"
    W "  <td width=""20%""> "_$$^%W1DICT("PRICELISTNUMBER")_"</td>",!
    W "  <td width=""25%"">"
    W "   <input type=""text"" id=""mhp""  maxlength=""5"" size=""3"""
    W "    value="""_$G(MHP)_""" onClick=""this.select()"" onChange=""ChangeMhp()"" />"
    W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" "
    W " "_$$^W4TOUCH_"=""ChangeMhp()"" />",!
    W "  </td>",!
    W "  <td "_$$^%W1ALIGN_" ><input type=""text"" id=""mhp1"" size=""24"" value="""_$$H2U^%L1FRM($$MHPNAME($G(MHP)))_""" onChange=""SetChn()"" >",!
    W "  </td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
HZGMHP(NN) ;
 S II=II+1
 W "<option value="""_NN_""""
 I II=1 W " selected=""selected"""
 W " >"_NN_"&nbsp;"_$J($$H2U^%L1FRM($$MHPNAME(NN)),20)_"</option>",!
 Q
 ;
PAR2TMP(MHP) ;
 Q:'$G(MHP)
 D GL K @GL
 M @GL=@$$GLMHP@(MHP)
 Q
 ;
SETMH(PRM) ;
 D PUT^%W3DEB("W3MHPSHA-SETMH","PRM=PRM")
 N CODP,MH
 S CODP=$P(PRM,";")
 S MH=$P(PRM,";",2)
 I CODP=""!(MH="") Q
 D GL
 S @GL@(CODP)=MH
 Q
 ;
GLMHP(STAM) ;
 Q $$^W4GL("PARSHA")
 ;
FIRSTGR(STAM) ;
 Q $O(@$$GLMHP@(""))
 ;
CAPTION(MHP) ;
 S MHP=$G(MHP)
 Q $$^%W1DICT("ITEMSPERHOUERSPRICELIST",$$MHPNAME(MHP))
 ;
MHPNAME(MHP)
 I $G(MHP)="" Q ""
 Q $P($G(@$$GLMHP@(MHP)),"\",5)
 ;
MEYOM(MHP)
 I $G(MHP)="" Q ""
 Q $P($G(@$$GLMHP@(MHP)),"\",3)
 ;
ADYOM(MHP)
 I $G(MHP)="" Q ""
 Q $P($G(@$$GLMHP@(MHP)),"\",4)
 ;
MESHAA(MHP)
 I $G(MHP)="" Q ""
 Q $P($G(@$$GLMHP@(MHP)),"\",1)
 ;
ADSHAA(MHP)
 I $G(MHP)="" Q ""
 Q $P($G(@$$GLMHP@(MHP)),"\",2)
 ;
SELDAY(PR,DAY) ;
 N ST S ST=""
 I $G(PR)="FROM" W $$^%W1DICT("FROMDAY")_" "
 I $G(PR)="TO" W $$^%W1DICT("TO_DAY")_" "
 S ST="<select id=""day"_PR_""" onChange=""SetChn()"" >"
 N I
 F I=1:1:7 D
 .S ST=ST_"<option value="""_I_""""
 .I $G(DAY),I=DAY S ST=ST_" selected=""selected"""
 .I '$G(DAY),I=1 S ST=ST_" selected=""selected"""
 .S ST=ST_" >"_$$^%W1DICT("DAY"_I)_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
SELSHAA(PR,VL) ;
 I $G(PR)="FROM" W $$^%W1DICT("MESHAA")_" "
 I $G(PR)="TO" W $$^%W1DICT("ADSHAA")_" "
 ;
 N SEL,ST S ST=""
 S ST="<select id=""hr"_PR_""" onChange=""SetChn()"" >"
 N I,J F I=0:1:23 D
 .F J=0,30,59 D
 ..I PR="FROM",J=59 Q
 ..I PR="TO",J=0 Q
 ..S SEL="" I $G(VL)'="",I=+VL,J=+$P(VL,":",2) D
 ...S SEL=" selected=""selected"" "
 ..S ST=ST_"<option value="""_I_":"_J_""" "_SEL_" >"
 ..S ST=ST_$TR($J(I,2)," ",0)_":"_$TR($J(J,2)," ",0)
 ..S ST=ST_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
DOP(SHAA) ;
 Q $TR($J($P(SHAA,":"),2)," ",0)_":"_$TR($J($P(SHAA,":",2),2)," ",0)
 ;
RANGE(MHP,PRM) ;
 I '$G(MHP) Q 0
 N A S A=$P($G(@$$GLMHP@(MHP)),"\",7)
 I 'A Q 1
 I A=1&(PRM="REST") Q 1
 I A=2&(PRM="DLV") Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
