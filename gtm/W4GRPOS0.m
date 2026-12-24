W4GRPOS ; [ 01.01.16 14:34 ] [ 31.12.15 18:20 ] [ 30.12.15 05:24 ]
 N (JB,%ARG)
 S JB=+$G(JB)
 S SRCH="",%ARG("CDKV")=""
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
 W "<th width=""10%"">"_$$^%W1DICT(NMCD)_"</th>"
 W "<th width=""50%"">"_$$^%W1DICT(NMNM)_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("POSITIONS")_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("CHANGED")_"</th>"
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
 W "<tr "
  W " id=""tr"_N_""" "
  W ">" S I=I+1
  W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
  W "<td align=""center"">&nbsp;"_$$NAME(N)_"&nbsp;</td>"
  W "<td align=""center"">",!
   S POS="" F  S POS=$O(@$$^W4PLUK@(POS)) Q:POS=""  D
  . W "<span id=""nom"_N_"_"_POS_""" "
  . W " style=""color:"_$S($$GRNOPOS(N,POS):"pink",1:"")_""" "
  . W " onMouseOver=""ShowPos(this,event)"" "
  . W " onMouseOut=""ClosePos()"" "
  . W ">"_POS_"</span>"
  . W "<input type=""checkbox"" id=""pos"_N_"_"_POS_""" "
  . W $S($$GRNOPOS(N,POS):"",1:"checked=""checked"" ")
  . W " name=""posn"_N_""" "
  . W " onClick=""OnClickPos('"_N_"','"_POS_"')"" "
  . W " /> "
  W "</td>"
  W "<td><input type=""checkbox"" disabled=""disabled"" id=""chn"_N_""" ></td>"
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
 I GRNOPOS'?.P D PUTGRNOPOS(KV,GRNOPOS)
 Q
 ;
GLP S GLP="^[$$^W3MAIN]TMPGR(JB)"
 Q
 ;
 ;
OPTNAME(N) ;
 Q "GROUPPOSITIONSTABLE"
 ;
GL(STAM) ;
 Q $$^W4GL("PARSUG")
 ;
NAME(N) ;
 Q $$^W3SHOWKV(N)
 ;
GRNOPOS(GR,POS) ;
 I $G(GR)="" Q ""
 N MPOS S MPOS=$P($G(@$$GL@(GR,1)),"\",8)
 I '$G(POS) Q MPOS
 I ("^"_MPOS_"^")[("^"_POS_"^") Q 1
 Q 0
 ;
PUTGRNOPOS(GR,VL) ;
 Q:$G(GR)=""
 S $P(@$$^W4GL("PARSUG")@(GR,1),"\",8)=VL
 Q
 ;
SORT ;
 W "<select id=""sort"" onChange=""Sort()"" >",!
  W "<option value=""1"">"_$$^%W1DICT("NUMBERSORT")_"</option>",!
  W "<option value=""2"">"_$$^%W1DICT("ABCSORT")_"</option>",!
  W "<option value=""3"">"_$$^%W1DICT("GROUPORDERSORT")_"</option>",!
 W "</select>",!
 Q
