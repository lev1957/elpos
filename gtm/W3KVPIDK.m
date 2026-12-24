W3KVPIDK ; [ 05.08.23 11:50 ] [ 19.06.23 12:24 ] [ 07.11.22 11:03 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3KVPIDK","%ARG=[%ARG")
 D GL
 I '$$MSD W " Restaurant number is not defined ! " Q
 ;
 I $D(%ARG("CDKV")) D PUT^%W1PRM("CDKV",%ARG("CDKV"))
 ;
 W "<div align=""center"" >",!
 ;
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"
  D
  .I $$MSDPRT W $$^%W1DICT("SPECIALITEMSFORREST") Q
  .I $$KVZRKZ W $$^%W1DICT("ITEMS4GRC") Q
  .W $$^%W1DICT("GROUPITEMSTABLE")
 W "</span>",!
 ; 
 W "<table id=""TblKvp"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th >"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th >"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th >"_$$^%W1DICT("PRICE")_"</th>"
 I $$MSDPRT W "<th>"_$$^%W1DICT("GROUP")_"</th>"
 W "<th >"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 ;
 N N,I
 ;
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .N SUG S SUG=$$SUG^W3KVPRT(N)
 .I $$KVZRKZ,$G(%ARG("CDKV")),A'=$G(%ARG("CDKV")) Q
 .I $$MSDPRT,$$MSDPRTN'=A Q
 .I '$$MSDPRT,'$$KVZRKZ,$G(%ARG("CDKV")),%ARG("CDKV")'=SUG Q
 .D ITGR(N)
 ;
 W "</div>",!
 Q
 ;
 ;
ITGR(N) ;
 W "<tr "
  W $$STYLE^W4PRTVW(N)
 W "id=""trkvp"_N_""" >" S I=I+1
 
 W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 
 W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 
 W "<td align=""center"">"_$J($$MH^W4P(N),2,2)_" </td>"
 I $$MSDPRT W "<td align=""center"">"_$$H2U^%L1FRM($$SUG1^W4P(N))_" </td>"
 ;
 N ID,PROC
 S ID="chkvp"_N
 S PROC="OnClickTbl('"_N_"','TblKvp','trkvp','chkvp')"
 D ^W4TDCHBX(ID,PROC)
 ;
 W "</tr>",!
 Q
 ;
 ;
GL S GL="^[$$^W3MAIN]TMPPAR($$^%W1JB)"
 Q
 ;
FIRSTGR(STAM) ;
 I $$MSDPRT Q "ALL"
 I $$KVZRKZ Q $O(@$$^W4GL("W4GRC")@(""))
 Q $$^W3FRSTGR
 ;
 ;
SAVE(PRM) ;
 N CD,NM,MH,DESC,GR,SHOW
 D GL
 D
 .I $$MSDPRT D  Q
 ..K @$$^W4GL("W4MSDPRT")
 ..M @$$^W4GL("W4MSDPRT")=@GL
 .
 .I $$KVZRKZ D  Q
 ..K @$$^W4GL("W4KVZRKZ")
 ..M @$$^W4GL("W4KVZRKZ")=@GL
 .
 .M @$$^W4GL("PAR")=@GL
 .;
 ;
 Q
 ;
 ;
MVPR2KV(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 N KV S KV=$P(PRM,";")
 S PRM=$P(PRM,";",2,$L(PRM,";"))
 N OK S OK=0
 I KV="" Q 0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .D
 ..I $$MSDPRT!$$KVZRKZ S @GL@(CD)=KV,OK=1 Q
 ..
 ..Q:'$D(@GL@(CD))
 ..S $P(@GL@(CD),"**",5)=KV,OK=1
 Q OK
 ;
 ;
MVKV2PR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D GL
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q 0
 N I,CD F I=1:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@GL@(CD))
 .I $$MSDPRT!$$KVZRKZ K @GL@(CD) S OK=1 Q
 .S $P(@GL@(CD),"**",5)="",OK=1
 Q OK
 ;
 ;
GROUP ;
 K W4ABC
 W "<select "
 ;
 I FIRSTGR="KVP" D
 .W " id=""grkvp"""
 .W " onChange=""AskSave();ShowKvp(this.value);ShowPrt()"""
 .W " >",!
 .I $$KVZRKZ S W4ABC("GL")="W4GRC"
 ;
 I FIRSTGR="ALL" D
 .W " id=""grkvp"" ",!
 .W " onChange=""AskSave(true);ShowKvp(this.value)"
 .I $$MSDPRT W ";ShowPrt(this.value)"
 .W """ "
 .W " >"
 .I $$^W4MUCHIT Q
 .W "<option value=""ALL"" selected=""selected"" >"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 ;
 I FIRSTGR="KVPRT" D
 .W " id=""grprt"""
 .W " onChange=""ShowPrt(this.value)"""
 .W " >"
 .I '$$KVZRKZ W "<option value=""NO"" "_$S($$MSDPRT:"",1:"selected=""selected"" ")_" >"_$$^%W1DICT("NOGROUP")_"</option>",!
 .I '$$^W4MUCHIT W "<option value=""ALL"" "_$S($$MSDPRT:" selected=""selected"" ",1:"")_">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 .D
 ..I $$MSDPRT!$$KVZRKZ D PUT^%W1PRM("KV","ALL") Q
 ..D PUT^%W1PRM("KV","NO")
 ;
 D ^W4ABCKVZ
 ;
 N N,II S N="",II=0 F  S N=$O(@$$TMPABC^W4ABCKVZ@(N)) Q:N=""  D
 .S NN=$G(^(N)) Q:NN=""
 .S II=II+1
 .W "<option value="""_NN_""""
 .I $G(FIRSTGR)="KVP",NN=$$CURGR D
 ..W " selected=""selected"""
 .N W3SHOWKV S W3SHOWKV("GL")=$G(W4ABC("GL"))
 .W " >"_$$^W3SHOWKV(NN)_"</option>",!
 ;
 W "</select>",!
 Q
 ;
 ;
PAR2TMP ;
 D GL K @GL
 D
 .I $$MSDPRT M @GL=@$$^W4GL("W4MSDPRT") Q
 .I $$KVZRKZ M @GL=@$$^W4GL("W4KVZRKZ") Q
 .M @GL=@$$^W4GL("PAR")
 Q
 ;
 ;
MSDPRT(STAM) ;
 I $G(%ARG("MSDPRT")) Q $G(%ARG("MSDPRT"))
 I $$GETP^%W1PRM("MSDPRT") Q $$GETP^%W1PRM("MSDPRT")
 Q 0
 ;
MSDPRTN(STAM)
 Q +$P($$MSDPRT,";",2)
 ;
KVZRKZ(STAM) ;
 I $G(%ARG("KVZRKZ")) Q $G(%ARG("KVZRKZ"))
 I $$GETP^%W1PRM("KVZRKZ") Q $$GETP^%W1PRM("KVZRKZ")
 Q 0
 ;
SELMSD ;
 N ST
 S ST=""
 N MSDR S MSDR=+$$MSDR^W4PRM
 S ST=ST_"<select id=""rest"" "
 S ST=ST_" onChange=""SetRest(this)"" "
 S ST=ST_">"
 S ST=ST_"<option value=""0"" "_$$SELECTED(0)_">"_$$^%W1DICT("CHOICEREST")_"</option>"
 N N S N="" F  S N=$O(^[$$^W3MAIN]W3MSDR(MSDR,N)) Q:N=""  D
 .I $$DLVWEB^W4DLVCSR,+MSDR=+N Q
 .S ST=ST_"<option value="""_N_""" "
 .S ST=ST_$$SELECTED(N)
 .S ST=ST_">"_$$NAME^W3MSD(N)_"</option>"
 S ST=ST_"</select>"
 W ST,! 
 Q 
 ;
 ;
SELECTED(REST) ;
 I +REST=$$MSDPRTN Q " selected=""selected"" "
 Q ""
 ;
MSD(STAM) ;
 I $G(%ARG("MSD")) Q %ARG("MSD")
 I $$GETP^%W1PRM("MSD") Q $$GETP^%W1PRM("MSD")
 Q 0
 ;
CURGR(STAM) ; 
 I $G(%ARG("CDKV")) Q %ARG("CDKV")
 Q $$^W3FRSTGR
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
