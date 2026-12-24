W4CSS ; [ 11.02.26 17:02 ] [ 30.12.25 05:27 ] [ 29.12.25 10:47 ] 
 N FONTFM S FONTFM=$$FONTFM^W4CSS1
 N BGHD S BGHD=$$BGHD^W3CSS($$COLOR^W3CSS)
 N FRHD S FRHD=$$FRHD^W3CSS($$COLOR^W3CSS)
 ;
 W "<style>",!
 D ^W4CSS1
 ;
 W ".noselect {",!
 W " user-select: none; /* Non-prefixed version, currently",!
 W " supported by Chrome and Opera */",!
 W "}",!!
 ;
 W "}",!!
 W !
 W !
 W " .divsheet {",!
 W "    margin:0;",!
 W "    padding:0;",!
 W "    top:0px;",!
 W "    left:0px;",!
 W "    width:100%;",!
 W "    height:100%;",!
 W "   background-color:white;",!
  ;;W $$GRAD1^W3CSM("#FFFFFF","#A1A1A1")_";",!
 W "    "_$$RAD_";",!
 W "    border:"_$$^W4KF(2)_"px white ridge",!
 W "}",!
 W !
 W " .tdsheet {",!
 W "   background-color:white;",!
 W "    "_$$RAD_";"
  I $D(%ARG("GRAD")) W $$GRAD1^W3CSM($P(%ARG("GRAD"),"<>"),$P(%ARG("GRAD"),"<>",2))
 W "    border:"_$$^W4KF(3)_"px white ridge",!
 I $$GETP^%W1PRM("SHOWRCPT") D
 . W ";position:relative",!
 W "}",!
 ;
 W ".right-corner-image {",!
  W "position:absolute;",!
  W "top:0;",!
  W "right:0;",!
  W "width:20px;",!
  W "height:20px",!
 W "}",! 
 ;
 W ".tblbut {",!
 W " font-size:"_$$^W3FSZ(14)_";"
 W "}",!
 ;
 W ".tblbut tr {",!
 W "height:"_$$^W4KF(60)_"px;",!
 W "}",!
 ;
 W ".tblbut td {",!
 W " text-align:center;"
 W " border: ridge "_$$^W4KF(3)_"px white ;",!
 W $$RAD^W3CSM
 W "}",!
 ;
 W " .tdgroup {",!
 W "   background-color:#990000;",!
 W "    "_$$RAD_";"
 W "    border:"_$$^W4KF(2)_"px #990000 ridge",!
 W "}",!
 W !
 W " th {",!
 W "     background-color:"_BGHD,";",!
 W "     color:"_FRHD,";",!
 W "    }",!
 W !
 W " .sheetbody {",!
 W "    text-align:center;",!
 W "    color:black;",!
 W FONTFM,";",!
 D
 .N SZMLZ S SZMLZ=$G(@$$^W4PRM@("SZMLZ"))
 .I SZMLZ<12 S SZMLZ=$S($$1700^W4WDSCR:14,1:12)
 .S SZMLZ=SZMLZ-$$SMALL^W3FSZ
 .W "    font-size:"_$$^W3FSZ(SZMLZ)_";",!
 ;
 W "    font-weight:bold;",!
 W "        }  ",!
 W !
 W " .sheetgroups {",!
 ;;W "    background-color:"_$$GRBG_";",!
 W "    color:"_$$GRFG_";",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ(12+$$1700^W4WDSCR)_";",!
 W "    font-weight:600;",!
 W "    "_$$RAD_";"
 W "        }  ",!
 W !
 W " .sheetfunctions {",!
 W "    background-color:yellow;",! ;;_$$FNBG_";",!
 W "    color:"_$$FNFG_";",!
 W "    text-align:center;",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ(12)_";",!
 W "    font-weight:600;",!
 W "    padding:5;",!
 W $$RAD_";",!
 W " border: "_$$^W4KF(3)_"px ridge white;",!
 W "        }  ",!
 W !
 W " .sheetexit {",!
 W "    background-color:red;",!
 W "    color:white;",!
 W "    text-align:center;",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ($S($$1024^W4WDSCR:12,1:14))_";",!
 W "    font-weight:600;",!
 W "    cursor:pointer;",!
 W "    "_$$RAD_";",!
 W "    border:"_$$^W4KF(3)_"px white ridge",! 
 W "        }  ",!
 W !
 ;
 W " .digit {",!
 D NOSEL^W4CSS1
 W "    background-color:#eaeaea;",!
  W $$RAD^W3CSM(6)_";",!
 W "    border:2px lightgrey ridge;"
 W "    color:black;",!
 W "    text-align:center;",!
 W FONTFM,";",!
 N DGFSZ S DGFSZ=16 I $$1024^W4WDSCR S DGFSZ=14
 I $$1700^W4WDSCR S DGFSZ=18
 N FSZ S FSZ=$$^W3FSZ(DGFSZ+$S($$SMALL^W3FSZ:36,$$^W4TABLET=1:-3,$$^W4TABLET=2:+5,1:0)) ; -- +5
 I $$LINUX^W4POSPRM S FSZ=FSZ-1
 W "    font-size:"_FSZ_"pt;",!
 W "    font-weight:bold;",!
 W "    cursor:pointer;",!
 D
 .I $$^W4TABLET=2 W " padding:18;",! Q
 .I $$^W4TABLET=1 W " padding:2;",! Q
 .I $$1700^W4WDSCR W " padding:8;",! Q
 .I $$1024^W4WDSCR W " padding:3;",! Q
 W "        }  ",!
 W !
 W " .btntb {",!
 W "    background-color:#eaeaea;",!
 W "    color:black;",!
 W "    text-align:center;",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ(14)_";",!
 W "    font-weight:600;",!
 W "    cursor:pointer;",!
 W "        }  ",!
 W !
 W " .cmnt {",!
 W "    background-color:#eaeaea;",!
 W "    color:black;",!
 W "    text-align:center;",!
 W FONTFM,";",!
 W "    cursor:pointer;"
 W "    font-size:"_$$^W3FSZ(14)_";",!
 W "        }  ",!
 W !
 W " .psw {",!
 W "    width:100%;"
 W "    color:black;",!
 W "    text-align:center;",!
 W "    font-size:"_$$^W3FSZ($$PSWSZ)_";",!
 W "    font-weight:600;",!
 W "        }  ",!
 W !
 W " .pswsbm {",!
 W "    width:100%;",!
 W "    height:"_$$^W4KF($S($$^W4TABLET=2:80,1:55))_"px;",!
 W "    text-align:center;",!
 W "    color:green;",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ($$PSWSZ)_";",!
 W "        }  ",!
 W !
 W " .pswhd {",!
 W "    text-align:center;",!
 W "    color:red;",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ(18)_";",!
 W "        }  ",!
 W !
 W " .rkv {",!
 W "    width:100%;"
 W "    color:black;",!
 W "    text-align:center;",!
 W "    font-size:"_$$^W3FSZ($$PSWSZ)_";",!
 W "    font-weight:600;",!
 W "        }  ",!
 W !
 W " .rkvsbm {",!
 W "    width:99%;",!
 W "    height:"_$$^W4KF($S($$^W4SMALL:30,1:40))_"px;",!
 W "    text-align:center;",!
 W "    color:green;",!
 W FONTFM,";",!
 W "    background-color:#eaeaea;",!
 W "    font-size:"_$$^W3FSZ($$PSWSZ)_";",!
 W "        }  ",!
 W !
 W " .rkvhd {",!
 W "    text-align:center;",!
 W "    color:red;",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ(20)_";",!
 W "        }  ",!
 W !
 W " .cellhd {",!
 D NOSEL^W4CSS1
 W "    color:"_$$BGCOLOR_";",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ($S($$1024^W4WDSCR:11,1:12))_";",!
 W "    text-align:center;",!
 W "    font-weight:600;",!
 W "        }  ",!
 W !
 W " .celldata {",!
 W "    color:green;",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ(10)_";",!
 W "    text-align:center;",!
 W "    font-weight:600;",!
 W "        }  ",!
 W !
 W " .cur {",!
 ;;W "    color:red;",!
 ;W "   text-decoration:underline;",!
 W FONTFM,";",!
 W "    font-size:"_$$^W3FSZ(12)_";",!
 W "    text-align:center;",!
 W "    font-weight:600;",!
 W "    border:"_$$^W4KF(2)_"px brown solid;",!
 W "        }  ",!
 W !
 ;
 W " .busy {",!
 W "   font-size:"_$$^W3FSZ(10)
 W "       }",!
 W !
 ;
 W " .hdordrkv {",!
 D
 .W "   font-size:"_$$^W3FSZ(12)_";",!
 .W "   font-weight:bold;",!
 .W FONTFM_";",!
 .D
 ..N CLRCSR S CLRCSR=$$CLRCSR^W4BGBODY
 ..I CLRCSR?1U.E D  Q
 ...N BG,FG
 ...S BG=$$HDORDRKVBG^W4BGBODY
 ...I BG'="" W "   background-color:"_BG_";",!
 ...S FG=$$HDORDRKVFG^W4BGBODY
 ...I FG'="" W "   color:"_FG_";",!
 ..
 ..I '$$CCWEBR^W4PRM,'$$MMCC^W4PRM W "   background-color:"_$$FNFG_";",!
 ..W "   color:white;",!
 ;
 I $$SFC^W3CSS,$$DLVWEB^W4DLVCSR D
 .W "   color:red;",!
 W "        }",!
 W !
 ;
 W " .hdord {",!
 I '$$SFC^W3CSS D
 .W "   font-size:"_$$^W3FSZ(12)_";",!
 .W "   font-weight:bold;",!
 .W FONTFM_";",!
 .
 .I '$G(%ARG("ZAG")),'$$CCWEBR^W4PRM,'$$MMCC^W4PRM D
 ..W $$HDORDBG^W4BGBODY_";",!
 ..W "color:"_$$HDORDFG^W4BGBODY_";",!
 . 
 .I $G(%ARG("ZAG")) D
 ..W "background-color:"_$G(@$$^W4PRM@("ZAG","BTBG"))_";",!
 ..W "color:"_$G(@$$^W4PRM@("ZAG","BTFG"))_";",!
 W "        }",!
 W !
 ;
 D HDAIQN^W3CSS
 ;
 W " .hdvw { ",!
 W "            background-color:"_BGHD_";",!
 W "            color:"_FRHD_";",!
 W FONTFM,";",!
 W "            font-size:"_$$^W3FSZ(20)_";",!
 W "            text-align:center",!
 W !
 W "         } ",!
 W !
 W !
 W ".btn {",!
 W FONTFM,";",!
 W "    padding:"_$S($$1024^W4WDSCR:4,$$1700^W4WDSCR:9,1:7)_";",! 
 W "    font-size:"_$$^W3FSZ(14)_";",!
 W "    height:"_$S($$SMALL^W3FSZ:100,1:$$^W4KF(40))_"px",!
 W "}",!
 W !
 W ".btnfn {",!
 W "    "_FONTFM,";",!
 W "    background-color:"_$$FNBG_";",!
 W "    text-align:center;",!
 W "    color:"_$$FNFG_";",!
 W "    font-size:"_$$^W3FSZ(12)_";",!
 W "    font-weight:bold;",!
 W "    width:"_$$^W4KF(90)_"px;",!
 W "    height:"_$$^W4KF(50)_"px;",!
 W "    cursor:pointer;",!
 W "    border:solid "_$$^W4KF(2)_"px "_$$FNFG_";"
  W $$RAD^W3CSM_";",!
 W "}",!
 W !
 W ".border {",!
 W "    "_FONTFM,";",!
 W "    font-size:"_$$^W3FSZ(14)_";",!
 W "    border:solid "_$$^W4KF(2)_"px "_$$BGCOLOR,!
 W "        }",!
 W !
 W ".vw0 {",!
 W " background-color:white;",!
 W "}",!
 W ".vwmin1 {",!
 W " background-color:#ffe8e8;",! ;-- light-pink
 W "}",!
 W ".vwmin2 {",!
 W " background-color:#c0d2ec;",! ;-- light-blue
 W "}",!
 W ".vwmin {",!
 W " color:red;",!
 W " background-color:#ffe8e8;",!
 W "}",!
 W ".vwc {",!
 W " background-color:yellow;",!
 W "}",!
 ;
 D BODY^W3CSS($$COLOR^W3CSS); --- BODY COLOR -- !!
 ;
 W ".vwd {",!
 W " background-color:#fafad2;",!
 W "}",!
 W !
 W ".disc {",!
 W "    "_FONTFM,";",!
 W " color:red;",!
 W " text-align:center;",!
 W "}",!
 W "</style>",!
 Q
GRCURFG(STAM) ;
 Q $$BGCOLOR
GRCURBG(STAM)
 Q "yellow"
GRFG(STAM) ;
 Q "yellow"
GRBG(STAM)
 Q $$BGCOLOR
FNCURFG(STAM) ;
 Q "yellow"
FNCURBG(STAM)
 Q $$BGCOLOR
 ;
FNFG(STAM) ;
 Q $$BGCOLOR
 ;
FNBG(STAM)
 ;;I $$DLVWEB^W4DLVCSR,$$COLOR^W3CSS'="DRW" Q $$FG^W3CSS($$COLOR^W3CSS)
 Q "yellow"
BGCOLOR(STAM)
 ;;I $$DLVWEB^W4DLVCSR,$$COLOR^W3CSS'="DRW" Q $$BGHDORD^W3CSS($$COLOR^W3CSS)
 Q "#990000" ; "brown"
 ;
COLORADD(LV) ;
 Q $S(LV=1:"green",LV=2:"#ff6a00",1:"orange")
 ;
RAD(STAM) ;
 Q $$RAD^W3CSM
 ;
PSWSZ(STAM) ; 
 I $$^W4TABLET=2 Q 22
 I $$^W4TABLET=1 Q 22
 I $$^W4SMALL Q 20
 Q 24
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
