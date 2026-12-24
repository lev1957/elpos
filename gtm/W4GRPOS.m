W4GRPOS ; [ 05.08.23 06:52 ] [ 16.06.22 14:41 ] [ 10.08.21 12:05 ] 
 N (JB,%ARG)
 S JB=+$G(JB)
 S SRCH="",%ARG("CDKV")=""
 S SUGS=$$SUGS
 I $G(JB)="" W " JB number is not defined ! " Q
 ;
 W "<div id=""maindiv"" align=""center"" >",!
 W "<table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""80%"">",!
 ;
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 S NMCD="GROUPCODE"
 S NMNM="GROUPNAME"
 ;
 W "<th width=""8%"">"_$$^%W1DICT(NMCD)_"</th>"
 W "<th width=""25%"">"_$$^%W1DICT(NMNM)_"</th>"
 W "<th width=""60%"">"_$$^%W1DICT($$DEF)_"</th>"
 W "<th width=""7%"">"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 ;
 N N,NN,I
 D GLP
 ;
 N I S I=0
 K @GLP
 S SORT=$G(%ARG("SORT"))
 D
 .I SORT=1!'SORT D  Q
 ..S N="" F  S N=$O(@$$GL@(N)) Q:N=""  D LINE(N)
 .;
 .I SORT=2 D  Q
 ..N VRM S VRM=$$^W4MAIN("VRM") K @VRM
 ..N K
 ..S N="",K=0 F  S N=$O(@$$GL@(N)) Q:N=""  D
 ...N NM S NM=$G(^(N))
 ...N IND S IND=$E($$INV^%L1FRM(NM),1,10)
 ...S IND=IND_$J("",10-$L(IND))
 ...F J=1:1 Q:'$D(@VRM@(IND_J))
 ...S @VRM@(IND_J)=N
 ..S N="" F  S N=$O(@VRM@(N)) Q:N=""  S N1=$G(^(N)) D LINE(N1)
 .;
 .I SORT=3 D
 ..N NOM
 ..S N="" F  S N=$O(@$$^W4GL("P1KVZSID")@(N)) Q:N=""  S NOM=$G(^(N)) D LINE(NOM)
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
LINE(N) ;
 I $$GL["PARSUG",'$$^W4VWGR(N) Q
 W "<tr "
  W " id=""tr"_N_""" "
  W ">" S I=I+1
  W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
  W "<td align=""center"">&nbsp;"_$$NAME(N)_"&nbsp;</td>"
  W "<td align=""center"">",!
   I '$$SUGS S POS="" F  S POS=$O(@$$^W4PLUK@(POS)) Q:POS=""  D
   .I $G(^(POS))="",$G(@$$^W4GL("PLUK")@(POS,"LP"))="" Q
   .D POS(N,POS)
   I $$SUGS S SUG="" F  S SUG=$O(@$$^W4GL("SUGS")@(SUG)) Q:SUG=""  D POS(N,SUG)
  W "</td>"
  W "<td align=""center"">"
   W "<input type=""checkbox"" disabled=""disabled"" id=""chn"_N_""" >"
  W "</td>"
 W "</tr>",!
 Q
 ;
SAVEND(PRM) ;
 D GLP
 S PRM=$G(PRM)
 N KV,GRMDP
 S KV=$P(PRM,"^") Q:KV=""
 S GRNOPOS=$P(PRM,"^",2,20)
 ;
 D PUTGRNOPOS(KV,GRNOPOS)
 Q
 ;
GLP S GLP="^[$$^W3MAIN]TMPGR(JB)"
 Q
 ;
 ;
POS(N,POS) ;
 W "<span id=""nom"_N_"_"_POS_""" "
 W " style=""color:"_$S($$GRNOPOS(N,POS):"pink",1:"")_""" "
 W " onMouseOver=""ShowPos(this,event)"" "
 W " onMouseOut=""ClosePos()"" "
 W ">"_POS_"</span>"
 W "<input type=""checkbox"" id=""pos"_N_"_"_POS_""" "
 W $S($$GRNOPOS(N,POS):"",1:"checked=""checked"" ")
 W " name=""posn"_N_""" "
 W " onClick=""OnClickPos('"_N_"','"_POS_"')"" "
 W " /> "
 Q
 ;
OPTNAME(N) ;
 I $$SUGS Q "GROUPTABLEKINDSTABLE"
 Q "GROUPPOSITIONSTABLE"
 ;
GL(STAM) ;
 Q $$^W4GL("PARSUG")
 ;
NAME(N) ;
 Q $$^W3SHOWKV(N)
 ;
NP(STAM) ;
 I $$SUGS Q 9
 Q 8
 ;
GRNOPOS(GR,POS) ;
 I $G(GR)="" Q ""
 N MPOS S MPOS=$P($G(@$$GL@(GR,1)),"\",$$NP)
 I '$G(POS) Q MPOS
 I ("^"_MPOS_"^")[("^"_POS_"^") Q 1
 Q 0
 ;
PUTGRNOPOS(GR,VL) ;
 Q:$G(GR)=""
 S $P(@$$GL@(GR,1),"\",$$NP)=VL
 Q
 ;
SORT ;
 W "<select id=""sort"" onChange=""Sort()"" >",!
  W "<option value=""1"" "_$$SELECTED(1)_">"_$$^%W1DICT("NUMBERSORT")_"</option>",!
  W "<option value=""2"" "_$$SELECTED(2)_">"_$$^%W1DICT("ABCSORT")_"</option>",!
  W "<option value=""3"" "_$$SELECTED(3)_">"_$$^%W1DICT("GROUPORDERSORT")_"</option>",!
 W "</select>",!
 Q
 ;
SELECTED(SORT) ;
 I $G(%ARG("SORT"))=SORT Q " selected=""selected"" "
 Q ""
 ;
DEF(STAM) ;
 I $$SUGS Q "TABLEKINDS"
 Q "POSITIONS"
 ;
SUGS(STAM) ;
 Q $$GETP^%W1PRM("SUGS")
 
 
 
 
 
 
 
 
 
