W3CSS ; [ 08.09.26 14:25 ] [ 05.07.26 11:28 ] [ 20.04.26 15:38 ] 
 N (JB,W3CSS,%ARG)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$D(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 S PR800=+$$GET^%W1PRM("PR800")
 I 'PR800,$D(%ARG("PR800")) S PR800=%ARG("PR800") D PUT^%W1PRM("PR800",PR800)
 D PUT^%W3DEB("W3CSS","PR800=PR800 & JB=JB")
 I $D(W3CSS("MSD")) S MSD=W3CSS("MSD") K W3CSS("MSD") G BG
 S MSD=$$GET^%W1PRM("MSD")
BG ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 ;;I '$G(MSD) S $ZGBLDIR=$$^W3MAIN
 N CL S CL=$$COLOR
 ;
 N BGHD,BGTB,BGINP
 S BGHD=$$BGHD(CL) ; --- HEADER BACKGROUND
 S BGTB=$$BGTB(CL) ; --- TABLE BACKGROUND
 S BGINP=$$BGINP(CL) ; --- INPUT BACKGROUND
 S FRHD=$$FRHD(CL) ; --- HEADER FORECOLOR ( PAGES 2 ... )
 S FRTB=$$FRHDFLD(CL) ;$$FRTB(CL) ; --- TABLE FORECOLOR ( PAGES 2 ///
 ;
 S FONTFM=$$FONTFM
 ;
 W "<style>",!
 ;
 D ^W4CSS1
 ;
 W ".tdflex { display: flex }",!
 W ".spanflex { flex : 1 }",!
 ;
 W "#dhtmltooltip{",!
 W "  position: absolute;",!
 W "  width: "_$$^W4KF(200)_"px;",!
 W "  border: 1px solid #B30101;",!
 W "  padding: 0px;",!
 W "  background-color: White;",!
 W "  visibility: hidden;",!
 W "  z-index: 100;",!
 W "  font-family: Arial;",!
 W "  font-size: "_$$^W3FSZ(12)_";",!
 W "  text-decoration: none;",!
 W "  color: #000000;",!
 W "  filter: progid:DXImageTransform.Microsoft.Shadow(color=gray,direction=135);",!
 W " }",!
 W !
 W "#dhtmlpointer{",!
 W "  position:absolute;",!
 W "  left: -300px;",!
 W "  z-index: 101;",!
 W "  visibility: hidden;",!
 W " }",!
 W !
 ;
 W !
 W "a:link { text-decoration:none}",!
 W "a:visited {text-decoration:none} /*brown*/",!
 W "a:hover {text-decoration:none} /*purple*/",!
 W "a:active {text-decoration:none} /*blue*/",!
 W !
 ;
 W !
 ;
 W "#itot,#sumch,#summz,#sumca,#nikmas,#tot,#tax,#bftot,#aftot { font-weight: bold }",!
 ;
 W ".invalign {",!
 W " text-align:"_$S($$^%W1LNG="H":"left",1:"right"),!
 W "}",!
 ;
 W ".hdchoice {",!
 W FONTFM,";",!
 W "           font-size:"_$$^W3FSZ(16)_";",!
 W " color:red;",!
 W " }",!
 ;
 W " .tblmenu {",!
  W $$BGBODY($$COLOR)_";"
  W "           color:"_$$FGBODY($$COLOR)_";",!
 ;
 W FONTFM,";",!
 I $$SFC D
 .W "           font-size:"_$$^W3FSZ(12)_";",!
 .W "           font-weight:500;",!
 I '$$SFC D
 .W "           font-size:"_$$^W3FSZ(11+$$1700^W4WDSCR)_";",!
 .W "           font-weight:300;",!
 W "       }",!
 ;
 ;
 W " div {",!
  W FONTFM,";",!
 W "}",!!
 ;
 W "select { border-radius : 5px }",!
 ;
 W " table {",!
  W FONTFM,";",!
  I $$SFC D
  .W "           font-size:"_$$^W3FSZ(12)_";",!
  .W "           font-weight:500;",!
  I '$$SFC D
  .W "           font-size:"_$$^W3FSZ($S($$1700^W4WDSCR:12,1:11))_";",!
  .W "           font-weight:300;",!
 W "       }",!!
 ;
 I $$GET^%W1PRM("BOR") D
 .W "#TblPrt {"
 .W " background-color:white;",!
 .W " color:black;",!
 .W "       }",!
 ;
 W "#TblShowPrt {"
  W $$RAD^W3CSM,!
 W "       }",!
 ;
 ;
 W " table.menu {",!
 W "              color:black;",!
 W FONTFM,";",!
 W "              font-size:"_$$^W3FSZ(18)_";",!
 W "              text-align:left;",!
 W "            }",!
 W !
 ;
 W " table.memberopt {",!
 W "              color:"_$$FG(CL)_";",!
 W "             "_FONTFM,";",!
 W "              font-size:"_$$^W3FSZ(12)_";",!
 I $$^%W1LNG="H" W "              font-weight:600;",!
 W "            }",!
 W !
 ;
 W " div.memberopt {",!
 W "              position:absolute;",!
 W "              top:10px;",!
 I $$^%W1DIR="RTL" D
 .N LEFT S LEFT=$S(PR800:490,1:690)
 .N AWD S AWD=$$GET^%W1PRM("AWD")
 .I AWD>600 S LEFT=AWD-350
 .W "              left:"_LEFT_"px;",!
 I $$^%W1DIR="LTR" W "              left:"_$S(PR800:40,1:60)_"px;",!
 W "              width:300px;",!
 W "              visibility:hidden",!
 W "            }",!
 W !
 ;
 W ".tblmv {",!
 W "  position:absolute;",!
 W "  top:10%;",!
 W "  left:10%;",!
 W "  width:80%;",!
 W "       }",!
 W !
 ;
 W "th { color:"_FRHD_";",!
 D
 .I $G(%ARG("PRINT"))!$G(%ARG("MAIL"))!$G(%ARG("FAX")) D  Q
 ..W "    background-color:white;color:black;",!
 .W "    background-color:"_BGHD_";",!
 I $$SMALL^W3FSZ W " font-size:"_$$^W3FSZ(12),!
 W "}",!
 W !
 ;
 W ".tdth {text-align:center;",! ; -- td in th style
 W "       font-weight:bold}"
 W !
 ;
 W ".tdbd {border :1px solid grey} ",! ; -- td in th style
 ;
 W ".rep td {border :1px dotted grey } ",! ;
 ;
 W " .psw      {padding:"_$$^W4KF(0.3)_"cm;",!
 W "             color:"_$$PSWCOLOR(CL)_";",!
 W "             font-size:"_$$^W3FSZ(16),!  ; was 12 13/04/20
 W "           }",!
 W !!
 W " input { background-color:"_BGINP_";"
 ;;W "         border:1px solid gray",!
 W "         color:"_$$FRINP(CL)_";"
 W "        "_FONTFM,";",!
 I $$^W4TABLET=2 D
 .W "padding:0;",!
 W "             font-size:"_$$^W3FSZ(12-$$1024^W4WDSCR),!
 W "}",!
 ;
 W "input:focus {",!
  W "background-color:lightyellow" 
 W "}",!
 ;
 W ".but {",!
 W "  width:"_$$^W4KF(60)_"px;height:"_$$^W4KF(50)_"px;",!
 W "  "_$$FONTFM^W3CSS_";",!
 W "  font-size:"_$$^W3FSZ(14)_";",!
 W " }",!
 ;
 N IFRBG
 S IFRBG=$$IFRBG^W4BGBODY
 I IFRBG="" S IFRBG="white"
 W !,"iframe body { background-color:"_IFRBG_" }",! ;
 ;
 ;
 D BODY(CL)
 ;
 W ".bodyhd {",! ; bgbody for top header partition
 W "          ",$$BGHDORD(CL)_";",!
 W "          color:"_$$FG(CL)_";",!
 W FONTFM,!
 W "        }",!
 W !
 ;
 W ".bodybgr {",! ; bgbody for categories partition
 D BACKGR("BGGROUP")
 W FONTFM,!
 W "        }",!
 W !
 ;
 W ".bodybgord {",! ; bgbody for order partition
 D BACKGR("BGBDORD")
 W FONTFM,!
 W "        }",!
 W !
 ;
 W ".bodyit {",! ; bgbody for items partition
 W "          ",$$BGITEMS,";",!
 W FONTFM,!
 W "        }",!
 W !
 ;
 W ".bodytsfbg {",! ; bgbody for additions partition
  D
  .I $$^W6 D GRAD("#EFEFEF-#FFFFFF") Q
  .D BACKGR("BGADD")
 W "        }",!
 W !
 ;
 W ".bodybt {",! ; bgbody for bottom header partition
 W "          ",$$BGORDB,!
 W "        }",!
 W !
 ;
 W ".bodynext {",! ; bgbody for next pages
 D
 .I $D(W3CSS("NOBODY")) Q
 .I $G(%ARG("NOBODY")) Q
 .N CL S CL=$$COLOR
 .D BACKGR("BGNEXT")
 W FONTFM_";",!
 W "     }",!
 ;
 W ".bottopay {",! ;
 W "          color:"_$$FG2PAY_";",!
 W FONTFM_";"
 W "          font-size:"_$$^W3FSZ(12)_";"
 W "          font-weight:bold"
 W "        }",!
 W !
 ;
 W ".hklogo {",!
 ;W "      position:absolute;",!
 ;W "      left:33%;",!
 ;W "      top:30px;",!
 W "      font-family:Cooper Black; Arial ;",!
 W "      font-size:22pt;",!
 W "      color:white;",!
 W "     }",!
 ;
 W ".msdname {",!
 W "          color:"_$$FG(CL)_";",!
 W "          font-size:"_$$^W3FSZ(18)_";",!
 W "          text-align:"_$$ALGLOGO^W3MENUHD_";",!
 W "         }",!
 W !
 ;
 W ".phone {",!
 W "          color:"_$$FGPHONE_";",!
 W "          font-size:"_$$^W3FSZ(12)_";",!
 W "          font-weight:bold",!
 W "         }",!
 W !
 ;
 W ".curgr {",! ; --- CURRENT GROUP ( W3HZTSF )
 W "       font-weight:bold",!
 W "       }",!
 W !
 W ".tfrsubhead {",!
 W "       "_$$BGSUBHD(CL)_";",!
 W "       color:"_$$FGSUBHD(CL)_";",!
 W "       font-weight:bold",!
 W "       }",!
 W !
 W ".tfrgroups {",!
 W "       font-weight:bold",!
 W "       }",!
 W !
 ;
 ;
 W " .hdgrit { /* Group items header - W3HZPRTN */",!
 W "           "_$$BGGRIT_";",!
 W "            color:"_$$FGGRIT_";",!
 W FONTFM,";",!
 W "         font-size:"_$$^W3FSZ(14),!
 W "       } ",!
 W !
 ;
 W " .hdpress { ",! ; -- MESSAGE 'PRESS ON ITEM NAME COLOR'
 W "            color:"_$$FGPRESS_";",!
 W FONTFM,";",!
 W "         font-size:"_$$^W3FSZ(12)_";",!
 ;;W "         font-weight:bold;",!
 W " text-align:center;",!
 W "       } ",!
 W !
 ;
 W " .hdaddit { /*Main item header - w3hztsf */",!
 W "            "_$$BGADDIT_";",!
 W "            color:"_$$FGADDIT_";",!
 W FONTFM,";",!
 W "         font-size:"_$$^W3FSZ(14),!
 W "       } ",!
 W !
 ;
 D BGBTN^W3CSM(0)
 ;
 W ".bgitshow {",!
 D BACKGR("BGITSHOW")
 W "          }",!
 W !
 W " .items { /* item color - ITEMSHOW - W3HZPRTN */",!
 W "   color:"_$$FGITEMS_";",!
 W "   font-size:"_$$FONTIT,!
 I $$FONTIT^W3CSS<14 W ";font-weight:bold"
 W "        }",!
 W !
 W " .itemh { /* item price - ITEMSHOW - W3HZPRTN */",!
 W "   color:"_$$FGMH_";",!
 W "   font-size:"_$$FONTMH,!
 I $$FONTIT^W3CSS<14 W ";font-weight:bold"
 W "        }",!
 W !
 W " .desc { /* item description - ITEMSHOW - W3HZPRTN */",!
 W "   color:"_$$FGDET_";",!
 W "   font-size:"_$$FONTDET,!
 W "        }",!
 W !
 W " .hditemshow { /* text of heades in ITEMSHOW */",! ; -
 W "   color:"_$$FGHDITS_";",!
 W "   font-size:"_$$FONTHITS_";",!
 I $$FONTHITS^W3CSS<14 W "font-weight:bold"
 W "        }",!
 W !
 ;
 ;
 W " .hdai { /* buisiness launch header - W3HZTSF */",!
 W FONTFM,";",!
 D
 .N FSZ S FSZ=14 I $$^W6 S FSZ=16
 .W "         font-size:"_$$^W3FSZ(FSZ)_";",!
 W "         font-weight:bold;",!
 W "         color:"_$$FGHDADD,!
 W "       }",!
 D HDAIQN
 ;
 W !
 W ".noselect {",!
 W " -webkit-touch-callout: none; /* iOS Safari */",!
 W " -webkit-user-select: none; /* Safari */",!
 W " -khtml-user-select: none; /* Konqueror HTML */",!
 W " -moz-user-select: none; /* Firefox */",!
 W " -ms-user-select: none; /* Internet Explorer/Edge */",!
 W " user-select: none; /* Non-prefixed version, currently",!
 W " supported by Chrome and Opera */",!
 W "}",!!
 ;
 W !
 W " .tblordhd",! ;--- background for order table header
 W "    {",!
 W "       "_$$BGORDHD_";"
 W "       color:"_$$FGORDHD
 W "    }",!
 W !
 ;
 ;
 D
 .W " .bgtblord",! ;--- background for order table
 .W "    {",!
 .W "       "_$$BGTBLORD_";",!
 .;;W "      position:fixed;" ;;.fixed;",!
 .;;W "      top:"_$$^W4KF(100)_"px;",!
 .W "    }",!
 .W !
 ;
 W ".tdbgord {" ; - ORDER LINE BG
  W $$BGTDORD
 W " }",!
 ;
 W ".tdnomod {" ; - ORDER LINE BG
  D
  .S BGC="white"
  .W "background-color:"_BGC
 W " }",!
 ;
 W !
 W " .forecolor {",! ; --- ITEMS COLOR IN ORDER
 W "               color:"_$$FGORDIT,!
 W " }",!
 W !
 ;
 W !
 W " .forecolorflex {",! ; --- ITEMS COLOR IN ORDER
 W "               color:"_$$FGORDIT_";",!
 W "               flex:1;",!
 W " }",!
 W !
 ;
 W " .bgcur {",!
 ;;W "   border:solid 1px brown;",!
 W $$BGTDORD
 W "}",!
 W !
 ;
 W " .hdordcmn {",!
 W "      color:"_$$FGORDCMN_";",!
 W "      font-weight:bold",!
 W " }",!
 W !
 ;
 W " .hdgr {",!
 W "      color:"_$$FGORDCMN_";",!
 W "      font-weight:bold",!
 W " }",!
 W !
 ;
 ;
 ;
 W " .fgbothd { ",! ; ------ FOREGROUND FOR BOTTOM
 W FONTFM,";",!
 W "             font-weight:bold;",!
 W "             color:"_$$FGBOT_";"
 W "             font-size:"_$$^W3FSZ(12)_" }",!
 W !
 ;
 W " .hd1 { ",!
 W "            color:"_FRHD_";",!
 W "            background-color:"_BGHD_";",!
 W FONTFM,";",!
 W "            font-size:"_$$^W3FSZ(16)_";",!
 W "            text-align:center",!
 W "         } ",!
 W !
 ;
 W " .hdvw { /* page header w3ordvw; w3ordrg */",!
 W "            background-color:"_BGHD_";",!
 W "            color:"_$S($$SFC:"white",1:FRHD)_";",!
 W FONTFM,";",!
 W "            font-size:"_$$^W3FSZ(18)_";",!
 ;;W "            font-weight:bold;",!
 W "            text-align:center;",!
 W "            border:1px solid white",!
 W "         } ",!
 W !
 W " .hdvw1 { /* invers for top buttons - w3ordvw */",!
 W "            background-color:"_FRHD_";",!
 W "            color:"_$S($$SFC:"white",1:BGHD)_";",!
 W FONTFM,";",!
 W "            font-size:"_$$^W3FSZ(18)_";",!
 W "            text-align:center;",!
 W "            width:100%",!
 W !
 W "         } ",!
 W !
 W " table.hdvw td {",!
 W " font-size:"_$$^W3FSZ(16)
 W "}",!
 W !
 W ".vw {  ",!
 W "     /* use in w3ordvw.jsp - table bg*/",!
 W "      "_BGTB,!
 W "     }   ",!
 W !
 W " .vw th ",!
 W "        {background-color:"_BGHD_"; /* table header */",!
 W "         font-weight:500;",!
 W "         color:"_FRHD_";",!
 W FONTFM,";",!
 W "         font-size:"_$$^W3FSZ,!
 W "        }  ",!
 W !
 W ".vw0 {  /* use in w3ordvw.jsp - items color */",!
 W "        color:"_$$FGITVW
 W "     }",!
 W !
 W ".vw1 {  ",!
 W "     /* use in w3ordvw.jsp - adds color */",!
 W "      color:"_$$FGADDVW,!
 W "     }   ",!
 W !
 W " .vwcmnt {",!
 I '$$COLORDARK W "                  background-color:white;",!
 I $$COLORDARK W "                 background-color:",BGINP,";",!
 W "          color:"_$$FGCMNTVW_";",!
 W "          font-weight:bold"
 W "                }   ",!
 W !
 ;
 W " .hdfld",! ;--- background for order table header
 W "    {",!
 W "       color:"_$$FRHDFLD($$COLOR)_";"
 W "       font-weight:"_$S($$WGHDFLD($$COLOR):"bold",1:"normal")
 W "    }",!
 W !
 ;
 W " .hd {",!
 W "    color:"_$$BGCOLOR^W4CSS_";",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ(12)_";",!
 W "    text-align:center;",!
 W "    font-weight:600;",!
 W "        }  ",!
 ;
 W " .radiovw",!
 W "  {",!
 W "    "_$$BGBODY(CL)_";",!
 W "    border:0px",!
 W "  }",!
 W !
 ;
 W " .radiorcv",!
 W "  {",!
 W "    "_$$BGBODY(CL)_";",!
 W "    font-size:"_$$^W3FSZ_";",!
 W "    border:0px",!
 W "  }",!
 W !
 ;
 W " .btn {",!
 W "        width:100%;",!
 W FONTFM,";",!
 W "        font-size:"_$$^W3FSZ(13-$$1024^W4WDSCR)_";",!
 W "        text-align:center;",!
 W "        background-color:"_BGHD_";",!
 W "        color:"_$$FRHD(CL),! ; WHITE
 W "      }",!
 W !
 ;
 W " .btnbold {",!
 W "        width:100%;",!
 W FONTFM,";",!
 W "        font-size:"_$$^W3FSZ(13-$$1024^W4WDSCR)_";",!
 W "        text-align:center;",!
 W "        background-color:"_BGHD_";",!
 W "        font-weight:bold;",!
 W "        color:"_$$FRHD(CL),! ; WHITE
 W "      }",!
 W !
 ;
 D BTNRND
 ;
 W " .btnmenu {",!
 W "        width:93%;",!
 W FONTFM,";",!
 W "        font-size:"_$$^W3FSZ(12)_";",!
 W "        text-align:center;"
 ;
 W "        background-color:white;",!
 W "        color:"_$$BGHD(CL)_";",! ; WHITE
 ;
 W "        height:"_$$^W4KF(32)_"px;"
 ;;W "  filter: progid:DXImageTransform.Microsoft.Shadow(color=gray,direction=135);",!
 W "      }",!
 W !
 ;
 W " .btnback {",!
 W "        width:93%;",!
 W FONTFM,";",!
 W "        font-size:"_$$^W3FSZ(12)_";",!
 W "        text-align:center;",!
 ;
 W "        background-color:"_BGHD_";",!
 W "        color:"_$$FRHD(CL)_";",! ; WHITE
 ;
 W "        height:"_$$^W4KF(32)_"px;"
 ;;W "  filter: progid:DXImageTransform.Microsoft.Shadow(color=gray,direction=135);",!
 W "      }",!
 W !
 ;
 ;
 W ".disc {",!
 W "    "_FONTFM,";",!
 W " color:red;",!
 W " text-align:center",!
 W "}",!
 ;
 W ".disccmst {",!
 W "    "_FONTFM,";",!
 W " color:darkblue;",!
 W " font-size:"_$$^W3FSZ(8),!
 W "}",!
 ;
 W ".glist{",!
 W "    "_FONTFM,";",!
 W " text-align:center;"
 W " color:darkblue;",!
 W " font-size:"_$$^W3FSZ(8),!
 W "}",!
 ;
 W ".mana{",!
 W "    "_FONTFM,";",!
 W " text-align:center;"
 W " color:black;",!
 W " font-size:"_$$^W3FSZ(12),!
 W "}",!
 ;
 I $$^W4SMALL D ^W3CSM
 ;
 W "</style>",!
 K W3CSS Q
 ;
BGBODY(CL) ;
 I $$PAPJ^W4PRM,$$GETP^%W1PRM("SHOWRCPT") Q "background-color:black"
 I $G(@$$GLCOLOR@(CL,"BGBODY"))'="" Q ^("BGBODY")
 I CL="SF" Q "background-image:url('w3sfreka.jpg')"
 Q ""
 ;
FGBODY(CL) ;
 I $G(@$$GLCOLOR@(CL,"FGBODY"))'="" Q ^("FGBODY")
 Q "black"
 ;
BGNEXT(CL) ;
 I $G(CL)="" S CL=$$COLOR
 N BGNEXT S BGNEXT=$G(@$$GLCOLOR@(CL,"BGNEXT"))
 I BGNEXT'?.P Q BGNEXT
 Q $$BGBODY(CL)
 ;
NOBORD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"NOBORD"))'="" Q +^("NOBORD")
 Q 0
 ;
PSWCOLOR(CL)
 I $G(@$$GLCOLOR@(CL,"PSWCOLOR"))'="" Q ^("PSWCOLOR")
 I $$COLORDARK Q "white"
 Q "black"
 ;
FORGPSW(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FORGPSW"))'?.P Q ^("FORGPSW")
 I $$SFC Q "red"
 I $$COLORDARK Q "yellow"
 Q "black"
 ;
BGHDORD(CL) ;  w3menuhd (top) - background
 I $G(@$$GLCOLOR@(CL,"BGHDORD"))'?.P Q ^("BGHDORD")
 Q $$BGBODY(CL)
 ;
BGORDB(STAM) ; -- w3menubt (bot) background
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGORDB"))'?.P Q ^("BGORDB")
 Q "background-color:"_$$BGHD(CL)
 ;
 ;
BODY(CL)
 I $D(W3CSS("NOBODY")) Q
 I $G(%ARG("NOBODY")) Q
 ;
 I $G(%ARG("SCR"))["W3COLOR" D  Q
 .W "body {",!
 .W "       background-color:white;",!
 .W "       color:black;",!
 .W "      }",!
 .W !
 ;
 I $$^W4SMALL D  Q
 .W "body {",!
 .W "       background-color:#ebebeb;"
 .W "       color:black;"
 .W "      }",!
 .W !
 ;
 N BODYURL
 I $$SFC D PUT^%W1PRM("BODYURL","w3sfreka.jpg")
 ;;I $$DLVWEB^W4DLVCSR,'$$MMCC^W4PRM D ^W4BGBODY ; --- 24/6/25
 I '$$MMCC^W4PRM D ^W4BGBODY
 I $$^W6 D PUT^%W1PRM("BODYURL",$$W6^W4BGBODY)
 S BODYURL=$$GET^%W1PRM("BODYURL")
 ;;I $$PRSNLSET^%W1WEBMN!$$GETP^%W1PRM("PRSNLMENU"),'$$DELIS^W4PRM S BODYURL=""
 ;
 ;;S ^AA("W3CSS","BODYURL")=BODYURL_"\"_JB
 ;
 I BODYURL'="",BODYURL'["<UNDEF",'$D(W3CSS("NOBODYURL")),'$$GETP^%W1PRM("SHOWRCPT") D  Q
 .W "body {",!
 .I BODYURL'["background",BODYURL'["filter" D
 ..I BODYURL["-"!(BODYURL["^"),BODYURL'["." W $$GRD^W3CSS(BODYURL),! Q
 ..I BODYURL'["." W "background-color:"_BODYURL_";" Q
 ..W "       background-image:url('"_BODYURL_"');",!
 .I BODYURL["background"!(BODYURL["filter") W BODYURL,! 
 .W "      }",!
 .W !
 ;
 D
 .W "body { "_$$BGBODY(CL)_";",!
 .W "  color:"_$$FGBODY(CL)_";",!
 .W FONTFM_";",!
 .;;W "user-select: none;",!
 .W "     }",!
 Q
 ;
 ;
BGCHOOS(STAM) ;-- CHOOSED ITEM COLOR( W3HZPRTN )
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGCHOOS"))'?.P Q ^("BGCHOOS")
 Q "background-color:#f3f3f3"
 ;
SF(STAM) ;
 ;;I $$GET^%W1PRM("MSD")=1!($$GET^%W1PRM("MSD")=99999),$$COLOR="SF" Q 1
 I $$COLOR="SF" Q 1
 Q 0
 ;
BGQNADD(CL) ;-- QN BG ( W3HZTSF )
 Q $$BGINP(CL)
 ;
MENUBO(CL) ; -- BACK OFFICE MENU
  I $G(CL)="" S CL=$$COLOR I CL="" S CL=0
  I $G(@$$GLCOLOR@(CL,"MENUBO"))'?.P Q ^("MENUBO")
  Q $$BGHD(CL)
 ;
BGHD(CL) ; HEADER BACKGROUND COLOR ; -- PAGE 2 ...
  N BGHD
  I $G(%ARG("PRINT")) Q "WHITE"
  I $$GETP^%W1PRM("ELPOS"),$$CLRCSR^W4BGBODY?1U.E Q $$BGHD^W4BGBODY
   ;
  I $G(CL)="" S CL=$$COLOR I CL="" S CL=0
  S BGHD=$G(@$$GLCOLOR@(CL,"BGHD"))
  I BGHD[":" Q $P(BGHD,":",2)
  I BGHD'?.P Q BGHD
  Q "#990000"
  ;
BGTB(CL) ; TABLES BACKGROUND ; PAGE 2 ...
 I $G(@$$GLCOLOR@(CL,"BGTB"))'?.P Q ^("BGTB")
 Q "background-color:#fafad2"
 ;
BGINP(CL) ;
 I $G(@$$GLCOLOR@(CL,"BGINP"))'?.P Q ^("BGINP")
 Q "white"
 ;
FRINP(CL) ;
 I $G(@$$GLCOLOR@(CL,"FRINP"))'?.P Q ^("FRINP")
 Q "black"
 ;
FRHD(CL) ; --- HEADER COLOR ( NEXT PAGES )
 I $G(%ARG("PRINT")) Q "BLACK"
 I $L($G(CL)),$G(@$$GLCOLOR@(CL,"FRHD"))'?.P Q ^("FRHD")
 Q "white"
 ;
FGHDUS(CL) ; --- HEADER COLOR ( NEXT PAGES )
 I $G(@$$GLCOLOR@(CL,"FGHDUS"))'?.P Q ^("FGHDUS")
 Q $$BGHD(CL)
 ;
FGHDMSD(STAM) ; --- HEADER COLOR ( NEXT PAGES )
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGHDMSD"))'?.P Q ^("FGHDMSD")
 Q "black"
 ;
FRHDFLD(CL) ; --- HEADER FIELD COLOR ( PAGE 2 .... )
 I $G(@$$GLCOLOR@(CL,"FRHDFLD"))'?.P Q ^("FRHDFLD")
 Q "black"
 ;
WGHDFLD(CL) ; HEADER FIELD WEIGHT
 I $G(@$$GLCOLOR@(CL,"WGHDFLD"))'?.P Q ^("WGHDFLD")
 Q "bold"
 ;
FGFLD(CL) ; --- FIELD COLOR ( PAGE 2 .... )
 I $G(@$$GLCOLOR@(CL,"FGFLD"))'?.P Q ^("FGFLD")
 Q "black"
 ;
WGFLD(CL) ; FIELD WEIGHT ( ITEM PAGE  2 )
 I $G(@$$GLCOLOR@(CL,"WGFLD"))'?.P Q ^("WGFLD")
 Q "bold"
 ;
FGSUGT(STAM) ; --- HEADER FIELD COLOR ( PAGE 2 .... )
 I $$CALLCENTER Q "BROWN"
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGSUGT"))'?.P Q ^("FGSUGT")
 Q "yellow"
 ;
FGMAKOR(STAM) ; --- HEADER FIELD COLOR ( PAGE 2 .... )
 I $$CALLCENTER Q "BLACK"
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGMAKOR"))'?.P Q ^("FGMAKOR")
 Q "BLACK"
 ;
FGDLVPAY(STAM) ;
 N CL,CLDLV S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGDLVPAY"))'?.P S CLDLV=^("FGDLVPAY") I $$FUNC^%UCASE(CLDLV)'="WHITE",CLDLV'["FFFFFF" Q CLDLV
 Q "blue"
 ;
FGTOT(STAM) ; --- ORDER TOTAL
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGTOT"))'?.P Q ^("FGTOT")
 Q "darkblue"
 ;
FRTB(CL) ; TABLES FORECOLOR ;
 I $G(@$$GLCOLOR@(CL,"FRTB"))'?.P Q ^("FRTB")
 Q "black" ;Q "#7F3D09" ; -- dark brown
 ;
FRACCENT(CL) ;
 Q $$FGFLD(CL)
 ;
 ;
FG(CL) ; HEADER FG
 I $G(@$$GLCOLOR@(CL,"FG"))'?.P Q ^("FG")
 I $$^W4ELPOS Q "yellow"
 ;;I $$DLVWEB^W4DLVCSR Q "yellow"
 Q "black"
 ;
FGODHD1(STAM) ; HEADER HD1 IN ORDDET
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGODHD1"))'?.P Q ^("FGODHD1")
 Q "#d90300"
 ;
FGODHD2(STAM) ; HEADER HD1 IN ORDDET
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGODHD2"))'?.P Q ^("FGODHD2")
 Q "#d90300"
 ;
FGSC(CL) ; SEARCH FOREGROUND
 I $G(@$$GLCOLOR@(CL,"FGSC"))'?.P Q ^("FGSC")
 Q "black"
 ;
FGPHONE(STAM) ; COLOR PHONE NUMBER
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGPHONE"))'?.P Q ^("FGPHONE")
 Q $$FRHD(CL)
 ;
FONTFM(STAM) ;
 Q $$FONTFM^W4CSS1
 ;
FONTFMBOLD(STAM) ;
  I $$GET^%W1PRM("REST") Q "font-family:Narkis Block,Guttman Haim,Aharoni"
  Q $$FONTFM
 ;
COLOR(STAM) ;
 Q $$COLOR^W4GETCLR
 ;
LNFRDEF(CL) ; -- LINKS <a> COLOR
 Q "black"
 ;
LNFROVER(CL) ;
 I CL="DS" Q $$BGHD(CL)
 Q "purple"
 ;
CONTRAST(CL) ;
 I $G(@$$GLCOLOR@(CL,"CONTRAST"))'?.P Q ^("CONTRAST")
 I CL="REST" Q "white"
 I $$COLORDARK Q "yellow"
 I CL="FK" Q "brown"
 Q "red"
 ;
FC(CL) ;-- ITEMS COLOR
 I $G(@$$GLCOLOR@(CL,"FC"))'?.P Q ^("FC")
 Q "#4EA800"
 ;
FGCD(STAM) ;-- ITEMS CODE COLOR
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGCD"))'?.P Q ^("FGCD")
 Q $$BGHD(CL)
 ;
FGITEMS(STAM) ;-- ITEMS COLOR
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGITEMS"))'?.P Q ^("FGITEMS")
 Q $$BGHD(CL)
 ;
FGMH(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGMH"))'?.P Q ^("FGMH")
 Q $$BGHD(CL)
 ;
FGDET(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGDET"))'?.P Q ^("FGDET")
 Q "black"
 ;
FGLINE(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGLINE"))'?.P Q ^("FGLINE")
 Q "gray"
 ;
FGLEV(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGLEV"))'?.P Q ^("FGLEV")
 Q $$BGHD(CL)
 ;
SFC(STAM) ;
 I $$COLOR="SF" Q 1
 Q 0
 ;
BGORDHD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGORDHD"))'?.P Q ^("BGORDHD")
 I CL="JO" Q "background-color:"_$$FRTB(CL)
 Q "background-color:"_$$BGHD(CL)
 ;
FGORDHD(STAM) ;
 N CL S CL=$$COLOR
 I $$^W6 Q "white"
 I $$CALLCENTER Q $$CCOLOR
 I $G(@$$GLCOLOR@(CL,"FGORDHD"))'?.P Q ^("FGORDHD")
 Q $$FG(CL)
 ;
BGTDORD(STAM) ; --- BG ORDER ITEMS
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGTDORD"))'?.P Q ^("BGTDORD")
 Q "background-color:"_$S($$SF!$$COLOR="REST":"white",1:"#eaeaea")
 ;
COLORDARK(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"DARK")) Q 1
 I CL="RW"!(CL="OG")!(CL="DRW")!(CL="REST")!(CL="DS")!(CL="JO")!(CL="VG") Q 1
 Q 0
 ;
WELCOMECOLOR(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"WELCOMECOLOR"))'?.P Q ^("WELCOMECOLOR")
 Q "white"
 ;
CLR(CL) ;
 I $G(@$$GLCOLOR@(CL,"CLR"))'?.P Q ^("CLR")
 Q "white"
 ;
PHONEIMG(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"PHONEIMG"))'?.P Q +^("PHONEIMG")
 I $$COLORDARK Q 0
 Q 1
 ;
FGMENU(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGMENU"))'?.P Q ^("FGMENU")
 N CLR S CLR="brown"
 I CL="OG" S CLR=$$BGHD("OG")
 Q CLR
 ;
FGPRINT(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGPRINT"))'?.P Q ^("FGPRINT")
 Q "black"
 ;
BCURGR(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BCURGR"))'?.P Q ^("BCURGR")
 I CL="OG" Q $$BGHD(CL)
 Q $$BGHD(CL)
 ;
FGCURGR(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGCURGR"))'?.P Q ^("FGCURGR")
 I CL="FK" Q "white"
 I $$^W4ELPOS Q "red"
 Q $$FG(CL)
 ;
BGSUBHD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGSUBHD"))'?.P Q ^("BGSUBHD")
 Q "background-color:"_$$BGHD(CL)
 ;
FGSUBHD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGSUBHD"))'?.P Q ^("FGSUBHD")
 Q $$FRHD(CL)
 ;
BGGROUP(STAM) ;
 I $$^W6 Q "background-color:white"
 N CL,BG S CL=$$COLOR
 N BGGROUP
 S BGGROUP=$G(@$$GLCOLOR@(CL,"BGGROUP"))
 I BGGROUP'?.P Q BGGROUP
 Q "background-color:white"
 ;
FGGROUP(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGGROUP"))'?.P Q ^("FGGROUP")
 Q $$BGHD(CL)
 ;
BGTRGR(STAM) ;
 N CL,BG S CL=$$COLOR
 I $$WW^W6 Q $$GRAD1^W3CSM("lightgrey","white")
 ;
 I $G(@$$GLCOLOR@(CL,"BGTRGR"))'?.P Q ^("BGTRGR")
 Q $$BGGROUP
 ;
 ;
HGTRGR(STAM) ;
 N CL,HG S CL=$$COLOR,HG=""
 I $$^W6 Q 50
 ;
 I $G(@$$GLCOLOR@(CL,"HGTRGR"))'?.P S HG=^("HGTRGR")
 Q HG
 ;
 ;
BGKUPA S BG=$$BG^W4BGBODY
 Q
 ;
BGITEMS(STAM) ;
 N CL S CL=$$COLOR
 N BG S BG=$G(@$$GLCOLOR@(CL,"BGITEMS"))
 N BGCLR S BGCLR=BG I BG?1"background".E S BGCLR=$P(BG,":",2,20)
 I $$W1^W6ARG S BGCLR="E0CFB5^FFFFFF"
 I BGCLR["-"!(BGCLR["^") Q $$GRD(BGCLR) 
 I BG'?.P,BG'["background" S BG="background:"_BG
 I BGCLR["url(" Q "background-size:cover;"_BG
 I BGCLR'?.P Q BG 
 Q "background-color:white"
 ;
BGITSHOW(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGITSHOW"))'?.P Q ^("BGITSHOW")
 Q $$BGITEMS
 ;
FONTCD(STAM) ;
 N CL S CL=$$COLOR
 I $$DLV^W4DLVCSR Q $$^W3FSZ(10)
 I $G(@$$GLCOLOR@(CL,"FONTCD"))'?.P Q ^("FONTCD")
 Q $$^W3FSZ
 ;
FONTMH(STAM) ;
 N CL S CL=$$COLOR
 I $$DLV^W4DLVCSR Q $$^W3FSZ(12)
 I $G(@$$GLCOLOR@(CL,"FONTMH"))'?.P Q ^("FONTMH")
 Q $$^W3FSZ
 ;
FONTIT(STAM) ;
 N CL S CL=$$COLOR
 I $$DLV^W4DLVCSR Q $$^W3FSZ(12)
 I $G(@$$GLCOLOR@(CL,"FONTIT"))'?.P Q ^("FONTIT")
 ;;I $$DLVWEB^W4DLVCSR Q $$^W3FSZ(12)
 Q $$^W3FSZ
 ;
FONTHITS(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FONTHITS"))'?.P Q ^("FONTHITS")
 Q $$^W3FSZ
 ;
FONTDET(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FONTDET"))'?.P Q ^("FONTDET")
 Q $$^W3FSZ(11)
 ;
BGGRIT(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGGRIT"))'?.P Q ^("BGGRIT")
 N BGHD S BGHD=$$BGHD(CL)
 I BGHD["background" Q BGHD
 Q "background-color:"_BGHD
 ;
FGGRIT(STAM) ;
 I $$CALLCENTER Q $$CCOLOR
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGGRIT"))'?.P Q ^("FGGRIT")
 I CL="FK" Q "white"
 Q $$FG(CL)
 ;
FGPRESS(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGPRESS"))'?.P Q ^("FGPRESS")
 Q $$BGHD(CL)
 ;
FGHDITS(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGHDITS"))'?.P Q ^("FGHDITS")
 I $$^W4ELPOS Q "brown"
 Q $$FG(CL)
 ;
BGADD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGADD"))'?.P Q ^("BGADD")
 I $$W1^W6ARG Q "E0CFB5^FFFFFF"
 Q "white"
 ;
FGADD(STAM) ;
 I $$^W4SMALL Q "black"
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGADD"))'?.P Q ^("FGADD")
 I $$DLVMOUSE^W4PRM=1 Q "black"
 Q $$FGITEMS
 ;
FGADDCHS(STAM) ;
 I $$^W4SMALL Q "brown"
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGADDCHS"))'?.P Q ^("FGADDCHS")
 Q "brown"
 ;
FGHDADD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGHDADD"))'?.P Q ^("FGHDADD")
 Q "green"
 ;
FGMHADD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGMHADD"))'?.P Q ^("FGMHADD")
 Q $$FGMH
 ;
FGPLUS(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGPLUS"))'?.P Q ^("FGPLUS")
 Q "green"
 ;
FGMIN(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGMIN"))'?.P Q ^("FGMIN")
 Q "red"
 ;
FGMAXADD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGMAXADD"))'?.P Q ^("FGMAXADD")
 Q "black"
 ;
FGTOTADD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGTOTADD"))'?.P Q ^("FGTOTADD")
 Q "red"
 ;
FGADDIT(STAM) ;
 I $$^W6 Q "white"
 I $$CALLCENTER Q $$CCOLOR
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGADDIT"))'?.P Q ^("FGADDIT")
 Q $$FG(CL)
 ;
BGADDIT(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGADDIT"))'?.P Q ^("BGADDIT")
 Q "background-color:"_$$BGHD(CL)
 ;
FGADDTO(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGADDTO"))'?.P Q ^("FGADDTO")
 Q $$FGADD
 ;
ADDBOLD(STAM) ;
 N CL S CL=$$COLOR
 Q +$G(@$$GLCOLOR@(CL,"ADDBOLD"))
 ;
ADDWEIGHT(STAM) ;
 I $$ADDBOLD Q "bold"
 Q 200
 ;
BGBDORD(STAM) ;
 I $$SMALL^W4SMALL Q $$BG5^W4BGBODY
 ;
 N CL,BG S CL=$$COLOR
 N BG S BG=$G(@$$GLCOLOR@(CL,"BGBDORD"))
 I BG'?.P Q BG
 ;;I $$DLVWEB^W4DLVCSR,'$$SFC^W3CSS D BGKUPA Q BG
 Q $$BGGROUP
 ;
 ;
BGTBLORD(STAM) ; -- KAVIM BE TAVLAT HAZMANA
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGTBLORD"))'?.P Q ^("BGTBLORD")
 Q "background-color:gray"
 ;
FGORDIT(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGORDIT"))'?.P Q ^("FGORDIT")
 Q "black"
 ;
BGORDCUR(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"BGORDCUR"))'?.P Q ^("BGORDCUR")
 Q "background-color:white;"
 ;
FGORDCD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGORDCD"))'?.P Q ^("FGORDCD")
 Q $$FGORDIT
 ;
FGORDMH(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGORDMH"))'?.P Q ^("FGORDMH")
 Q "black"
 ;
FGORDADD(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGORDADD"))'?.P Q ^("FGORDADD")
 Q "green"
 ;
FGORDCMN(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGORDCMN"))'?.P Q ^("FGORDCMN")
 Q "brown"
 ;
FGBOT(STAM) ;
 N CL S CL=$$COLOR
 I $$CALLCENTER Q $$CCOLOR
 I $G(@$$GLCOLOR@(CL,"FGBOT"))'?.P Q ^("FGBOT")
 I $$COLOR^W3CSS="OG" Q $$FC^W3CSS($$COLOR^W3CSS)
 I $$COLORDARK^W3CSS Q "white"
 Q "black"
 ;
FG2PAY(STAM) ;
 N CL S CL=$$COLOR
 I $$CALLCENTER Q $$CCOLOR
 I $G(@$$GLCOLOR@(CL,"FG2PAY"))'?.P Q ^("FG2PAY")
 I $$COLORDARK Q "white"
 Q ""
 ;
FGITVW(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGITVW"))'?.P Q ^("FGITVW")
 Q "black"
 ;
FGADDVW(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGADDVW"))'?.P Q ^("FGADDVW")
 Q "green"
 ;
FGCMNTVW(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGCMNTVW"))'?.P Q ^("FGCMNTVW")
 Q "brown"
 ;
FGENCR(STAM) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"FGENCR"))'?.P Q ^("FGENCR")
 Q "darkblue"
 ;
CLGRAD(COLOR) ;
 I $L($TR(COLOR,"#",""))=13,COLOR'[":",COLOR["-"!(COLOR["^") Q 1
 Q 0
 ;
GRD(BG) ;
 N CL1,CL2
 I BG["^" D  Q $$GRAD1^W3CSM(CL1,CL2)
 .S CL1=$P(BG,"^") I $E(CL1)'="#",$L(CL1)=6 S CL1="#"_CL1
 .S CL2=$P(BG,"^",2) I $E(CL2)'="#",$L(CL2)=6 S CL2="#"_CL2
 ;
 S CL1=$P(BG,"-") I $E(CL1)'="#",$L(CL1)=6 S CL1="#"_CL1
 S CL2=$P(BG,"-",2) I $E(CL2)'="#",$L(CL2)=6 S CL2="#"_CL2
 Q $$GRAD^W3CSM(CL1,CL2)
 ;
 ;
GRAD(BG) ;
 N CL1,CL2
 I BG["^" D  Q
 .S CL1=$P(BG,"^") I $E(CL1)'="#" S CL1="#"_CL1
 .S CL2=$P(BG,"^",2) I $E(CL2)'="#" S CL2="#"_CL2
 .W $$GRAD1^W3CSM(CL1,CL2),!
 ;
 S CL1=$P(BG,"-") I $E(CL1)'="#" S CL1="#"_CL1
 S CL2=$P(BG,"-",2) I $E(CL2)'="#" S CL2="#"_CL2
 W $$GRAD^W3CSM(CL1,CL2),!
 Q
 ;
 ;
USERCODE(STAM) ;
 I $$SFC Q "<img src=""w3sfusr.jpg"" />"
 N IMG S IMG=$$IMG("USRCOLOR") I IMG'="" Q IMG
 Q $$^%W1DICT("USERCODE")_"&nbsp;"
 ;
REMEMBERME(STAM) ;
 I $$SFC Q "<img src=""w3sfrmb.jpg"" />"
 N IMG S IMG=$$IMG("RMBME") I IMG'="" Q IMG
 N COLOR S COLOR=$G(@$$GLCOLOR@($$COLOR,"RMBME"))
 N ST S ST=""
 I $L(COLOR) S ST=ST_"<span style=""color:"_COLOR_";font-size:"_$$^W3FSZ(12)_""">"
 S ST=ST_$$^%W1DICT("REMEMBERME")
 I $L(COLOR) S ST=ST_"</span>"
 Q ST
 ;
 ;
SUBMIT ;
 N OU
 I $$SFC D  W OU Q  ; FOR SF - REGISTATION
 .S OU="<img src=""w3sfreg.jpg"" style=""cursor:pointer"" "
 .S OU=OU_"onClick=""ToProfile('"_+$G(JB)_"',true)"" />"
 ;
 N IMG S IMG=$$IMG("SUBMBTN","SubmClick('"_+$G(JB)_"')") I IMG'="" W IMG Q
 ;
 D ROUNDBUT^%W1JS("rbtsubmit",$$^%W1DICT("SUBMIT"),"SubmClick("_$G(JB)_")",$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11+$$1700^W4WDSCR)_";color:green;width:80px")
 Q
 ;
HDPSW(STAM) ;
 I $$SFC^W3CSS Q "<img src='w3sfpsw.jpg' />"
 N IMG S IMG=$$IMG("PSWCOLOR") I IMG'="" Q IMG
 Q $$^%W1DICT("PASSWORD")_"&nbsp;"
 ;
FORGETPSW ;
 I $$SFC^W3CSS D FORGSFC Q
 ;
 N IMG S IMG=$$IMG("FORGPSW","SendMail('"_+$G(JB)_"')") I IMG'="" W IMG Q
 ;
 W "<a href=""#"" onClick=""SendMail('"_+$G(JB)_"')"" "
 W " style=""font-size:"_$$^W3FSZ(12)
 W ";color:"_$$FORGPSW_""">"
 W "&nbsp;"_$$^%W1DICT("FORGETPSW")_"</a>",!
 Q
 ;
FORGSFC ;
 W "&nbsp;<img src='w3sffrg.jpg' style=""cursor:pointer"" "
 W " onClick=""SendMail('"_+$G(JB)_"')"" />"
 Q
 ;
REGSFC ;
 W "<img src=""w3sfreg.jpg"" style=""cursor:pointer"" "
 W " onClick=""ToProfile('"_+$G(JB)_"',true)"" />"
 Q
 ;
SBMSFC ;
 W "<img src=""w3sfsbm.jpg"" style=""cursor:pointer"" "
 W " onClick=""SubmClick('"_+$G(JB)_"')"" />"
 Q
 ;
REG ;
 I $$SFC^W3CSS D SBMSFC Q
 ;
REGBTN ;
 N IMG S IMG=$$IMG("SIGNBTN","ToProfile('"_+$G(JB)_"',true)") I IMG'="" W IMG Q
 ;
 D ROUNDBUT^%W1JS("rbtreg",$$^%W1DICT("REGISTRY"),"ToProfile("_$G(JB)_",true)",$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11+$$1700^W4WDSCR)_";color:red;width:80px")
 Q
 ;
 ;
REGNEW ;
 I $$SFC^W3CSS D REGSFC Q
 D REGBTN
 Q
 ;
MEMBERPRESSHERE ;
 I $$SFC^W3CSS D  Q
 .W "<img src=""w3sfmmbhere.jpg"" />"
 ;
 N IMG S IMG=$$IMG("MEMBHERE") I IMG'="" W IMG Q
 ;
 W $$^%W1DICT("MEMBERPRESSHERE")
 Q
 ;
LOGO(MSD) ;
 N CL S CL=$$COLOR
 I $G(@$$GLCOLOR@(CL,"LOGO"))'="" Q $$FUNC^%LCASE(^("LOGO"))
 I $$^%L1ZOS(10,$$WEBL^W3MAIN_"w3logo"_$G(MSD)_".bmp")>-1 Q "w3logo"_MSD_".bmp"
 Q ""
 ;
HDSEARCH ;
 N IMG S IMG=$$IMG("FGSC") I IMG'="" D  Q
 .W "<td colspan=""2"">"_IMG_"</td>",!
 ;
 W "<td>"
  W "<span style=""font-size:"_$$^W3FSZ(12)_";"
  W $S($$^%W1LNG="H":"font-weight:bold;",1:"")
  W " color:"_$$FGSC^W3CSS($$COLOR^W3CSS)_""">",!
   D
   .N SRC S SRC="SEARCHNAMEORCODE"
   .W $$^%W1DICT(SRC)
  W "</span>",!
 W "</td>",!
 Q
 ;
 ;
SEARCH ;
 I $$SFC^W3CSS D  Q
 .W "<td valign=""center"" style=""cursor:pointer"">"
 .W " <img src='w3sfsrc.jpg' onClick='ClickSrch()' />"
 .W "</td>"
 ;
 N IMG S IMG=$$IMG("SRCHBTN","ClickSrch()") I IMG'="" D  Q
 .W "<td valign=""center"" "_$$^%W1ALIGN_" >"
 . W IMG
 .W "</td>",!
 ;
 W "<td> "
  I $$DLVWEB^W4DLVCSR D
  .W "<br>",!
  ;
  D ROUNDBUT^%W1JS("rbtsubmhip",$$^%W1DICT("SEARCH"),"ClickSrch()",$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11+$$1700^W4WDSCR)_";color:black")
 W "</td>",!
 Q
 ;
IMG(SRC,PROC) ;
 Q $$^W3IMG(SRC,$G(PROC))
 ;
BACKGR(PRM)
 N BGPRM X "S BGPRM=$$"_PRM
 I $$CLGRAD(BGPRM) D GRAD(BGPRM) Q
 W "          ",BGPRM,";",!
 Q
 ;
HDAIQN ;
 W " .hdaiqnb { /* buisiness launch header W4 - main quantity */",!
 W FONTFM,";",!
 W "         font-size:"_$$^W3FSZ(12)_";",!
 W "         font-weight:600;",!
 W "         color:brown",!
 W "         }",!
 W !
 Q
 ;
PRINT(STAM) ;
 I $G(%ARG("PRINT"))!$$GETP^%W1PRM("PRINT") Q 1
 Q 0
 ;
CALLCENTER(STAM) ;
 Q $$CALLCENTER^W4PRM
 ;
CCOLOR(STAM) ;
 Q "YELLOW"
 ;
BTNRND ; 
 N SZ S SZ=40 I $$1024^W4WDSCR S SZ=40
 W ".btnrnd {",!
 W "font-family:Tahoma,Arial;",!
 ;;W "height:"_$$^W4KF(SZ)_"px;",!
 W "font-size:"_$$^W3FSZ(16)_";",!
 W $$RAD^W3CSM(6),!
 W "}",!
 Q
 ;
TBLRND(TBLID,OKR) ;
 W "#"_TBLID_" { ",!
 W "  border-collapse: collapse; ",!
 W "  border-radius: "_OKR_"px; ",!
 W "  } ",!!
 ;
 W "#"_TBLID_" td { ",!
 W "  border: 1px dotted black; ",!
 W "} ",!!
 ;
 W "#"_TBLID_" th:first-child { ",!
 W "  border-top-right-radius: "_OKR_"px; ",!
 W "} ",!!
 ;
 W "#"_TBLID_" th:last-child { ",!
 W " border-top-left-radius: "_OKR_"px; ",!
 W !!
 Q
 ;
TABLEROUND(OKR) ;
 W "table { ",!
 W "  border-collapse: collapse; ",!
 W "  border-radius: "_OKR_"px; ",!
 W "  } ",!!
 ;
 W "table th:first-child { ",!
 W "  border-top-right-radius: "_OKR_"px; ",!
 W "} ",!!
 ;
 W "table th:last-child { ",!
 W " border-top-left-radius: "_OKR_"px; ",!
 W "}",!
 W !!
 Q
 ;
 ;
GLCOLOR() ; 
 Q $$GLCOLOR^W4GETCLR
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
