W3PARLKH ; [ 09.11.26 09:13 ] [ 20.05.26 18:42 ] [ 18.05.26 11:50 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3PARLKH","%ARG=[%ARG")
 D GL
 ;
 S LKH=$G(%ARG("LKH")) Q:'LKH
 I $D(%ARG("LKH")) D PUT^%W1PRM("LKH",%ARG("LKH"))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 D EX
 ;
 W "<table id=""caption"" width=""90%"" >",!
  W "<tr>",!
   W "<td style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_";width:80%"" >"
     W $$CAPTION(LKH)
   W "</td>",!
   W "<td>"
    W $$^%W1DICT("BEFORETAX")_"&nbsp;"
    W "<input type=""checkbox"" id=""lmam"" onClick=""ClickLMam()"" "_$S($G(%ARG("LMAM")):"checked=""checked"" ",1:"")_" />"
   W "</td>"
  W "</tr>"
 W "</table>",!
 ;
 W $$^W4DVTBFX("90%")
 W "<table dir="""_$$^%W1DIR_""" id=""TblLkP"" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"">",!
 W "<thead class=""hdfix"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""20%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th width=""20%"">"_$$^%W1DICT("NORMALPRICE")_"</th>"
 W "<th width=""20%"">"_$$^%W1DICT("CUSTOMERPRICE")_"</th>"
 W "<th width=""20%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 W "</thead>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .W "<tr id=""trlkp"_N_""" "
 . W $$STYLE^W4PRTVW(N)
 .W ">" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 .
 .N MH S MH=$$MH^W4P(N)
 .I $$LMAM,$$AHMAM S MH=MH*100/(100+$$AHMAM)
 .W "<td align=""center"">"_$J(MH,2,2)_" </td>"
 .S BGR="white"
 .N MHLK S MHLK=$G(@GL@(N)) I MHLK="" S MHLK=$$^%W1DICT("NORMAL"),BGR="yellow"
 .I MHLK S MHLK=$J(MHLK,2,2)
 .I $$LMAM,$$AHMAM,MHLK S MHLK=$J(MHLK*100/(100+$$AHMAM),2,2) S @GL@(N)=MHLK
 .
 .W "<td align=""center""><input style=""background-color:"_BGR_""" type=""text"" id=""mhlkh"_N_""" size=""6"" maxlength=""7"" value="""_MHLK_""" onClick=""this.select()"" onKeyUp=""parent.CustomerPrice('"_N_"',this.value)""></td>"
 .
 .N ID,PROC S ID="chlkp"_N
 .S PROC="OnClickTbl('"_N_"','TblLkP','trlkp','chlkp')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 W "</div>",!
 Q
 ;
GL S GL="^[$$^W3MAIN]TMPPAR($$^%W1JB)"
 Q
 ;
SAVE(NEWLKH) ;
 N CD,NM,MH,DESC,GR,SHOW
 D GL
 N OLDLKH S OLDLKH=$$GET^%W1PRM("LKH")
 ;
 D PUT^%W3DEB("W3PARLKH-SAVE","OLDLKH=OLDLKH & NEWLKH=NEWLKH & GL = GL")
 I OLDLKH D
 .K @$$^W4GL($$GLOBNAME)@(OLDLKH)
 .N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..N VL S VL=$$SPA^%L1FRM($G(^(N)))
 ..S VL=$TR(VL,",",".")
 ..S VL=$$SPA^%L1FRM(VL)
 ..I $$LMAM S VL=$J(VL*(100+$$AHMAM)*.01,2,2)
 ..I $$ISNUM^%L1FRM(VL) D
 ...S @$$^W4GL($$GLOBNAME)@(OLDLKH,N)=+VL
 K @GL
 I $G(NEWLKH) D PAR2TMP(NEWLKH)
 Q
 ;
PLUSMAM ;
 D GL
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .N VL S VL=$$SPA^%L1FRM($G(^(N)))
 .S VL=$TR(VL,",",".")
 .S VL=$$SPA^%L1FRM(VL)
 .S VL=$J(VL*(100+$$AHMAM)*.01,2,2)
 .S @GL@(N)=VL
 Q
 ;
DEL(LKH) ;
 Q:'$G(LKH)
 N CD,NM,MH,DESC,GR,SHOW
 D GL
 D PUT^%W3DEB("W3PARLKH-DEL","LKH=LKH & GL = GL")
 Q:'$G(LKH)
 I LKH D
 .K @$$^W4GL($$GLOBNAME)@(LKH)
 K @GL
 Q
 ;
MVPR2LK(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 D PUT^%W3DEB("W3PARLKH-MVPR2LK","PRM=PRM & GL=GL")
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
MVLK2PR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 D PUT^%W3DEB("W3PARLKH-MVLK2PR","PRM=PRM & GL=GL")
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
GROUP ;
 I FIRSTGR="LKH",'$$SMALL,'$$SLK,'$G(%ARG("MHONLY")) D CUSTOMINPUT Q
 ;
 W "<select "
 ;
 I FIRSTGR="KVPRT" D
 .W " id=""grprt"""
 .W " onChange=""ShowPrt()"" >",!
 .I '$$^W4MUCHIT D
 ..W "<option value=""ALL"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 .
 .D ^W4ABCKVZ
 .N NN,II,N S N="",II=0 F  S N=$O(@$$TMPABC^W4ABCKVZ@(N)) Q:N=""  D
 ..S NN=$G(^(N)) Q:NN=""
 ..S II=II+1
 ..W "<option value="""_NN_""""
 ..I NN=$$^W3FRSTGR W " selected=""selected"""
 ..W " >"_$$^W3SHOWKV(NN)_"</option>",!
 ;
 ;
 I FIRSTGR="LKH" D
 .W " id=""lkh"""
 .W " onChange=""AskSave();ShowLkP(this.value);ShowPrt()"""
 .W " >",!
 .D GLLK
 .
 .I '$$SLK D
 ..I $G(%ARG("MHONLY"))!$$SMALL D
 ...N NN,II S NN=$S($G(%ARG("MHONLY")):"",1:999),II=0
 ...N GL S GL="LKH" I $G(%ARG("MHONLY")) S GL="PARLKH"
 ...D SHOWLKH(GL,NN)
 ..
 .
 .I $$SLK D
 ..I '$G(%ARG("MHONLY")) D
 ...N NN,II S II=0
 ...D SHOWSLK("SUGL")
 ..
 ..I $G(%ARG("MHONLY")) D
 ...N NN,II S II=0
 ...D SHOWSLK("PARSLK")
 ;
 ;
 W "</select>",!
 Q
 ;
HZGLKH(NN,NN1) ;
 S II=II+1
 I '$D(NN1) S NN1=NN
 W "<option value="""_NN_""""
 I II=1 W " selected=""selected"""
 W " >"_NN1_"&nbsp;"_$J($$H2U^%L1FRM($$LKH^W4L(NN)),20)_"</option>",!
 Q
 ;
HZGSLK(NN,NN1) ;
 I '$D(NN1) S NN1=NN
 S II=II+1
 W "<option value="""_NN_""""
 I II=1 W " selected=""selected"""
 W " >"_NN1_"&nbsp;"_$J($$H2U^%L1FRM($G(@$$^W4GL("SUGL")@(NN))),20)_"</option>",!
 Q
 ;
PAR2TMP(LKH) ;
 Q:'$G(LKH)
 D GL K @GL
 M @GL=@$$^W4GL($$GLOBNAME)@(LKH)
 I $$LMAM D
 .N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..N MHLK S MHLK=$J($G(^(N))*100/(100+$$AHMAM),2,2)
 ..S @GL@(N)=MHLK
 Q
 ;
FIRSTGR(STAM) ;
 N N,GLLK
 D GLLK
 I '$$SLK S N=999 F  S N=$O(@GLLK@(N)) Q:N=""  I $$MAZAV^W4L(N) Q
 I $$SLK S N=$O(@$$^W4GL("SUGL")@(""))
 Q N
 ;
SETMH(PRM) ;
 D PUT^%W3DEB("W3PARLKH-SETMH","PRM=PRM")
 N CODP,MH
 S CODP=$P(PRM,";")
 S MH=$P(PRM,";",2)
 I CODP=""!(MH="") Q
 D GL
 S @GL@(CODP)=MH
 Q
 ;
SLK(STAM) ;
 I $$GET^%W1PRM("SLK") Q 1
 Q 0
 ;
CUSTOMINPUT ;
 N GLLK D GLLK
 S:'$D(LKH) LKH=$O(@GLLK@(999))
 W "<table width=""100%"" border=""0"" cellpadding=""0"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
  W "<tr valign=""top"">"
     W "  <td width=""15%""> "_$$^%W1DICT("CUSTOMNUMBER")_"</td>",!
     W "  <td width=""30%""><input type=""text"" id=""lkh""  maxlength=""11"" size=""10"" value="""_LKH_""" onClick=""this.select()"" onKeyUp=""ChangeCd()"" onChange=""AskSave();Find('lkh','lkh','LKH','600px','120px')"" >",!
      W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" onClick=""Find('lkh','lkh','LKH','600px','120px')"" >",!
     W "  </td>",!
     W "  <td width=""8%"" >"_$$^%W1DICT("NAME")_"</td>",!
     W "  <td "_$$^%W1ALIGN_" ><input type=""text"" id=""lkh1"" readonly=""readonly"" size=""24"" value="""_$$H2U^%L1FRM($$LKH^W4L(LKH))_""">",!
     W "  </td>",!
  W "</tr>",!
  W "<tr>"
  W " <td colspan=""4"">"
   W $$^%W1DICT("SHOWCUSTOMERSWITHPRICESLISTONLY")
   W "&nbsp;<input type=""checkbox"" id=""mhonly"""
   W $S($G(%ARG("MHONLY")):"checked=""checked""",1:"")
   W " onChange=""PageReload()"""
  W " </td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
SMALL(STAM) ;
 N N,I S N=999,I=0
 N GLLK D GLLK
 F I=1:1 S N=$O(@GLLK@(N)) Q:N=""
 I I>20 Q 0
 Q 1
 ;
GLOBNAME(STAM) ;
 I $$SLK Q "PARSLK"
 Q "PARLKH"
 ;
CAPTION(LKH) ;
 S LKH=$G(LKH)
 I LKH="" S PRM=";"
 I LKH'="",$$SLK S PRM=LKH_"<>"_$G(@$$^W4GL("SUGL")@(LKH))
 I LKH'="",'$$SLK S PRM=LKH_"<>"_$$LKH^W4L(LKH)
 ;
 I '$$SLK Q $$^%W1DICT("CUSTOMERPRICESLIST",PRM)
 Q $$^%W1DICT("CUSTOMERSGROUPITEMSPRICESLIST",PRM)
 ;
GLLK N GL D GL^W3L S GLLK=GL
 Q
 ;
SHOWLKH(GLNAME,BG) ;
 S BG=$G(BG)
 N NN,II S NN=BG,II=0
 ;
 I $G(%ARG("ABC")) D  Q
 .N GLVRM S GLVRM=$$^W4MAIN("VRM")
 .K @GLVRM
 .F  S NN=$O(@$$^W4GL(GLNAME)@(NN)) Q:NN=""  D
 ..N NM
 .. S NM=$$LKH^W4L(NN) Q:NM=""
 ..N IND S IND=$$^W4ABCIND(NN,NM) Q:IND=""
 ..S @GLVRM@(IND)=NN
 .F  S NN=$O(@GLVRM@(NN)) Q:NN=""  D
 ..N LK S LK=$G(^(NN))
 ..D HZGLKH(LK,"")
 .K @GLVRM
 ;
 F  S NN=$O(@$$^W4GL(GLNAME)@(NN)) Q:NN=""  D HZGLKH(NN)
 Q
 ;
 ;
SHOWSLK(GLNAME) ;
 N NN,II S NN="",II=0
 ;
 I $G(%ARG("ABC")) D  Q
 .N GLVRM S GLVRM=$$^W4MAIN("VRM")
 .K @GLVRM
 .F  S NN=$O(@$$^W4GL(GLNAME)@(NN)) Q:NN=""  D
 ..N NM
 ..S NM=$G(@$$^W4GL("SUGL")@(NN)) Q:NM=""
 ..N IND S IND=$$^W4ABCIND(NN,NM) Q:IND=""
 ..S @GLVRM@(IND)=NN
 .F  S NN=$O(@GLVRM@(NN)) Q:NN=""  D
 ..N LK S LK=$G(^(NN))
 ..D HZGSLK(LK,"")
 .K @GLVRM
 ;
 F  S NN=$O(@$$^W4GL(GLNAME)@(NN)) Q:NN=""  D HZGSLK(NN)
 Q
 ;
 ;
EX ; 
 N N,I,GLEX,MH,MHLK,ST
 S %W1PCEX("NOHD")=""
 S %W1PCEX("NOHD1")=""
 S GLEX=$$^%W1GLPRM K @GLEX
 ;
 S ST="ewll xign*libx xign*hixt my*cew"
 S ST=$$INVD^%L1FRM(ST,"*")
 S @GLEX@("GLOUT",1)=ST
 S N="",I=1 F  S N=$O(@GL@(N)) Q:N=""  D
 .N MH S MH=$J($$MH^W4P(N),2,2)
 .S ST=N_"*"_$$SHEM^W4P(N)_"*"_MH
 .N MHLK S MHLK=$G(@GL@(N)) S:MHLK="" MHLK=MH
 .S ST=ST_"*"_$J(MHLK,2,2)
 .S I=I+1,@GLEX@("GLOUT",I)=ST
 ;
 D DIVEXC^%W1PC1("W3PARLKH","%W1PCEX")
 Q 
 ;
LMAM() 
 Q $$GETP^%W1PRM("LMAM")
 ; 
AHMAM() ; 
 Q $G(@$$^W4PRM@("MAM")) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

