W4CSS1 ; [ 09.09.26 10:56 ] [ 11.02.26 17:02 ] [ 18.01.26 09:17 ] 
 S FONTFM=$$FONTFM
 ;
 W " .sheetheader {",!
 W "    background-color:yellow;",!
 W "    text-align:center;",!
 W "    font-weight:500;",!
 W "    color:brown;",! ; red
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ($S($$SMALL^W3FSZ:12,1:14)),!
 W "        }  ",!
 W !
 ;
 W "dialog {",!
  W $$GRAD1^W3CSM("#eaeaea","#ffffff")_";",!
  W $$RAD^W3CSM("6px")_";",!
 W "}",!!
 ;
 W "td {",!
 W " font-size:"_$$^W3FSZ(11),! 
 W "}",!
 ;
 W " select {",!
 W "    "_FONTFM_";",!
 W "    font-size:"_$$^W3FSZ(11),!
 W "       }",!
 W !
 W " span {",!
 W "    "_FONTFM_";",!
 W "    font-size:"_$$^W3FSZ(11),!
 W "       }",!
 W !
 W " textarea {",!
 W "    "_FONTFM_";",!
 W "    font-size:"_$$^W3FSZ(9),!
 W "       }",!
 W !
 ;
 W "input {",!
  W $$RAD^W3CSM(6)_";",!
  W ";border:grey 1px solid",!
 W "}",!
 W !
 ;
 W "img {",!
  W $$RAD^W3CSM(6)_";",!
 W "}",!
 ;
 W !
 W "input[type=text] {",!
  W $$RAD^W3CSM(4)_";",!
  I $$^W4TABLET=2 W ";padding:0;"
  W "    "_FONTFM_";",!
  W ";border:grey 1px solid",!
 W "}",!!
 ;
 W "input[type=button] {",!
  W "    "_FONTFM_";",!
  I $$^W4TABLET=2 D
  .W "  font-size:"_$$^W3FSZ(14)_";",!
  .W "height:70px;",!
  W " padding:4px 10px;",!
 W "}",!!
 ;
 W "input[type=submit] {",!
  W " padding:"_$$^W4KF(5),!
 W "}",!!
 ;
 W "input[type=reset] {",!
  W " padding:"_$$^W4KF(5),!
 W "}",!!
 ;
 W " div {",!
  W FONTFM,";",!
 W "}",!!
 ;
 W " .botinp {",!
 W FONTFM,";",!
 W "             font-size:"_$$^W3FSZ_";",!
 W "             text-align:right;",!
 W "             color:black;",! ; blue
 W "  }",!
 W !
 ;
 W ".ifr {"
 W "  position: absolute;",!
 W "  border: 3px ridge lightgrey;",!
 W "  visibility: hidden;",!
 W "  height:0;top:0;",!
 W "  width:0;",!
 W "  z-index: 100;",!
 W "  font-family: Arial;",!
 W "  font-size:"_$$^W3FSZ(11)_";",!
 W "  color: black;",!
 W $$RAD^W3CSM_";",!
 W "}",!
 ;
 W ".hdfix {",!
  W "position:sticky;",!
  W "top:0;",!
  W "z-index:10",!
 W "}",!
 ;
 W "#TblMenu {",!
 W "background-color:#E6E7E8;",!
 W "   color:black;",!
 W "   font-size:"_$$^W3FSZ(12)_";",!
 W "   border: 1px solid darkgrey;",!
 W "   border-collapse: separate;",!
 W "    border-spacing: 0;",!
 D NOSEL
 W $$RAD^W3CSM(8),!
 W "}",!
 
 W "#TblMenu th,",!
 W "#TblMenu td {",!
 W "    padding: 5px;",!
 W "}",!
 ;
 W "#TblMenu tbody tr:first-child td:first-child {",!
 W "   border-top-left-radius: 8px;",!
 W "}",!
 
 W "#TblMenu tbody tr:first-child td:last-child {",!
 W "   border-top-right-radius: 8px;",!
 W "}",!
 ;
 ;
 W "#TblMenu tr:last-child {",!
 W "    border-bottom: none;",!
 W "}",!
 ;
 W "#TblMenu tr:hover {",!
 W "   background-color: white;",!
 W "}",!
 ;
 I $$^W4TABLET D
 .W "img#saveid { width:"_$$^W4KF(25)_"px ; height:"_$$^W4KF(25)_"px }",!
 .W "img#delid { width:"_$$^W4KF(25)_"px ; height:"_$$^W4KF(25)_"px }",!
 .W "img#backid { width:"_$$^W4KF(25)_"px ; height:"_$$^W4KF(25)_"px }",!
 .W "img#back { width:"_$$^W4KF(25)_"px ; height:"_$$^W4KF(25)_"px }",!
 .W "img#printid { width:"_$$^W4KF(25)_"px ; height:"_$$^W4KF(25)_"px }",!
 .W "img#calcid { width:"_$$^W4KF(25)_"px ; height:"_$$^W4KF(25)_"px }",!
 .W "img#filter { width:"_$$^W4KF(25)_"px ; height:"_$$^W4KF(25)_"px }",!
 Q
 ;
FONTFM(STAM) ;
 I $$GET^%W1PRM("REST")!($$COLOR="SF") Q "font-family:Narkis Block,Aharoni,Narkisim"
 I $$COLOR="FK" Q "font-family:Tam Narkis,Aharoni,Narkisim,sans-serif,arial,verdana"
 Q "font-family:sans-serif" ;,arial,verdana"
 ;
COLOR(STAM) ;
 Q $$COLOR^W4GETCLR
 ;
NOSEL ; 
 W " -webkit-touch-callout: none; /* iOS Safari */",!
 W " -webkit-user-select: none; /* Safari */",!
 W " -khtml-user-select: none; /* Konqueror HTML */",!
 W " -moz-user-select: none; /* Firefox */",!
 W " -ms-user-select: none; /* Internet Explorer/Edge */",!
 W " user-select: none;",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
