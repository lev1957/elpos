W3VLDHD ; [ 09.01.25 10:56 ] [ 18.05.24 14:39 ] [ 26.12.23 12:31 ] 
 ;
 D ^%W1JS
 D TBLSEL^%W1JS
 ;
 W "</script>",!
 W "<script>",!
 W "function ValidateHD()",!
 W "{ var a; ",!
 F I="NMB","PELE","NAME","STREET","CITY","HOME","FLOOR","ENTRANCE","COMP","COMMENT" D
 .I I="CITY" W " var CITY=ClrCity();",! Q
 .I I="STREET" W " var STREET=ClrStreet();",! Q
 .W " var "_I_"=ClearFld('"_I_"');",!
 W !
 I $$^%W1LNG="H" D
 .I '$$^W4DLVCSR,'$$CALLCENTER D
 ..;;W " if (BDIKA('NMB','PHONE',7,'TEL-M')===false) {return false;}",! ; 18/05/23 --> COMMENT
 .W " if (BDIKA('PELE','PELE',10,'TEL')===false) {return false;}",!
 W " if (BDIKA('NAME','NAME',2,'TX-M')===false) {return false;}",!
 W " if (CITY !== 'TAKEAWAY' && CITY !== 'TAW') ",!
 W "  {",!
 W "    if (BDIKA('STREET','STREET',2,'-M')===false) {return false;}",!
 W "    if (BDIKA('HOME','HOME','1-4','NA"_$S($$NOMUSTHOME^W3PRM:"",1:"-M")_"')===false) {return false;}",!
 W "    if (BDIKA('FLAT','FLAT','1-4','N')===false) {return false;}",!
 I $$MUSTFLOOR^W3PRM D
 .W "    if (BDIKA('FLOOR','FLOOR','1-6','-M')===false) {return false;}",!
 I '$$POLYGON^W4PRM D
 .W "    if (BDIKA('CITY','CITY',2,'TX-M')===false) {return false;}",!
 I $$MUSTCOMP^W3PRM D
 .W "    if (BDIKA('COMP','COMPANYNAME',2,'TX-M')===false) {return false;}",!
 I $G(%ARG("PWRLNK")) D
 .W "    if (BDIKA('MKRNOM','MKRNOM',2,'-M')===false) {return false;}",!
 W "  }",!
 W !
 W "return true",!
 W "}",!
 W !
 Q
SUBMIT ;
 W "<input type=""submit"" style=""width:"_$S($$^%W1LNG="H":"100%",1:"87%")_""" value="""_$$^%W1DICT("SUBMIT")_""" id=""ACN"" style=""color:green"" />",!
 Q
 ;
CALLCENTER(STAM) ;
 I $G(%ARG("CALLCENTER")) Q %ARG("CALLCENTER")
 Q +$$GETP^%W1PRM("CALLCENTER")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
