W3MSDLST ; [ 04.02.20 17:13 ] [ 06.01.20 11:09 ] [ 11.12.18 14:49 ] 
 N (JB,%ARG,%REM) 
 S GL="^[$$^W3MAIN]W3MSD"
 S GLR="^[$$^W3MAIN]W3MSDR"
 D ^%W1ARG
 S MSDR=+$G(%ARG("MSDR"))
 S MSDR1=$P($G(^[$$^W3MAIN]W3MSDR(MSDR)),"\")
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<table width=""96%"">",!
 W " <tr>" 
  W "<td width=""30%"">&nbsp;</td>"
  W "  <td style=""font-size:"_$$^W3FSZ(16)_";text-align:center"" >"
   W $$^%W1DICT("RSTRNLIST",MSDR1)
  W " </td>"
  W "<td width=""30%"">"
   W $$^%W1DICT("ABCSORT")_" "
   W "<input type=""checkbox"" id=""abcsort"" " 
    I $G(%ARG("ABC")) W " checked=""checked"" "
    W "onClick=""Sort()"" "
   W " />"
  W "</td>"
 W " </tr>",!
 W "</table>",!
 W "<br><br>",!
 ;
 W "<table id=""TblMsd"" border=""1"" cellpadding=""3"" cellspacing=""0"" >",!
 D KOT
 I $G(MSDR) D
 .I $G(%ARG("ABC")) D  Q
 ..N TMPABC S TMPABC=$$TMPABC^W4ABCKVZ K @TMPABC
 ..S N1="" F  S N1=$O(@GLR@(MSDR,N1)) Q:N1=""  D
 ...S NM=$$MSD^W3R(N1)
 ...D SETABC^W4ABCKVZ(NM,N1)
 ..N N S N="" F  S N=$O(@TMPABC@(N)) Q:N=""  D
 ...S N1=$G(^(N))
 ...D TRMSD(N1)
 .
 .S N1="" F  S N1=$O(@GLR@(MSDR,N1)) Q:N1=""  D
 ..D TRMSD(N1)
 W "</table>",!
 ;
 I '$$PRINT D
 .W "<br><br>",!
 . D ^W4BTN("PRINT","Print()","blue","",14)
 . W $$NBSP^%L1FRM(10)
 . D ^W4BTN("SUBMIT","Submit()","green","",14)
 . W $$NBSP^%L1FRM(10)
 . D ^W4BTN("BACK","Back()","red","",14)
 ;
 W "</div>",!
 Q
 ;
 ;
KOT ;
 W "<tr id=""trth"" "
  I $$PRINT W " style=""backghound-color:light-grey;color:black"" "
 W ">"
  W "<th>"_$$^%W1DICT("RESTNUMBER")_"</th>"
  W "<th>"_$$^%W1DICT("RESTNAME")_"</th>"
  W "<th>"_$$^%W1DICT("TEL")_"</th>"
  W "<th>"_$$^%W1DICT("PELE")_"</th>"
  W "<th>"_$$^%W1DICT("FAX")_"</th>"
  W "<th>"_$$^%W1DICT("FAXCOPY")_"</th>"
  W "<th>"_$$^%W1DICT("EMAIL")_"</th>"
  W "<th>"_$$^%W1DICT("WHERESEND")_"</th>"
  W "<th>"_$$^%W1DICT("DEBET")_"</th>"
  W "<th>"_$$^%W1DICT("FAXKIND")_"</th>"
  W "<th>"_$$^%W1DICT("AMALA")_"</th>"
  W "<th>"_$$^%W1DICT("AMALACA")_"</th>"
 W "</tr>",!
 Q
 ;
TRMSD(MSD) ;
 W "<tr style=""text-align:center"" >"
  W "<td id=""msd"_MSD_""" style=""cursor:pointer"
   I MSD=$$GETP^%W1PRM("CURMSD") W ";border:brown 2px solid"
   W """ "
   W "onClick=""ShowRest('"_MSD_"')"" >"
   W MSD
  W "</td>"
  ;
  W "<td>"
   W $$H2U^%L1FRM($$MSD^W3R(MSD))
  W "</td>"
  ;
  W "<td>"
   D  
   .I $$VIEW W " "_$$TEL^W3R(MSD)_" " Q
   .W "<input type=""text"" id=""tel"_MSD_""" size=""18"" value="""_$$TEL^W3R(MSD)_""" >"
  W "</td>"
  ;
  W "<td>"
   D
   .I $$VIEW W " "_$$PELE^W3R(MSD)_" " Q
   .W "<input type=""text"" id=""pele"_MSD_""" size=""10"" value="""_$$PELE^W3R(MSD)_""" >"
  W "</td>"
  ;
  W "<td>"
   D
   .I $$VIEW W " "_$$FAX^W3R(MSD)_" " Q
   .W "<input type=""text"" id=""fax"_MSD_""" size=""10"" value="""_$$FAX^W3R(MSD)_""" >"
  W "</td>"
  ;
  W "<td>"
   D
   .I $$VIEW W $$FAXCOPY^W3R(MSD) Q 
   .W "<select id=""faxcopy"_MSD_""" >",!
   .N I F I=0:1:2 D
   ..W "<option value="""_I_""" "_$$SELOPT(MSD,I,"FAXCOPY")_" >"_I_"</option>",!
   .W "</select>",!
  W "</td>"
  ;
  W "<td>"
   D
   .I $$VIEW W " "_$$EMAIL^W3R(MSD)_" " Q
   .W "<input type=""text"" id=""mail"_MSD_""" size=""30"" value="""_$$EMAIL^W3R(MSD)_""" >"
  W "</td>"
  ;
  W "<td>"
   D WHERESEND
  W "</td>"
  ;
  W "<td>"
   W "<input type=""checkbox"" id=""zic"_MSD_""" "_$S($$ZIC^W3R(MSD):"checked=""checked""",1:"")_" >"
  W "</td>"
  ;
  W "<td>"
   D FAXKIND
  W "</td>"
  ;
  W "<td>"
   D
   .I $$VIEW W $$AMALA^W3R(MSD) Q
   .;;W "<select id=""amala"_MSD_""" >",!
   .;;N I F I=0:1:30 D
   ..;;W "<option value="""_I_""" "_$$SELOPT(MSD,I,"AMALA")_" >"_I_"</option>",!
   .;;W "</select>",!
   .W "<input type=""text"" id=""amala"_MSD_""" size=""6"" maxlength=""6"" value="""_$$AMALA^W3R(MSD)_""" />",!
  W "</td>"
  ;
  W "<td>"
   D
   .I $$VIEW W $$AMALACA^W3R(MSD) Q
   .W "<select id=""amalaca"_MSD_""" >",!
   .N I F I=0:.25:5 D
   ..W "<option value="""_I_""" "_$$SELOPT(MSD,I,"AMALACA")_" >"_$J(I,2,2)_"</option>",!
   .W "</select>",!
  W "</td>"
  ;
 W "</tr>",!
 Q
 ;
 ; 
SELOPT(CODE,I,RKV) ;
 N VL S VL=$$RKV^W3MSDRG(RKV)
 I VL=I Q " selected=""selected"" "
 Q ""
 ;
WHERESEND ; 
  N SNDTO S SNDTO=+$$SND2MAIL^W3R(MSD)
  N M S M(0)=$$^%W1DICT("FAX")
  S M(1)=$$^%W1DICT("EMAIL")
  S M(2)=$$^%W1DICT("FAXANDMAIL")
  I $$VIEW W M(SNDTO) Q
  ;
  W "<select id=""sndto"_MSD_""" >",!
   W "<option value=""0"" "_$S(SNDTO=0:"selected=""selected"" ",1:"")_" >"_M(0)_"</option>",!
   W "<option value=""1"" "_$S(SNDTO=1:"selected=""selected"" ",1:"")_" >"_M(1)_"</option>",!
   W "<option value=""2"" "_$S(SNDTO=2:"selected=""selected"" ",1:"")_" >"_M(2)_"</option>",!
  W "</select>",!
 Q
 ;
FAXKIND ; 
  N M ;;S M(0)=$$^%W1DICT("NOVIDU")
  S M(1)=$$^%W1DICT("FAXAUTO")
  S M(2)=$$^%W1DICT("FAXYAD")
  I $$VIEW W M($$FAXKIND^W3R(MSD)) Q
  ;
  W "<select id=""faxkind"_MSD_""" >",!
   ;W "<option value=""0"" "_$$SELOPT(MSD,0,"FAXKIND")_" >"_M(0)_"</option>",!
   W "<option value=""1"" "_$$SELOPT(MSD,1,"FAXKIND")_" >"_M(1)_"</option>",!
   W "<option value=""2"" "_$$SELOPT(MSD,2,"FAXKIND")_" >"_M(2)_"</option>",!
  W "</select>",!
 Q
 ;
 ;
SBM(PRM) ;
 N MKT,RKV,MSD,PRZ
 S MKT="MSD~TEL~PELE~FAX~FAXCOPY~EMAIL~SNDTO~ZIC~FAXKIND~AMALA~AMALACA"
 S MSD=$P(PRM,"~")
 I MSD="" Q "NOREST"
 N J F J=2:1:$L(MKT,"~") D
 .S RKV=$P(PRM,"~",J)
 .S PRZ=$P(MKT,"~",J) Q:PRZ=""
 .D PUT^W3R(MSD,RKV,PRZ)
 Q 1
 ;
VIEW(STAM) ;
 I $$PRINT Q 1
 Q 0
 ;
PRINT(STAM) ;
 Q +$G(%ARG("PRINT"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
