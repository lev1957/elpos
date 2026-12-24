W4MVCHR ; [ 02.08.23 17:09 ] [ 28.04.20 10:18 ] [ 19.11.17 18:19 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 W "<div align=""center"" >",!
 W $$^W4DVTBFX("94%"),!
 W "<table id=""TblMvc"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" >",!
 W "<thead class=""hdfix"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 ;
 W "<th >&nbsp;</th>"
 W "<th >"_$$^%W1DICT("FROMGROUP")_"</th>"
 W "<th >"_$$^%W1DICT("TOGROUP")_"</th>"
 W "<th >"_$$^%W1DICT("FROMWEEKDAY")_"</th>"
 W "<th >"_$$^%W1DICT("TOWEEKDAY")_"</th>"
 W "<th >"_$$^%W1DICT("MESHAA")_"</th>"
 W "<th >"_$$^%W1DICT("ADSHAA")_"</th>"
 W "<th >"_$$^%W1DICT("KINDOFTABLE")_"</th>"
 W "<th >"_$$^%W1DICT("CUSTGROUP")_"</th>"
 W "<th >"_$$^%W1DICT("DIAP")_"</th>"
 W "<th >"_$$^%W1DICT("DISCPERCENT")_"</th>"
 W "</tr>",!
 W "</thead>",!
 ;
 D GLHNS
 N N,I
 S N="",I=0 F  S N=$O(@GLHNS@(N)) Q:N=""  D
 .S A=$G(^(N))
 .W "<tr id=""tr"_N_""" >",! S I=I+1
 .W "<td id=""oper"_N_""" style=""background-color:lightgray"">"
 . W $$OPER(N)
 .W "</td>",!
 .W "<td align=""center"">" W $$SELGROUP(N,"from",$$FROMGROUP(A)) W "</td>"
 .W "<td align=""center"">" W $$SELGROUP(N,"to",$$TOGROUP(A)) W "</td>"
 .W "<td align=""center"">" W $$SELDAY(N,"from",$$FROMDAY(A)) W "</td>"
 .W "<td align=""center"">" W $$SELDAY(N,"to",$$TODAY(A)) W "</td>"
 .W "<td align=""center"" dir=""LTR"">" W $$SELSHAA(N,"from",$$FROMSHAA(A)) W "</td>"
 .W "<td align=""center"" dir=""LTR"">" W $$SELSHAA(N,"to",$$TOSHAA(A)) W "</td>"
 .W "<td align=""center"">" W $$SELKINDTABLE(N,$$KINDTABLE(A)) W "</td>"
 .W "<td align=""center"">" W $$SELCUSTGROUP(N,$$CUSTGROUP(A)) W "</td>"
 .W "<td align=""center"">" W $$SELDIAP(N,$$DIAP(A)) W "</td>"
 .W "<td align=""center"">" W $$INPDISC(N,$$DISC(A)) W "</td>"
 .
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 W "</div>",!
 Q
 ;
SAVEBG(STAM) ;
 D GLHNS
 L +@GLHNS:2 E  Q 0
 K @GLHNS
 Q 1
 ;
SAVE(PRM) ;
 N GLHNS,IND
 D GLHNS
 D PRS^%L1FRM(PRM,"MEGR;ADGR;MEDAY;ADDAY;MESHAA;ADSHAA;SUGS;CUSTGR;DIAP;DISC",";")
 S IND=$O(@GLHNS@(99999),-1)+1
 I 'DISC Q 0
 N A
 S $P(A,"\",1)=MEGR
 S $P(A,"\",12)=ADGR
 S $P(A,"\",8)=MEDAY
 S $P(A,"\",9)=ADDAY
 S $P(A,"\",3)=MESHAA
 S $P(A,"\",4)=ADSHAA
 S $P(A,"\",6)=SUGS
 S $P(A,"\",10)=CUSTGR
 S $P(A,"\",14)=DIAP
 S $P(A,"\",5)=DISC
 ;
 S @GLHNS@(IND)=A
 D ^%S2GLSV(GLHNS_"("""_IND_""")",$$^W4FGIB)
 Q 1
 ;
SAVEND(PRM) ;
 D GLHNS
 S @$$^W4PRM@("MHSHAA")=$P(PRM,";")-1
 S @$$^W4PRM@("HNHTIM")=$P(PRM,";",2)-1
 S @$$^W4PRM@("TSFMVC")=$P(PRM,";",3)-1
 L -@GLHNS
 Q
 ;
OPER(N) ;
 N ST
 S ST="<span onClick=""InsertRow('"_N_"')"" style="""_$$FONTFM^W3CSS_";color:green;font-size:"_$$^W3FSZ(16)_";text-align:center;cursor:pointer"">+</span><br>"
 S ST=ST_"<span onClick=""DelRow('"_N_"')"" style="""_$$FONTFM^W3CSS_";color:red;font-size:"_$$^W3FSZ(18)_";text-align:center;cursor:pointer"">-</span>"
 Q ST
 ;
SELGROUP(N,PR,GR) ;
 N ST S ST=""
 I $G(N) S ST="<select id=""gr"_PR_N_""" onChange=""SetMod()"">"
 N NN,II S NN="",II=0 F  S NN=$O(@$$^W4GL("PARSUG")@(NN)) Q:NN=""  D
 .S II=II+1
 .S ST=ST_"<option value="""_NN_""""
 .I $G(GR),+GR=+NN S ST=ST_" selected=""selected"""
 .I '$G(GR),II=1 S ST=ST_" selected=""selected"""
 .S ST=ST_" >"_NN_" "_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(NN)))_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
SELDAY(N,PR,DAY) ;
 N ST S ST=""
 I $G(N) S ST="<select id=""day"_PR_N_""" onChange=""SetMod()"">"
 N I
 F I=1:1:7 D
 .S ST=ST_"<option value="""_I_""""
 .I $G(DAY),I=DAY S ST=ST_" selected=""selected"""
 .I '$G(DAY),I=1 S ST=ST_" selected=""selected"""
 .S ST=ST_" >"_$$^%W1DICT("DAY"_I)_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
SELSHAA(N,PR,VL) ;
 N SEL,ST S ST=""
 I $G(N) S ST="<select id=""hr"_PR_N_""" onChange=""SetMod()"" >"
 N I,J F I=0:1:23 D
 .F J=0,30,59 D
 ..I PR="from",J=59 Q
 ..I PR="to",J=0 Q
 ..S SEL="" I $G(VL)'="",I=+VL,J=+$P(VL,":",2) D
 ...S SEL=" selected=""selected"" "
 ..S ST=ST_"<option value="""_I_":"_J_""" "_SEL_" >"
 ..S ST=ST_$TR($J(I,2)," ",0)_":"_$TR($J(J,2)," ",0)
 ..S ST=ST_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
 ;
SELKINDTABLE(N,SUGS)
 N ST S ST=""
 I $G(N) S ST="<select id=""sugs"_N_""" onChange=""SetMod()"" "
 S ST=ST_">"
 S ST=ST_"<option value=""0"" "
  I '$G(SUGS) S ST=ST_" selected=""selected"" "
  S ST=ST_">"_$$^%W1DICT("ALLKINDS")
 S ST=ST_"</option>"
 N NN,II S NN="",II=0 F  S NN=$O(@$$^W4GL("SUGS")@(NN)) Q:NN=""  D
 .S II=II+1
 .S ST=ST_"<option value="""_NN_""""
 .I $G(SUGS),+SUGS=+NN S ST=ST_" selected=""selected"""
 .S ST=ST_" >"_NN_" "_$$H2U^%L1FRM($G(@$$^W4GL("SUGS")@(NN)))_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
SELCUSTGROUP(N,CUSTGR)
 N ST S ST=""
 I $G(N) S ST="<select id=""grcust"_N_""" onChange=""SetMod()"""
 S ST=ST_">"
 S ST=ST_"<option value=""0"" "
 I '$G(CUSTGR) S ST=ST_" selected=""selected"" "
 S ST=ST_">"_$$^%W1DICT("ALLKINDS")_"</option>"
 N NN,II S NN="",II=0 F  S NN=$O(@$$^W4GL("SUGL")@(NN)) Q:NN=""  D
 .S II=II+1
 .S ST=ST_"<option value="""_NN_""""
 .I $G(CUSTGR),+CUSTGR=+NN S ST=ST_" selected=""selected"""
 .S ST=ST_" >"_NN_" "_$$H2U^%L1FRM($G(@$$^W4GL("SUGL")@(NN)))_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
SELDIAP(N,DIAP) ;
 N SEL S SEL=" selected=""selected"""
 N ST S ST=""
 I $G(N) S ST="<select id=""diap"_N_""" onChange=""SetMod()"">"
 S ST=ST_" <option value=""1"" "_$S(+DIAP=1:SEL,1:"")_" >"_$$^%W1DICT("RESTAURANT")_"</option>"
 S ST=ST_" <option value=""2"" "_$S(+DIAP=2:SEL,1:"")_" >"_$$^%W1DICT("DELIVERY")_"</option>"
 S ST=ST_" <option value=""3"" "_$S(+DIAP=3:SEL,1:"")_" >"_$$^%W1DICT("TAKEAWAY")_"</option>"
 S ST=ST_" <option value=""0"" "_$S(+DIAP=0:SEL,1:"")_" >"_$$^%W1DICT("ALL")_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
INPDISC(N,VL) ;
 N ST
 S ST="<input size=""3"" maxlength=""3"" id=""disc"_N_""" value="""_VL_""" onChange=""SetMod()"" />"
 Q ST
 ;
SELDISCVIS ;
 W "<select id=""discvis"" onChange=""SetMod()"">",!
 W " <option value=""1"" "
 I '$$DISCPRC^W4PRM W " selected=""selected"" "
 W ">"_$$^%W1DICT("DISCNEWLINE")_"</option>",!
 ;
 W " <option value=""2"" "
 I $$DISCPRC^W4PRM W " selected=""selected"" "
 W ">"_$$^%W1DICT("DISCINTOPRICE")_"</option>",!
 W "</select>",!
 Q
 ;
 ;
SELDISCOPNORD ;
 W "<select id=""discopnord"" onChange=""SetMod()"">",!
 W " <option value=""1"" "
 I '$$REALTIME^W4PRM W " selected=""selected"" "
 W ">"_$$^%W1DICT("DISCOPNORD")_"</option>",!
 W " <option value=""2"" "
 I $$REALTIME^W4PRM W " selected=""selected"" "
 W ">"_$$^%W1DICT("DISCREALTIME")_"</option>",!
 W "</select>",!
 Q
SELDISCADD ;
 W "<select id=""discadd"" onChange=""SetMod()"">",!
 W " <option value=""1"" "
 I $$NOTSFMVC^W4PRM W " selected=""selected"" "
 W ">"_$$^%W1DICT("DISCNOADD")_"</option>",!
 W " <option value=""2"" "
 I '$$NOTSFMVC^W4PRM W " selected=""selected"" "
 W ">"_$$^%W1DICT("DISCADD")_"</option>",!
 W "</select>",!
 Q
 ;
FROMGROUP(A) ;
 Q $P(A,"\",1)
TOGROUP(A) ;
 Q $P(A,"\",12)
FROMSHAA(A) ;
 Q $P(A,"\",3)
TOSHAA(A) ;
 Q $P(A,"\",4)
FROMDAY(A) ;
 Q $P(A,"\",8)
TODAY(A) ;
 Q $P(A,"\",9)
KINDTABLE(A) ;
 Q $P(A,"\",6)
DISC(A) ;
 Q $P(A,"\",5)
CUSTGROUP(A) ;
 Q $P(A,"\",10)
DIAP(A) ;
 Q $P(A,"\",14)
 ;
GLHNS ;
 S GLHNS=$$^W4GL("P1HNHS")
 Q
 
 
 
 
 
