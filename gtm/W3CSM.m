W3CSM ; [ 28.12.25 18:43 ] [ 09.03.25 11:45 ] [ 21.10.24 16:27 ] 
 S FONTFM=$$FONTFM^W3CSS
 S SZSMALL=20
 I $$^W4SIMUL S SZSMALL=16
 S SZSMALL1=SZSMALL+4
 I $$^W4SIMUL S SZSMALL1=SZSMALL
 S SZSMALL2=SZSMALL-4
 I $$^W4SIMUL S SZSMALL2=SZSMALL
 ;
 W "input[type=button] {",!
 W "    "_FONTFM_";",!
 W "height:"_$$KF(80)_";",!
 I $$^W4TABLET=2 W "padding:10px;",!
 W " font-size:"_$$^W3FSZ(SZSMALL2),!
 W "}",!
 W !
 ;
 W "input[type=checkbox] {",!
 W "    display: none;",!
 W "                     }",!
 W !
 ;
 W "input[type=radio] {",!
 W "    display: none;",!
 W "                     }",!
 W !
 ;
 W "input[type=button] {",!
 W "    "_$$RAD($$KF("8")_"px")
 W "                     }",!
 W !
 ;
 W "select {",!
 W "    "_$$RAD($$KF("7")_"px")_";"
 W "   font-size:"_$$^W3FSZ(11+$$1700^W4WDSCR)
 W "                     }",!
 W !
 ;
 W "img {",!
 ;;W "    "_$$RAD($$KF("30")_"px")
  W "    "_$$RAD("7px")
 W "    }",!
 ;
 W " table#TblStr {",!
 W "   font-size:"_$$^W3FSZ(12)_";"
 W "        }",!
 W !
 ;
 W ".hdmsd",!
 W "     {",!
 W "      border:1px solid grey;border-style:groove;",!
 W "       font-size:"_$$^W3FSZ($S($$^W4SIMUL:18,1:24))_";",!
 W "       text-align:center ;",!
 W "       color:black;",!
 W "       -webkit-box-shadow: 0 1px 3px rgba(0, 0, 0, .4);",!
 W "      -moz-box-shadow: 0 1px 3px rgba(0, 0, 0, .4);",!
 W $$GRAD("#0000FF","D6D6FF")
 W "      background: -moz-linear-gradient(19% 75% 90deg,#D6D6FF, #0000FF);",!
 W "       "_$$RAD^W3CSM("1em"),!
 W "     }",!
 W !
 ;
 W "span.smallgrhd {",!
 W "    "_FONTFM,";",!
 W "    color:brown;",!
 W " font-size:"_$$^W3FSZ(SZSMALL1),!
 W "}",!
 W !
 W "span.w6grhd {",!
 W "    "_FONTFM,";",!
 W "    color:black;",!
 W " font-size:"_$$^W3FSZ(18),!
 W "}",!
 W ! ;
 W ".bgradio { ",!
 W "    display: block;",!
 I '$$^W4SIMUL D
 .W "    width: 80px;",!
 .W "     height:80px;",!
 .W $$RAD("40px")
 I $$^W4SIMUL D
 .W "    width: 21px;",!
 .W "     height:21px;",!
 .W $$RAD("10px")
 W $$GRAD("#A1A1A1","#FFFFFF")
 W "     border: 2px solid #e5e5e5;",!
 W "     position: relative;",!
 W "     top: 0px;",!
 W "     left: 0px;",!
 W "       }",!
 W !
 D BGBTN("")
 ;
 W ".bgbtn1 { ",!
  D BGRAD
 W " font-size:"_$$^W3FSZ(SZSMALL2)_";",!
 D PADDING20
 W "         }"
 W !
 W ".lbtxt {",!
 W "          position: relative;",!
 I '$$^W4SIMUL D
 .W "           top: "_$$^W4KF(14)_"px;",!
 .W "           font-weight:bold;",!
 .W "           font-size:32pt;",!
 I $$^W4SIMUL D
 .W "           top: "_$$^W4KF(4)_"px;",!
 .W "           color: #000;",!
 .W "           font-weight:bold;",!
 .W "           font-size:"_$S($$^W4TABLET=2:28,1:12)_"pt;",!
 W "           color: #000;",!
 W "           text-align:center"
 W "         }",!
 ;
 W ".lbrad {",!
 W "          display:block;",!
 I '$$^W4SIMUL D
 .W "    width: 30px;",!
 .W "     height:30px;",!
 .W $$RAD("15px")
 I $$^W4SIMUL D
 .W "    width: 6px;",!
 .W "     height:6px;",!
 .W $$RAD("3px")
 W "          position: relative;",!
 I '$$^W4SIMUL D
 .W "           top: 25px;",!
 .;;W "           left:"_$S($$^%W1DIR="RTL":"-",1:"")_"55px;",!
 I $$^W4SIMUL D
 .W "           top: 7px;",!
 .;;W "           left:"_$S($$^%W1DIR="RTL":"-",1:"")_"13px;",!
 W "           background-color: #000;",!
 W "         }",!
 ;
 W ".smallhdmenu {",!
 W "    "_FONTFM,";",!
 W " color:darkblue;",!
 W " font-size:"_$$^W3FSZ(SZSMALL1),!
 W "}",!
 ;
 W ".smalltblgr {",!
 W "    "_FONTFM,";",!
 W " font-size:"_$$^W3FSZ(SZSMALL1)_";",!
 W " color:black;",!
 W " margin: 0;",!
 W " padding: "_$$KF(30)_"px;",!
 W " line-height: 100%;",!
 W $$RAD("1em"),!
  W $$BOXSHADOW("1px","3px",".4")
 ;W " -webkit-box-shadow: 0 1px 3px rgba(0, 0, 0, .4);",!
 ;W " -moz-box-shadow: 0 1px 3px rgba(0, 0, 0, .4);",!
 W $$BGBDSMALL,!
 W " border: solid 2px #6d6d6d;",!
 W "}",!
 ;
 W ".tbround {",!
 W "      border:solid;",!
 W "      border-style:ridge;",!
 I '$$^W4SIMUL W "      border-width:4px;",!
 I $$^W4SIMUL W "      border-width:2px;",!
 W "      background-color:white;color:black;",!
 W "      font-size:"_$$^W3FSZ_";",!
 W $$RAD^W3CSM("1em")
 W "     } ",!
 ;
 W ".tbmsdround {",!
 W "      border:solid;",!
 W "      border-style:ridge;",!
 I $$^W4SMALL D
 .I '$$^W4SIMUL W "      border-width:4px;",!
 .I $$^W4SIMUL W "      border-width:2px;",!
 W "      background-color:white;"
 W "      color:black;",!
 W "      width:95%";",!
 W "      font-size:"_$$^W3FSZ_";",!
 W $$GRAD("#FFFFFF","#EBEBEB")
 W $$RAD^W3CSM("1em")
 W "     } ",!
 ;
 W ".btnsmall {",!
 W "    "_FONTFM,";",!
 W " font-size:"_$$^W3FSZ(SZSMALL)_";",!
 W " font-weight:bold",!
 W "}",!
 ;
 W ".grsmall {",!
 W "   background-color:white;",!
 D PADDING20
 W " font-size:"_$$^W3FSZ(SZSMALL)_";",!
 W "}",!
 ;
 W ".grsmallv {",!
 W "   background-color:white;",!
 D PADDING20
     W $$RAD("1em 1em 0 0")
 W " font-size:"_$$^W3FSZ(SZSMALL)_";",!
 W "}",!
 ;
 W ".grsmalln {",!
 W "   background-color:white;",!
 W "   padding:"_$$KF(20)_"px;",!
    W $$RAD("0 0 1em 1em")
 W " font-size:"_$$^W3FSZ(SZSMALL)_";",!
 W "}",!
 ;
 W ".grsmallvn {",!
 W "   background-color:white;",!
 W "   padding:"_$$KF(20)_"px;",!
     W $$RAD("1em")
 W " font-size:"_$$^W3FSZ(SZSMALL)_";",!
 W "}",!
 ;
 W ".curgrsmall {",!
 ;;D BGRAD
 W "   padding:"_$$KF(20)_"px;",!
 W "     color:red;",!
 W " font-size:"_$$^W3FSZ(SZSMALL)_";",!
 W "}",!
 ;
 W ".itemsmall {",!
 W "    "_FONTFM,";",!
 W " font-size:"_$$^W3FSZ(18),!
 W "}",!
 ;
 W ".prcsmall {",!
 W "    "_FONTFM,";",!
 W " color:green;",!
 W " font-size:"_$$^W3FSZ(18),!
 W "}",!
 ;
 W ".txtsmall {",!
 W "    "_FONTFM,";",!
 W " font-size:"_$$^W3FSZ(SZSMALL),!
 W "}",!
 ;
 W "tr.smalltot {",!
 W "    "_FONTFM,";",!
 ;W "    background-color:yellow;"
 W "    background-color:"_$$CURCOLOR_";"
 W "    color:black;"
 W " font-size:"_$$^W3FSZ(14),!
 W "}",!
 Q
 ;
RAD(ED)
 I $G(ED)="" S ED="8px"
 I ED?1N.N S ED=ED_"px"
 I $$^W4TABLET=2,$G(ED)["px" S ED=ED*2_"px"
 I $$SMALL S ED=(ED+10)_"px"
 N RAD
 S RAD=" border-radius: "_ED_";"
 ;;S RAD=RAD_" -webkit-border-radius: "_ED_";"
 ;;S RAD=RAD_" -moz-border-radius: "_ED_";"
 Q RAD
 ;
GRAD(STARTCOLOR,FINCOLOR)
 N A
 I $L($G(STARTCOLOR))=6,$E(STARTCOLOR)'="#" S STARTCOLOR="#"_STARTCOLOR
 I $L($G(FINCOLOR))=6,$E(FINCOLOR)'="#" S FINCOLOR="#"_FINCOLOR
 ;;S A="background: linear-gradient(to bottom,"_STARTCOLOR_","_FINCOLOR_");height:100vh;margin:0"
 ;;Q A
 S A="   filter:  progid:DXImageTransform.Microsoft.gradient(startColorstr='"_STARTCOLOR_"', endColorstr='"_FINCOLOR_"');"
 S A=A_"   background: -webkit-gradient(linear, left top, left bottom, from("_STARTCOLOR_"), to("_FINCOLOR_"));"
 S A=A_"   background: -moz-linear-gradient(top,  "_STARTCOLOR_","_FINCOLOR_");"
 S A=A_"   background-image: -o-linear-gradient("_STARTCOLOR_","_FINCOLOR_");"
 S A=A_"   background-repeat:no-repeat;"
 S A=A_"   background-color:"_FINCOLOR_";"
 Q A
 ;
GRAD1(STARTCOLOR,STOPCOLOR)
 N A
 S A="background: linear-gradient("_STARTCOLOR_","_STOPCOLOR_","_STARTCOLOR_");"
 ;;S A="   filter:  progid:DXImageTransform.Microsoft.gradient(startColorstr='"_STARTCOLOR_"', endColorstr='"_STOPCOLOR_"');"
 ;;S A=A_"   background: -webkit-gradient(linear, 0 0, 0  100%, from("_STARTCOLOR_"), to("_STARTCOLOR_"), color-stop(0.5, "_STOPCOLOR_"));"
 ;;S A=A_"   background: -moz-linear-gradient("_STARTCOLOR_","_STOPCOLOR_","_STARTCOLOR_");"
 ;;S A=A_"   filter: progid:DXImageTransform.Microsoft.gradient(startColorstr='"_STARTCOLOR_"', endColorstr='#EBFFFF');"
 ;;S A=A_"   background   padding: 3px 7px;-repeat:no-repeat;"
 ;;S A=A_"   background-color:"_STARTCOLOR_";"
 Q A
 ;
BOXSHADOW(DEEP1,DEEP2,PRM)
 N A
 S A="   -webkit-box-shadow: 0 "_DEEP1_" "_DEEP2_" rgba(0, 0, 0, "_PRM_");"
 S A=A_"   -moz-box-shadow: 0 "_DEEP1_" "_DEEP2_" rgba(0, 0, 0, "_PRM_");"
 S A=A_"   box-shadow: 0 "_DEEP1_" "_DEEP2_" rgba(0, 0, 0, "_PRM_");"
 Q A
 ;
TXTSHADOW(DEEP1,DEEP2,PRM)
 N A
 S A="   text-shadow: 0 "_DEEP1_" "_DEEP2_" rgba(255, 255, 255, "_PRM_");"
 Q A
 ;
BGRAD ;
 W "    "_FONTFM,";",!
 W "   background: #d1d1d1; /* for non-css3 browsers */",!
 W $$GRAD("#ebebeb","#a1a1a1")
 ;W "   filter:  progid:DXImageTransform.Microsoft.gradient(startColorstr='#ebebeb', endColorstr='#a1a1a1'); /* for IE */",!
 ;W "   background: -webkit-gradient(linear, left top, left bottom, from(#ebebeb), to(#a1a1a1)); /* for webkit browsers */",!
 ;W "   background: -moz-linear-gradient(top,  #ebebeb,  #a1a1a1); /* for firefox 3.6+ */",!
 W "   color: #444;",!
 W "   border-top: solid 1px #f8f8f8;",!
 W $$BOXSHADOW("1px","1px",".2"),!
 ;W "   -webkit-box-shadow: 0 1px 1px rgba(0, 0, 0, .2);",!
 ;W "   -moz-box-shadow: 0 1px 1px rgba(0, 0, 0, .2);",!
 ;W "   box-shadow: 0 1px 1px rgba(0, 0, 0, .2);",!
 W $$TXTSHADOW("1px","0",".8"),!
 ;W "   text-shadow: 0 1px 0 rgba(255, 255, 255, .8);",!
 W $$RAD("1em")_";",!
 Q
 ;
BGBDSMALL(PRM) ;
 I $$^W4SIMUL,'$G(PRM) Q $$BG5^W4BGBODY
 ;
 N A
 S A=" background: #8b8b8b;"
 S A=A_"filter:  progid:DXImageTransform.Microsoft.gradient(startColorstr='#a9a9a9', endColorstr='#7a7a7a');"
 S A=A_"background: -webkit-gradient(linear, left top, left bottom, from(#a9a9a9), to(#7a7a7a));"
 S A=A_"background: -moz-linear-gradient(top,  #a9a9a9,  #7a7a7a);"
 Q A
 ;
CURCOLOR(STAM) ;
 Q "#FFF7C1"
 ;
SHOWV(PRM) ;
 I $$WW^W6 Q "<img src=""w4chkboxc.png"" height=""30"" width=""30px"" >"
 ;
 I '$G(PRM) Q "<span class=""lbtxt"">V</span>"
 Q "<span class=""lbtxt"" style=""font-size:"_$$^W3FSZ(18)_""">*</span>"
 ;
SHOWO(STAM) ;
 I $$WW^W6 Q "<img src=""w4chkboxn.png"" height=""30"" width=""30px"" >"
 Q " "
 ;
PADDING20 ;
 W "   padding:"_$$KF(20)_"px;",!
 Q
 ;
KF(SZ) ;
 I $$SMALL,$$GET^%W1PRM("APPL") Q $J(SZ*.3,0,0)
 I $$^W4TABLET=2 Q 1.2*SZ
 I $$SMALL!($$^W4TABLET=2),'$$^W4SIMUL Q SZ
 Q $J(SZ*.5,0,0)
 ;
BGBTN(SMALL) ;
 I $G(SMALL)="" S SMALL='$$^W4SIMUL
 W ".bgbtn { ",!
 W "    display: block;",!
 ;
 I SMALL D
 .W "    width: 80px;",!
 .W "     height:80px;",!
 .W $$RAD("15px")
 ;
 I 'SMALL D
 .W "    width: 25px;",!
 .W "     height:25px;",!
 .W $$RAD("5px")
 ;
 W $$GRAD("#A1A1A1","#FFFFFF")
 W "     border: 2px solid #e5e5e5;",!
 W "     position: relative;",!
 W "     top: 0px;",!
 W "     left: 0px;",!
 W "       }",!
 W !
 Q
 ;
SMALL(STAM) ;
 Q $$SMALL^W3FSZ
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
