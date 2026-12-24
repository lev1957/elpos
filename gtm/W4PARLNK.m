W4PARLNK(PAR) ; [ 16.03.23 15:56 ] [ 06.01.22 15:39 ] [ 16.07.17 19:34 ] 
 N (JB,%ARG,%REM,PAR,CARDIT)
 I $$^W4LKH Q ""
 I $G(PAR)="" Q ""
 I '$D(@$$^W4GL("PAR")@(PAR)) Q ""
 ;
 D US(PAR)
 ;
 I '$D(CARDIT) D
 .S ST="<select id=""link"_PAR_""" onMouseDown=""ShowBorder('"_PAR_"')"" "
 .S ST=ST_" onChange=""OnChange('"_PAR_"')"" "
 I $D(CARDIT) S ST="<select id=""link"" "
 S ST=ST_" >"
 S ST=ST_$$SELLINK(PAR)
 S ST=ST_"</select>"
 ;
 S ST=ST_" <input type=""button"" id =""btnlnk"_PAR_""" style=""color:green"" "
 S ST=ST_"value="""_$$^%W1DICT("SHOW")_""" "
 S ST=ST_"onClick=""ShowLink('"_PAR_"','"_$$SUG^W4P(PAR)_"')"" >"
 ;
 Q ST
 ;
 ;
PARHR ;
 S ST=ST_"<option value=""6"">"_$$^%W1DICT("PRODUCTCOMMENTS")_"</option>"
 Q
 ;
 ;
CREATE(PAR) ;
 D US(PAR)
 N ST,J1 S J1=1
 S ST="<option value=""0""> -- "_$$^%W1DICT("CREATELINK")_" -- </option>"
 I 'US S ST=ST_"<option value="".5""> -- "_$$^%W1DICT("COPYLINK")_" -- </option>"
 ;
 I 'US D
 .S J1=J1+1
 .S ST=ST_"<option value=""1"">"_$$^%W1DICT("COMPLEXLUNCH")_"</option>"
 .S ST=ST_"<option value=""2"">"_$$^%W1DICT("PRODUCTADDSGROUP")_"</option>"
 .S ST=ST_"<option value=""3"">"_$$^%W1DICT("PRODUCTADDS")_"</option>"
 ;
 I US=5 D
 .S J1=J1+1
 .S ST=ST_"<option value=""3"">"_$$^%W1DICT("PRODUCTADDS")_"</option>"
 ;
 I '$D(@$$^W4GL("P1EZH")@(PAR)),US'=1 D PARHR S J1=J1+1
 ;;I $D(@$$^W4GL("MLEZM")@(PAR))&(US'=1)&$$NEWMLY^W3PRM D
 I (US'=1)&$$NEWMLY^W3PRM&'$$ONEGLPAR^W4PRM D
 .S ST=ST_"<option value=""7"">"_$$^%W1DICT("PRODUCTTREE")_"</option>"
 Q ST
 ;
 ;
MENU ;
 ;US=1;COMPLEXLUNCH;1;
 ;US=2;PRODUCTADDSGROUP;2;
 ;US=3;PRODUCTADDS;3;
 ;US=4;PRODUCTMULTICHOICEADDS;4;
 ;US=5;ITEMFROMITEMGROUPWITHADDS;5;
 ;$D(@$$^W4GL("P1EZH")@(PAR))&(US'=1);PRODUCTCOMMENTS;6;
 Q  ;
 ;
 ;US=1; ziwqr dgex`;1;
 ;US=2; zetqez zeveaw - hixt;2;
 ;US=3; zetqez - hixt;3;
 ;US=4; dxixa-ax zetqez - hixt;4;
 ;US=5; zetqez mr mihixt zveaw jezn hixt;5;
 ;$D(@$$^W4GL("P1EZH")@(PAR))&(US'=1); zexrd - hixt;6;
 Q  ;
 ;
 ;
SELLINK(PAR) ;
 D US(PAR)
 N I,J,ST S ST=""
 S J=0 F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) D
 .S J=J+1
 .S ST=ST_" <option value="""_$P(T,";",4)_""">"
 .S ST=ST_$$^%W1DICT($P(T,";",3))
 .S ST=ST_"</option>"
 ;
 S ST=ST_$$CREATE(PAR)
 ;
 Q ST
 ;
US(PAR) ;
 S US=0
 I $$DD^W4EZA(PAR) S US=1
 I $$DD^W4EZT(PAR),'US S US=2
 I $D(@$$^W4GL("P1EZI")@(PAR)),'US S US=3
 ;I '$D(@$$^W4GL("P1EZI")@(PAR)),$D(@$$^W4GL("P1EZKI")@(+$$SUG^W4P(PAR))),'US S US=5
 ;I '$D(@$$^W4GL("P1EZI")@(PAR)),$D(@$$^W4GL("P1EZKI")@(+$$SUG^W4P(PAR))),'US S US=5
 ;I $D(@$$^W4GL("P1EZR")@(PAR)),'US S US=4
 Q  ;
 
 
 
 
 
 
 
 
 
 
 
 
 
