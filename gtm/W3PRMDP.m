W3PRMDP ; [ 05.08.23 06:41 ] [ 03.08.23 05:15 ] [ 02.08.23 15:18 ] 
 N (JB,%ARG)
 S JB=+$G(JB)
 I $G(%ARG("GRMDP")) D PUT^%W1PRM("GRMDP",%ARG("GRMDP"))
 S SRCH=$G(%ARG("SRCH"))
 I $$GRMDP S SRCH="",%ARG("CDKV")=""
 D KILL^%W3DEB("W3PMDP")
 D PUT^%W3DEB("W3PRMDP","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 I '$$GRMDP,'$D(%ARG("CDKV")) W " Group number is not defined ! " Q
 ;
 W "<div id=""maindiv"" align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 S GL=$$GL
 I GL["PARSUG" D
 .D SORTSUG^W4SPIDK("parent.rep")
 .W "<br><br>"
 ;
 W $$^%W1DICT("PRINTERCONDITIONSIGNES1"),"<br><BR>",!
 W $$^%W1DICT("PRINTERCONDITIONSIGNES2"),"<br>",!
 W $$^%W1DICT("PRINTERCONDITIONSIGNES3"),"<br>",!
 W "<br>"
 ;
 D PUT^%W1PRM("CDKV",%ARG("CDKV"))
 W $$^W4DVTBFX("77%"),!
 W "<table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""80%"">",!
 ;
 W "<thead class=""hdfix"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 S NMCD=$S($$GRMDP:"GROUPCODE",1:"ITEMCODE")
 S NMNM=$S($$GRMDP:"GROUPNAME",1:"ITEMNAME")
 ;
 W "<th width=""10%"">"_$$^%W1DICT(NMCD)_"</th>"
 W "<th width=""50%"">"_$$^%W1DICT(NMNM)_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("PRINTERS")_"</th>"
 W "</tr>",!
 W "</thead>",!
 ;
 N N,NN,I
 D GLP
 ;
 N GLOBT S GLOBT=GL
 I GL["PARSUG" S GLOBT=$$CRGLOBT^W4SPIDK(GL)
 ;
 N I S I=0
 K @GLP
 ;
 S N0="" F  S N0=$O(@GLOBT@(N0)) Q:N0=""  D
 .S N=N0
 .I $G(%ARG("SORT"))=2!($G(%ARG("SORT"))=3) S N=$G(@GLOBT@(N0))
 .I $G(%ARG("CDKV")),$$SUG^W4P(N)'=%ARG("CDKV") Q
 .I $L($G(SRCH)),'$$^W1SRCH(SRCH,N) Q
 .
 .W "<tr "
 . I '$$GRMDP W $$STYLE^W4PRTVW(N)
 . W ">" S I=I+1
 . W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 . W "<td align=""center"">&nbsp;"_$$NAME(N)_"&nbsp;</td>"
 . S MDPS=$$PRINT(N)
 . I MDPS?1N.N S MDPS=MDPS_" "_$$H2U^%L1FRM($G(@$$^W4GL("W4MDP")@(MDPS)))
 . W "<td align=""center"" >"
 . W "<input type=""text"" size=""20"" id=""prn"_N_""" "
 . W " onChange=""SetMdp(this)"" dir=""LTR"" align=""center"" "
 . W " value="""_MDPS_""" />",!
 .   W "&nbsp;<img id=""filter"_N_""" src=""w3filter.jpg"" "
 .   W " onClick=""Find('prn"_N_"','W4MDP')"" >",!
 . W "</td>",!
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 W "</div>",!
 ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMT")
 ;
 I $$KBVRT^W4PRM D ^W4KBABCL
 Q
 ;
 ;
SAVEND(PRM) ;
 D GLP
 S PRM=$G(PRM)
 N KV,GRMDP
 S KV=$P(PRM,";")
 S GRMDP=$P(PRM,";",2,20)
 N A,N S N="" F  S N=$O(@GLP@(N)) Q:N=""  D
 .S A=$G(^(N))
 .I '$$GRMDP D  Q
 ..S @$$^W4GL("PAR")@(N)=A Q
 .D PUTGRMDP(N,$$SPA^%L1FRM($P(A,"**",11)))
 ;
 I '$$GRMDP,$G(KV) D PUTGRMDP(KV,GRMDP)
 K @GLP
 Q
 ;
GLP S GLP="^[$$^W3MAIN]TMPPAR(JB)"
 Q
 ;
 ;
GROUP ;
 W "<select "
 ;
 W " id=""grkvp"""
 W " onChange=""AskSave();ShowKvp(this.value);HdRefresh()"""
 W " >",!
 I '$$^W4MUCHIT D
 .W "<option value=""ALL"" >"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 ;
 D
 .D ^W4ABCKVZ
 .N N,II S N="",II=0 F  S N=$O(@$$TMPABC^W4ABCKVZ@(N)) Q:N=""  D
 ..S NN=$G(^(N)) Q:NN=""
 ..D OPT(NN)
 ;
 W "</select>",!
 Q
 ;
 ;
FIRSTGR(STAM) ;
 Q $$^W3FRSTGR
 ;
SETMDP(PRM) ;
 D PUT^%W3DEB("W3PRMDP-SETMDP","PRM=PRM")
 N CD,GLP,VL
 D GLP
 S @GLP=0
 S CD=$P(PRM,"~")
 S CD=$P(CD,"prn",2) I 'CD Q 0
 S VL=$P(PRM,"~",2)
 S VL=$$SPA^%L1FRM(VL)
 S VL=$P(VL," ") I VL="" Q "<PUSTO>"
 ;
 I '$$GRMDP S @GLP@(CD)=$G(@$$^W4GL("PAR")@(CD))
 ;
 S $P(@GLP@(CD),"**",11)=$$SPA^%L1FRM($$FUNC^%UCASE(VL))
 S @GLP=0
 N NMDP S NMDP=$G(@$$^W4GL("W4MDP")@(VL))
 Q VL ;_" "_$$H2U^%L1FRM(NMDP)
 ;
 ;
OPTNAME(N) ;
 I $$GRMDP Q "GROUPPRINTERSTABLE"
 Q "ITEMSPRINTERSTABLE"
 ;
GRMDP(STAM) ;
 I $G(%ARG("GRMDP")) Q 1
 I $$GETP^%W1PRM("GRMDP") Q 1
 Q 0
 ;
GL(STAM) ;
 I $$GRMDP Q $$^W4GL("PARSUG")
 Q $$^W4GL("PAR")
 ;
NAME(N) ;
 I $$GRMDP Q $$^W3SHOWKV(N)  ;;$$H2U^%L1FRM($G(@$$GL@(N)))
 Q $$H2U^%L1FRM($$SHEM^W4P(N))
 ;
PRINT(N) ;
 I $$SUPER^W3PRM Q 0
 I $$GRMDP Q $$GRPRINT(N)
 Q $$PRINT^W4P(N)
 ;
GRPRINT(GR) ;
 I $G(GR)="" Q ""
 Q $P($G(@$$^W4GL("PARSUG")@(GR,1)),"\",7)
 ;
PRINTG(PAR) ;
 I $G(PAR)="" Q ""
 N SUG S SUG=$$SUG^W4P(PAR)
 I SUG="" Q ""
 Q $$GRPRINT(SUG)
 ;
PRINTIG(PAR) ;
 I $G(PAR)="" Q ""
 N PRINT S PRINT=$$PRINT^W4P(PAR)
 I PRINT="G" Q $$PRINTG(PAR)
 Q PRINT
 ;
PUTGRMDP(GR,VL) ;
 Q:$G(GR)=""
 S $P(@$$^W4GL("PARSUG")@(GR,1),"\",7)=VL
 Q
 ;
OPT(NN) ; 
 S II=II+1
 W "<option value="""_NN_""""
 D
 .I $G(%ARG("CDKV")),NN=%ARG("CDKV") W " selected=""selected""" Q
 .I '$G(%ARG("CDKV")),NN=$$FIRSTGR W " selected=""selected"""
 ;;W " >"_$S('$G(%ARG("ABCKV")):NN_" ",1:"")_$$^W3SHOWKV(NN)_"</option>",!
 W " >"_$$^W3SHOWKV(NN)_"</option>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
